package com.iboupdate;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import com.flextv.livestore.activities.HomeActivity;
import com.flextv.livestore.dlgfragment.AddPlaylistDlgFragment;
import com.flextv.livestore.dlgfragment.ExternalPlayerDlgFragment;
import com.flextv.livestore.dlgfragment.ParentControlDlgFragment;
import com.flextv.livestore.helper.GetSharedInfo;
import com.flextv.livestore.helper.PreferenceHelper;
import com.flextv.livestore.models.AppInfoModel;
import com.flextv.livestore.models.LanguageModel;
import com.flextv.livestore.models.WordModels;
import com.flextv.livestore.utils.Utils;
import com.google.gson.Gson;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import org.json.JSONObject;

public class StandaloneHelper {
    private static List<LanguageModel> sCachedLanguages = null;

    // Resource IDs verificados em res/values/public.xml
    private static final int ID_LY_HOME    = 0x7f0b0243;
    private static final int ID_LY_LIVE    = 0x7f0b0245;
    private static final int ID_LY_MOVIE   = 0x7f0b0249;
    private static final int ID_LY_SERIES  = 0x7f0b0250;
    private static final int ID_LY_ACCOUNT = 0x7f0b022f;
    private static final int ID_LY_CHANGE  = 0x7f0b0239;
    private static final int ID_LY_SETTING = 0x7f0b0251;
    private static final int ID_LY_RELOAD  = 0x7f0b024c;
    private static final int ID_LY_EXIT    = 0x7f0b0240;
    private static final int ID_MENU       = 0x7f0b0439;

    public static AppInfoModel ensureAppInfo(Context context) {
        PreferenceHelper pref = new PreferenceHelper(context);
        AppInfoModel model = pref.getSharedPreferenceAppInfo();
        boolean changed = false;

        if (model == null) {
            Gson gson = new Gson();
            String defaultJson = "{"
                    + "\"mac_registered\":true,"
                    + "\"is_google_pay\":true,"
                    + "\"is_trial\":0,"
                    + "\"expire_date\":\"2099-12-31\","
                    + "\"mac_address\":\"\","
                    + "\"device_key\":\"\","
                    + "\"pin\":\"0000\","
                    + "\"parent_control\":\"0000\","
                    + "\"parent_synced\":1,"
                    + "\"price\":\"0\","
                    + "\"app_version\":\"4.5\","
                    + "\"apk_link\":\"\","
                    + "\"home_url1\":\"\","
                    + "\"home_url2\":\"\","
                    + "\"theme\":\"1\","
                    + "\"urls\":[]"
                    + "}";
            model = gson.fromJson(defaultJson, AppInfoModel.class);
            changed = true;
        }

        if (model.getExpiredDate() == null || model.getExpiredDate().length() == 0
                || "2034-03-26".equals(model.getExpiredDate())) {
            model.setExpiredDate("2099-12-31");
            changed = true;
        }
        if (!model.isIs_google_pay()) {
            model.setIs_google_pay(true);
            changed = true;
        }
        if (model.getIs_trial() != 0) {
            model.setIs_trial(0);
            changed = true;
        }
        if (model.getTheme() == null || model.getTheme().trim().length() == 0) {
            model.setTheme("1");
            changed = true;
        }

        List<LanguageModel> langs = model.getLanguageModels();
        boolean needsLangRefresh = (sCachedLanguages == null) || langs == null || langs.size() == 0;
        if (needsLangRefresh) {
            List<LanguageModel> bundled = loadBundledLanguages(context);
            if (bundled.size() > 0) {
                model.setLanguageModels(bundled);
                changed = true;
            }
        }

        String langCode = pref.getSharedPreferenceLanguageCode();
        if (langCode == null || langCode.trim().length() == 0) {
            pref.setSharedPreferenceLanguageCode("pt");
        }

        if (changed) {
            pref.setSharedPreferenceAppInfo(model);
            pref.setSharedPreferenceFirstLunch(false);
            try {
                Utils.saveToFile(model);
            } catch (Exception ignored) {
            }
        }
        return model;
    }

