package com.iboupdate;

import android.content.Context;
import android.content.Intent;
import android.view.View;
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
                    + "\"mac_address\":\"PLAYER-LOCAL\","
                    + "\"device_key\":\"INDEPENDENTE\","
                    + "\"pin\":\"0000\","
                    + "\"parent_control\":\"0000\","
                    + "\"parent_synced\":1,"
                    + "\"price\":\"0\","
                    + "\"app_version\":\"4.4\","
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
        String mac = pref.getSharedPreferenceMacAddress();
        if (mac == null || mac.trim().length() == 0) {
            pref.setSharedPreferenceMacAddress("PLAYER-LOCAL");
        }
        String key = pref.getSharedPreferenceDeviceKey();
        if (key == null || key.trim().length() == 0) {
            pref.setSharedPreferenceDeviceKey("INDEPENDENTE");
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
        // Remove barras duplicadas antes de get.php (caso o usuário digite http://host:8080/)
        while (url.contains("//get.php?")) {
            url = url.replace("//get.php?", "/get.php?");
        }
        // Garante que username= e password= fiquem nas posições 0 e 1 da query
        // (BaseActivity.goToLogin lê query.split("&")[0] como user e [1] como password)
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