    public static void enhanceHomeForMobile(final Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            if (GetSharedInfo.isTVDevice(activity)) {
                return;
            }
            final View content = activity.findViewById(0x01020002); // android.R.id.content
            if (!(content instanceof ViewGroup)) {
                return;
            }
            content.post(new Runnable() {
                @Override
                public void run() {
                    applyHomeMobileScale(activity, (ViewGroup) content, 0);
                }
            });
        } catch (Exception ignored) {
        }
    }

    private static void applyHomeMobileScale(final Activity activity, final ViewGroup content, final int attempt) {
        try {
            if (activity.isFinishing() || content.getChildCount() == 0) {
                return;
            }
            View first = content.getChildAt(0);
            if (!(first instanceof ViewGroup)) {
                return;
            }
            ViewGroup root = (ViewGroup) first;
            int screenW = root.getWidth();
            int screenH = root.getHeight();
            if (screenW <= 0 || screenH <= 0) {
                if (attempt < 4) {
                    new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            applyHomeMobileScale(activity, content, attempt + 1);
                        }
                    }, 50L);
                }
                return;
            }

            DisplayMetrics dm = activity.getResources().getDisplayMetrics();
            float density = (dm != null && dm.density > 0f) ? dm.density : 2.0f;
            int smallBtnLimitPx = Math.round(52f * density);
            int topReservedPx = 0;

            // 1) Amplia logo e botões utilitários pequenos no topo (modo Celular)
            for (int i = 0; i < root.getChildCount(); i++) {
                View child = root.getChildAt(i);
                if (child == null || child.getVisibility() != View.VISIBLE) {
                    continue;
                }
                int id = child.getId();
                if (id == ID_LY_HOME) {
                    continue;
                }
                int cw = child.getWidth();
                int ch = child.getHeight();
                // Ignora fundos em tela cheia
                if (cw >= screenW * 0.85f && ch >= screenH * 0.85f) {
                    continue;
                }

                String clsName = child.getClass().getName();
                if (clsName.endsWith("mATVView") && cw > 0 && ch > 0 && ch < screenH * 0.24f) {
                    float logoScale = Math.min(1.32f, (screenH * 0.22f) / (float) ch);
                    if (logoScale > 1.05f) {
                        scaleSingleViewBounds(child, logoScale, logoScale);
                        int newBottom = child.getTop() + Math.round(ch * logoScale);
                        if (child.getTop() < screenH * 0.35f && newBottom > topReservedPx) {
                            topReservedPx = newBottom;
                        }
                    }
                } else if (isUtilityOrCardButton(id) && cw > 0 && ch > 0
                        && cw <= smallBtnLimitPx && ch <= smallBtnLimitPx) {
                    float btnScale = 1.45f;
                    scaleViewTree(child, btnScale, btnScale, true);
                    ViewGroup.LayoutParams lp = child.getLayoutParams();
                    if (lp instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                        int minTop = Math.round(8f * density);
                        if (child.getTop() < minTop && mlp.topMargin < minTop) {
                            mlp.topMargin = minTop;
                            child.setLayoutParams(mlp);
                        }
                    }
                    int estBottom = Math.max(child.getTop(), Math.round(8f * density)) + Math.round(ch * btnScale);
                    if (child.getTop() < screenH * 0.35f && estBottom > topReservedPx) {
                        topReservedPx = estBottom;
                    }
                }
            }

            if (topReservedPx > Math.round(screenH * 0.26f)) {
                topReservedPx = Math.round(screenH * 0.26f);
            }

            // 2) Amplia o container principal ly_home com auto-fit proporcional para caber na tela do celular
            View lyHome = root.findViewById(ID_LY_HOME);
            if (lyHome instanceof ViewGroup && lyHome.getVisibility() == View.VISIBLE
                    && lyHome.getWidth() > 0 && lyHome.getHeight() > 0) {
                int homeW = lyHome.getWidth();
                int homeH = lyHome.getHeight();
                ViewGroup.LayoutParams hlp = lyHome.getLayoutParams();
                boolean isFullWidth = (hlp != null && hlp.width == ViewGroup.LayoutParams.MATCH_PARENT)
                        || homeW >= screenW * 0.85f;

                int safeTop = (topReservedPx > 0) ? (topReservedPx + Math.round(8f * density)) : Math.round(14f * density);
                int safeBottom = Math.round(12f * density);
                float availW = screenW * 0.93f;
                float availH = (screenH - safeTop - safeBottom) * 0.95f;

                if (!isFullWidth) {
                    float scaleW = availW / (float) homeW;
                    float scaleH = availH / (float) homeH;
                    float scale = Math.min(scaleW, scaleH);
                    if (scale > 1.75f) scale = 1.75f;

                    if (scale > 1.05f) {
                        if (hlp instanceof ViewGroup.MarginLayoutParams) {
                            ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) hlp;
                            int maxBot = Math.round(12f * density);
                            if (mlp.bottomMargin > maxBot) {
                                mlp.bottomMargin = maxBot;
                            }
                            int maxTop = Math.round(12f * density);
                            if (mlp.topMargin > maxTop) {
                                mlp.topMargin = maxTop;
                            }
                            lyHome.setLayoutParams(mlp);
                        }
                        scaleViewTree(lyHome, scale, scale, false);
                    }
                } else {
                    float scaleH = availH / (float) homeH;
                    if (scaleH > 1.45f) scaleH = 1.45f;
                    if (scaleH > 1.06f) {
                        scaleViewTree(lyHome, 1.0f, scaleH, false);
                    }
                }
            } else {
                // Temas onde ly_home está oculto e os cartões ficam diretamente no root (ex: Temas 5, 18, 23)
                for (int i = 0; i < root.getChildCount(); i++) {
                    View child = root.getChildAt(i);
                    if (child == null || child.getVisibility() != View.VISIBLE) continue;
                    int id = child.getId();
                    if (id == ID_LY_LIVE || id == ID_LY_MOVIE || id == ID_LY_SERIES
                            || id == ID_LY_ACCOUNT || id == ID_LY_CHANGE || id == ID_LY_EXIT) {
                        if (child.getWidth() > smallBtnLimitPx || child.getHeight() > smallBtnLimitPx) {
                            scaleViewTree(child, 1.35f, 1.35f, true);
                        }
                    } else if (id == ID_MENU) {
                        scaleViewTree(child, 1.0f, 1.25f, false);
                    }
                }
            }

            root.requestLayout();
        } catch (Exception ignored) {
        }
    }

    private static boolean isUtilityOrCardButton(int id) {
        return id == ID_LY_ACCOUNT || id == ID_LY_CHANGE || id == ID_LY_SETTING
                || id == ID_LY_RELOAD || id == ID_LY_EXIT
                || id == ID_LY_LIVE || id == ID_LY_MOVIE || id == ID_LY_SERIES;
    }

    private static void scaleSingleViewBounds(View v, float sx, float sy) {
        ViewGroup.LayoutParams lp = v.getLayoutParams();
        if (lp == null) return;
        if (lp.width > 0) lp.width = Math.round(lp.width * sx);
        if (lp.height > 0) lp.height = Math.round(lp.height * sy);
        v.setLayoutParams(lp);
    }

    private static void scaleViewTree(View v, float sx, float sy, boolean includeSelf) {
        if (v == null || v.getVisibility() == View.GONE) {
            return;
        }
        if (includeSelf) {
            ViewGroup.LayoutParams lp = v.getLayoutParams();
            if (lp != null) {
                if (lp.width > 0) {
                    // Em modo height-only (sx==1), ícones quadrados escalam juntos para manter proporção
                    float wFactor = (sx == 1.0f && lp.width == lp.height && lp.width < 220) ? sy : sx;
                    lp.width = Math.round(lp.width * wFactor);
                }
                if (lp.height > 0) {
                    lp.height = Math.round(lp.height * sy);
                }
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    int origStart = (Build.VERSION.SDK_INT >= 17) ? mlp.getMarginStart() : 0;
                    int origEnd = (Build.VERSION.SDK_INT >= 17) ? mlp.getMarginEnd() : 0;
                    if (mlp.leftMargin != 0) mlp.leftMargin = Math.round(mlp.leftMargin * sx);
                    if (mlp.rightMargin != 0) mlp.rightMargin = Math.round(mlp.rightMargin * sx);
                    if (mlp.topMargin != 0) mlp.topMargin = Math.round(mlp.topMargin * sy);
                    if (mlp.bottomMargin != 0) mlp.bottomMargin = Math.round(mlp.bottomMargin * sy);
                    if (Build.VERSION.SDK_INT >= 17) {
                        if (origStart != 0) mlp.setMarginStart(Math.round(origStart * sx));
                        if (origEnd != 0) mlp.setMarginEnd(Math.round(origEnd * sx));
                    }
                }
                v.setLayoutParams(lp);
            }
            int pl = v.getPaddingLeft();
            int pt = v.getPaddingTop();
            int pr = v.getPaddingRight();
            int pb = v.getPaddingBottom();
            if (pl != 0 || pt != 0 || pr != 0 || pb != 0) {
                v.setPadding(Math.round(pl * sx), Math.round(pt * sy), Math.round(pr * sx), Math.round(pb * sy));
            }
            if (v instanceof TextView) {
                TextView tv = (TextView) v;
                float ts = tv.getTextSize();
                if (ts > 0f) {
                    float fontScale = Math.min(Math.max(sx, sy), 1.18f);
                    tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, ts * fontScale);
                }
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                scaleViewTree(vg.getChildAt(i), sx, sy, true);
            }
        }
    }

    public static List<LanguageModel> loadBundledLanguages(Context context) {
        if (sCachedLanguages != null && sCachedLanguages.size() > 0) {
            return sCachedLanguages;
        }
        List<LanguageModel> result = new ArrayList<LanguageModel>();
        InputStream is = null;
        BufferedReader br = null;
        try {
            is = context.getAssets().open("language.json");
            br = new BufferedReader(new InputStreamReader(is, "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line);
            }
            Gson gson = new Gson();
            LanguageModel[] arr = gson.fromJson(sb.toString(), LanguageModel[].class);
            if (arr != null && arr.length > 0) {
                result = new ArrayList<LanguageModel>(Arrays.asList(arr));
                sCachedLanguages = result;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (br != null) br.close();
            } catch (Exception ignored) {
            }
            try {
                if (is != null) is.close();
            } catch (Exception ignored) {
            }
        }
        return result;
    }

    public static String normalizePlaylistUrl(String rawUrl) {
        if (rawUrl == null) {
            return "";
        }
        String url = rawUrl.trim().replace(" ", "");
        if (url.length() == 0) {
            return "";
        }
        String lower = url.toLowerCase();
        if (!lower.startsWith("http://") && !lower.startsWith("https://")) {
            url = "http://" + url;
        }
        while (url.contains("//get.php?")) {
            url = url.replace("//get.php?", "/get.php?");
        }
        int qIdx = url.indexOf('?');
        if (qIdx > 0 && url.contains("username=") && url.contains("password=")) {
            String base = url.substring(0, qIdx);
            String query = url.substring(qIdx + 1);
            String[] parts = query.split("&");
            String userParam = null;
            String passParam = null;
            List<String> others = new ArrayList<String>();
            for (int i = 0; i < parts.length; i++) {
                String p = parts[i];
                if (p == null || p.length() == 0) continue;
                String pl = p.toLowerCase();
                if (userParam == null && pl.startsWith("username=")) {
                    userParam = p;
                } else if (passParam == null && pl.startsWith("password=")) {
                    passParam = p;
                } else {
                    others.add(p);
                }
            }
            if (userParam != null && passParam != null) {
                StringBuilder rebuilt = new StringBuilder();
                rebuilt.append(base).append('?').append(userParam).append('&').append(passParam);
                for (int i = 0; i < others.size(); i++) {
                    rebuilt.append('&').append(others.get(i));
                }
                url = rebuilt.toString();
            }
        }
        return url;
    }

    public static void syncAddPlaylistTabUi(AddPlaylistDlgFragment dlg) {
        if (dlg == null) {
            return;
        }
        try {
            if (dlg.str_mac_address != null) dlg.str_mac_address.setVisibility(View.GONE);
            if (dlg.txt_mac_address != null) dlg.txt_mac_address.setVisibility(View.GONE);

            if (dlg.btn_add_xc != null) {
                dlg.btn_add_xc.setVisibility(View.VISIBLE);
                CharSequence t = dlg.btn_add_xc.getText();
                if (t == null || t.toString().trim().length() == 0) {
                    dlg.btn_add_xc.setText("Xtream Codes");
                }
                dlg.btn_add_xc.setSelected(dlg.is_xc);
            }
            if (dlg.btn_add_m3u != null) {
                dlg.btn_add_m3u.setVisibility(View.VISIBLE);
                CharSequence t = dlg.btn_add_m3u.getText();
                if (t == null || t.toString().trim().length() == 0) {
                    dlg.btn_add_m3u.setText("Link M3U");
                }
                dlg.btn_add_m3u.setSelected(!dlg.is_xc);
            }
            if (dlg.et_name != null) {
                dlg.et_name.setVisibility(View.VISIBLE);
                dlg.et_name.setEnabled(true);
                dlg.et_name.setFocusable(true);
                dlg.et_name.setFocusableInTouchMode(true);
                dlg.et_name.setHint("Minha Lista");
            }
            if (dlg.str_url != null) {
                dlg.str_url.setVisibility(View.VISIBLE);
                CharSequence t = dlg.str_url.getText();
                if (t == null || t.toString().trim().length() == 0) {
                    dlg.str_url.setText(dlg.is_xc ? "URL do Servidor (ex: http://host:8080)" : "Link M3U completo");
                }
            }
            if (dlg.et_url != null) {
                dlg.et_url.setVisibility(View.VISIBLE);
                dlg.et_url.setEnabled(true);
                dlg.et_url.setFocusable(true);
                dlg.et_url.setFocusableInTouchMode(true);
                dlg.et_url.setHint(dlg.is_xc
                        ? "http://servidor:8080"
                        : "http://servidor:8080/get.php?username=...&password=...");
            }
            if (dlg.et_username != null) {
                dlg.et_username.setHint("Usu\u00e1rio");
            }
            if (dlg.et_password != null) {
                dlg.et_password.setHint("Senha");
            }
            if (dlg.btn_add != null) {
                CharSequence t = dlg.btn_add.getText();
                if (t == null || t.toString().trim().length() == 0) {
                    dlg.btn_add.setText("Adicionar Playlist");
                }
            }
        } catch (Exception ignored) {
        }
    }

    public static void saveLocalPlaylist(
            AddPlaylistDlgFragment dlg, String existingId, String name, String rawUrl) {
        if (dlg == null) {
            return;
        }
        try {
            Context ctx = dlg.context;
            if (ctx != null) {
                if (dlg.appInfoModel == null) {
                    dlg.appInfoModel = ensureAppInfo(ctx);
                }
                if (dlg.urlModelList == null) {
                    dlg.urlModelList = dlg.appInfoModel.getResult();
                }
            }
            String id = existingId;
            if (id == null || id.trim().length() == 0 || "0".equals(id.trim())) {
                id = "local_" + System.currentTimeMillis();
            }
            String cleanName = (name != null && name.trim().length() > 0) ? name.trim() : "Minha Lista";
            String cleanUrl = normalizePlaylistUrl(rawUrl);

            JSONObject obj = new JSONObject();
            obj.put("id", id);
            obj.put("name", cleanName);
            obj.put("url", cleanUrl);
            dlg.OnGetResponseResult(obj, 1000);
        } catch (Exception e) {
            e.printStackTrace();
            if (dlg.context != null) {
                Toast.makeText(dlg.context, "Erro ao salvar lista: " + e.getMessage(), Toast.LENGTH_SHORT).show();
            }
        }
    }

    public static void saveLocalParentPin(ParentControlDlgFragment dlg, String newPin) {
        if (dlg == null) {
            return;
        }
        try {
            JSONObject obj = new JSONObject();
            obj.put("status", true);
            dlg.OnGetResponseResult(obj, 3000);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void showThemePicker(final FragmentActivity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            final AppInfoModel appInfo = ensureAppInfo(activity);
            String curThemeStr = appInfo.getTheme();
            int currentIdx = 0;
            try {
                int parsed = Integer.parseInt(curThemeStr);
                if (parsed >= 1 && parsed <= 26) {
                    currentIdx = parsed - 1;
                }
            } catch (Exception ignored) {
            }

            List<String> themes = new ArrayList<String>();
            for (int i = 1; i <= 26; i++) {
                String label = (i == 1) ? "Tema 1 (Padr\u00e3o)" : ("Tema " + i);
                if (i - 1 == currentIdx) {
                    label = label + " \u2713";
                }
                themes.add(label);
            }

            String headerTitle = "Selecione o tema (1 - 26)";
            try {
                WordModels wm = GetSharedInfo.getWordModel(activity);
                if (wm != null && wm.getSelect_theme() != null && wm.getSelect_theme().trim().length() > 0) {
                    headerTitle = wm.getSelect_theme().trim() + " (1 - 26)";
                }
            } catch (Exception ignored) {
            }

            FragmentManager fm = activity.getSupportFragmentManager();
            if (fm.findFragmentByTag("fragment_theme_picker") != null) {
                return;
            }
            ExternalPlayerDlgFragment dlg = ExternalPlayerDlgFragment.newInstance(
                    activity,
                    themes,
                    headerTitle,
                    currentIdx,
                    new ExternalPlayerDlgFragment.ItemPositionListener() {
                        @Override
                        public void onItemPosition(int pos) {
                            String selectedTheme = String.valueOf(pos + 1);
                            appInfo.setTheme(selectedTheme);
                            PreferenceHelper pref = new PreferenceHelper(activity);
                            pref.setSharedPreferenceAppInfo(appInfo);
                            try {
                                Utils.saveToFile(appInfo);
                            } catch (Exception ignored) {
                            }
                            Toast.makeText(activity, "Tema " + selectedTheme + " aplicado!", Toast.LENGTH_SHORT).show();
                            Intent intent = new Intent(activity, HomeActivity.class);
                            intent.setFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_NEW_TASK);
                            activity.startActivity(intent);
                            activity.finish();
                        }
                    }
            );
            dlg.show(fm, "fragment_theme_picker");
        } catch (Exception e) {
            e.printStackTrace();
            Toast.makeText(activity, "Erro ao abrir seletor de temas", Toast.LENGTH_SHORT).show();
        }
    }
}
