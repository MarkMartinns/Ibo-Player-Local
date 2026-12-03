package com.iboupdate;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.FragmentActivity;
import com.flextv.livestore.activities.HomeActivity;
import com.flextv.livestore.helper.GetSharedInfo;
import com.flextv.livestore.helper.PreferenceHelper;
import com.flextv.livestore.models.AppInfoModel;
import com.flextv.livestore.models.WordModels;
import com.flextv.livestore.utils.Utils;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

public class ThemeGalleryDialog {

    private static final int TOTAL_THEMES = 26;

    private static final String[] THEME_SUBTITLES = {
        "Padr\u00e3o Cl\u00e1ssico",   // 1
        "Cart\u00f5es Coloridos",    // 2
        "Menu Lateral",              // 3
        "Vidro Central",             // 4
        "4 Colunas",                 // 5
        "P\u00f4ster Cinema",        // 6
        "Pilares Verticais",         // 7
        "Esmeralda Matrix",          // 8  (Custom)
        "Cinema Crimson",            // 9  (Custom)
        "Barra Inferior",            // 10
        "Ouro Imperial",             // 11 (Custom)
        "Barra Superior",            // 12
        "Cart\u00f5es Largos",       // 13
        "Faixas Horizontais",        // 14
        "Painel Assim\u00e9trico",   // 15
        "Banners Grandes",           // 16
        "Gaveta Lateral",            // 17
        "Aurora Cyber",              // 18 (Custom)
        "4 \u00cdcones HD",          // 19
        "Oceano Glass",              // 20 (Custom)
        "P\u00f4r do Sol AMOLED",    // 21 (Custom)
        "Sidebar Moderna",           // 22
        "Cantos 2x2",                // 23
        "Neon Glow \u2728",          // 24 (Flagship Custom)
        "Apple TV Minimal",          // 25 (Custom)
        "Roxo Synthwave"             // 26 (Custom)
    };

    private static boolean isCustomNewTheme(int t) {
        return t == 8 || t == 9 || t == 11 || t == 18 || t == 20 || t == 21 || t == 25 || t == 26;
    }

    public static void show(final FragmentActivity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            final AppInfoModel appInfo = StandaloneHelper.ensureAppInfo(activity);
            int currentTheme = 1;
            try {
                int parsed = Integer.parseInt(appInfo.getTheme());
                if (parsed >= 1 && parsed <= TOTAL_THEMES) {
                    currentTheme = parsed;
                }
            } catch (Throwable ignored) {
            }
            final int activeTheme = currentTheme;

            DisplayMetrics dm = activity.getResources().getDisplayMetrics();
            final float d = (dm != null && dm.density > 0f) ? dm.density : 2.0f;
            int screenW = (dm != null && dm.widthPixels > 0) ? dm.widthPixels : Math.round(960f * d);
            int screenH = (dm != null && dm.heightPixels > 0) ? dm.heightPixels : Math.round(540f * d);

            final int dlgW = Math.round(screenW * 0.94f);
            final int dlgH = Math.round(screenH * 0.90f);
            final int cols = (screenW >= screenH) ? 3 : 2;

            final Dialog dialog = new Dialog(activity);
            dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
            dialog.setCancelable(true);
            dialog.setCanceledOnTouchOutside(true);

            // Root container (dynamically matches the active global theme!)
            final GlobalThemeManager.ThemeSpec activeSpec = GlobalThemeManager.getSpecForTheme(activeTheme);
            LinearLayout root = new LinearLayout(activity);
            root.setOrientation(LinearLayout.VERTICAL);
            int rootPad = dp(d, 14);
            root.setPadding(rootPad, dp(d, 12), rootPad, dp(d, 12));
            root.setBackground(roundRect(
                    (activeSpec.bgMid & 0x00FFFFFF) | 0xF5000000,
                    dp(d, 16), dp(d, 1.5f), activeSpec.border));

            // Header bar
            LinearLayout header = new LinearLayout(activity);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout.LayoutParams headerLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) headerLp).bottomMargin = dp(d, 10);
            header.setLayoutParams(headerLp);

            // Accent pill left of title
            View accent = new View(activity);
            LinearLayout.LayoutParams accentLp = new LinearLayout.LayoutParams(dp(d, 4), dp(d, 26));
            ((ViewGroup.MarginLayoutParams) accentLp).rightMargin = dp(d, 10);
            accent.setLayoutParams(accentLp);
            accent.setBackground(roundRect(activeSpec.accent, dp(d, 2), 0, 0));
            header.addView(accent);

            // Title + subtitle column
            LinearLayout titleCol = new LinearLayout(activity);
            titleCol.setOrientation(LinearLayout.VERTICAL);
            titleCol.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

            String headerTitle = "Selecionar Tema";
            try {
                WordModels wm = GetSharedInfo.getWordModel(activity);
                if (wm != null && wm.getSelect_theme() != null && wm.getSelect_theme().trim().length() > 0) {
                    headerTitle = wm.getSelect_theme().trim();
                }
            } catch (Throwable ignored) {
            }

            TextView tvTitle = new TextView(activity);
            tvTitle.setText(headerTitle + " (1 \u2013 26)");
            tvTitle.setTextColor(Color.WHITE);
            tvTitle.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
            tvTitle.setSingleLine(true);
            titleCol.addView(tvTitle);

            TextView tvSub = new TextView(activity);
            tvSub.setText("Toque ou pressione OK na foto do tema desejado");
            tvSub.setTextColor(0xFF94A3B8);
            tvSub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            tvSub.setSingleLine(true);
            titleCol.addView(tvSub);
            header.addView(titleCol);

            // Active theme pill
            TextView tvCur = new TextView(activity);
            tvCur.setText("\u2713 Tema " + activeTheme);
            tvCur.setTextColor(Color.WHITE);
            tvCur.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvCur.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            tvCur.setPadding(dp(d, 10), dp(d, 5), dp(d, 10), dp(d, 5));
            tvCur.setBackground(roundRect(0xFF10B981, dp(d, 8), 0, 0));
            LinearLayout.LayoutParams curLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) curLp).rightMargin = dp(d, 8);
            tvCur.setLayoutParams(curLp);
            header.addView(tvCur);

            // Close button (focusable for TV D-Pad)
            final TextView btnClose = new TextView(activity);
            btnClose.setText("\u2715 Fechar");
            btnClose.setTextColor(Color.WHITE);
            btnClose.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            btnClose.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            btnClose.setGravity(Gravity.CENTER);
            btnClose.setPadding(dp(d, 12), dp(d, 6), dp(d, 12), dp(d, 6));
            btnClose.setFocusable(true);
            btnClose.setClickable(true);
            btnClose.setBackground(roundRect(0xFF1E293B, dp(d, 8), dp(d, 1), 0xFF3B4D70));
            btnClose.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                @Override
                public void onFocusChange(View v, boolean hasFocus) {
                    v.setBackground(roundRect(
                            hasFocus ? 0xFFDC1424 : 0xFF1E293B,
                            dp(d, 8),
                            dp(d, hasFocus ? 2 : 1),
                            hasFocus ? Color.WHITE : 0xFF3B4D70));
                }
            });
            btnClose.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dialog.dismiss();
                }
            });
            header.addView(btnClose);
            root.addView(header);

            // Scrollable visual 3-column photo grid
            final ScrollView scroll = new ScrollView(activity);
            scroll.setFillViewport(true);
            scroll.setVerticalScrollBarEnabled(true);
            scroll.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.0f));

            LinearLayout gridContainer = new LinearLayout(activity);
            gridContainer.setOrientation(LinearLayout.VERTICAL);
            gridContainer.setClipChildren(false);
            gridContainer.setClipToPadding(false);
            gridContainer.setPadding(dp(d, 4), dp(d, 4), dp(d, 4), dp(d, 8));

            int cardGap = dp(d, 10);
            int availGridW = dlgW - rootPad * 2 - dp(d, 8) - cardGap * (cols - 1);
            int estCardW = Math.max(dp(d, 120), availGridW / cols);
            int thumbH = Math.round((estCardW - dp(d, 10)) * 9f / 16f);

            final ImageView[] thumbViews = new ImageView[TOTAL_THEMES];
            final List<Bitmap> loadedBitmaps = new ArrayList<Bitmap>();
            final View[] cardViews = new View[TOTAL_THEMES];
            final LinearLayout[] rowViews = new LinearLayout[(TOTAL_THEMES + cols - 1) / cols];

            int rowCount = rowViews.length;
            for (int r = 0; r < rowCount; r++) {
                LinearLayout row = new LinearLayout(activity);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setClipChildren(false);
                row.setClipToPadding(false);
                LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                ((ViewGroup.MarginLayoutParams) rowLp).bottomMargin = dp(d, 10);
                row.setLayoutParams(rowLp);
                rowViews[r] = row;

                for (int c = 0; c < cols; c++) {
                    final int themeNum = r * cols + c + 1;
                    LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(
                            0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f);
                    if (c > 0) {
                        ((ViewGroup.MarginLayoutParams) cellLp).leftMargin = cardGap;
                    }

                    if (themeNum > TOTAL_THEMES) {
                        View spacer = new View(activity);
                        spacer.setLayoutParams(cellLp);
                        row.addView(spacer);
                        continue;
                    }

                    final boolean isCurrent = (themeNum == activeTheme);
                    final boolean isNeon24 = (themeNum == 24);
                    final boolean isCustomNew = isCustomNewTheme(themeNum);

                    final LinearLayout card = new LinearLayout(activity);
                    card.setOrientation(LinearLayout.VERTICAL);
                    card.setLayoutParams(cellLp);
                    card.setPadding(dp(d, 5), dp(d, 5), dp(d, 5), dp(d, 7));
                    card.setFocusable(true);
                    card.setClickable(true);
                    card.setBackground(makeCardBg(d, false, isCurrent, isNeon24 || isCustomNew, activeSpec.accent));
                    if (Build.VERSION.SDK_INT >= 21) {
                        card.setElevation(dp(d, isCurrent ? 6 : 2));
                    }

                    // 16:9 thumbnail frame + overlay badges
                    FrameLayout frame = new FrameLayout(activity);
                    FrameLayout.LayoutParams frameLp = new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, thumbH);
                    frame.setLayoutParams(frameLp);
                    frame.setBackground(roundRect(0xFF0A0F1C, dp(d, 8), 0, 0));
                    if (Build.VERSION.SDK_INT >= 21) {
                        frame.setClipToOutline(true);
                    }

                    ImageView iv = new ImageView(activity);
                    iv.setLayoutParams(new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                    iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
                    frame.addView(iv);
                    thumbViews[themeNum - 1] = iv;

                    if (isNeon24 || isCustomNew) {
                        TextView bNew = new TextView(activity);
                        bNew.setText(isNeon24 ? "\u2605 NEON" : "\u2605 NOVO");
                        bNew.setTextColor(Color.WHITE);
                        bNew.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
                        bNew.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9f);
                        bNew.setPadding(dp(d, 6), dp(d, 2), dp(d, 6), dp(d, 2));
                        bNew.setBackground(roundRect(
                                isNeon24 ? 0xE6FF2D55 : 0xE60EA5E9,
                                dp(d, 5), dp(d, 1), 0x80FFFFFF));
                        FrameLayout.LayoutParams bLp = new FrameLayout.LayoutParams(
                                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                                Gravity.TOP | Gravity.LEFT);
                        ((ViewGroup.MarginLayoutParams) bLp).leftMargin = dp(d, 6);
                        ((ViewGroup.MarginLayoutParams) bLp).topMargin = dp(d, 6);
                        bNew.setLayoutParams(bLp);
                        frame.addView(bNew);
                    }

                    if (isCurrent) {
                        TextView bCur = new TextView(activity);
                        bCur.setText("\u2713 ATUAL");
                        bCur.setTextColor(Color.WHITE);
                        bCur.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
                        bCur.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9f);
                        bCur.setPadding(dp(d, 6), dp(d, 2), dp(d, 6), dp(d, 2));
                        bCur.setBackground(roundRect(0xE610B981, dp(d, 5), dp(d, 1), 0x80FFFFFF));
                        FrameLayout.LayoutParams bLp = new FrameLayout.LayoutParams(
                                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                                Gravity.TOP | Gravity.RIGHT);
                        ((ViewGroup.MarginLayoutParams) bLp).rightMargin = dp(d, 6);
                        ((ViewGroup.MarginLayoutParams) bLp).topMargin = dp(d, 6);
                        bCur.setLayoutParams(bLp);
                        frame.addView(bCur);
                    }

                    card.addView(frame);

                    // Card caption
                    String sub = (themeNum >= 1 && themeNum <= THEME_SUBTITLES.length)
                            ? THEME_SUBTITLES[themeNum - 1] : "";
                    TextView tvLabel = new TextView(activity);
                    tvLabel.setText("Tema " + themeNum + (sub.length() > 0 ? " \u2014 " + sub : ""));
                    tvLabel.setTextColor(isCurrent ? 0xFF6EE7B7 : (isNeon24 ? 0xFFFFB3C6 : Color.WHITE));
                    tvLabel.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
                    tvLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
                    tvLabel.setGravity(Gravity.CENTER);
                    tvLabel.setSingleLine(true);
                    LinearLayout.LayoutParams lblLp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    ((ViewGroup.MarginLayoutParams) lblLp).topMargin = dp(d, 6);
                    tvLabel.setLayoutParams(lblLp);
                    card.addView(tvLabel);

                    card.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                        @Override
                        public void onFocusChange(View v, boolean hasFocus) {
                            v.setBackground(makeCardBg(d, hasFocus, isCurrent, isNeon24 || isCustomNew, activeSpec.accent));
                            v.setScaleX(hasFocus ? 1.035f : 1.0f);
                            v.setScaleY(hasFocus ? 1.035f : 1.0f);
                            if (Build.VERSION.SDK_INT >= 21) {
                                v.setElevation(dp(d, hasFocus ? 12 : (isCurrent ? 6 : 2)));
                            }
                            if (hasFocus) {
                                v.bringToFront();
                            }
                        }
                    });

                    card.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            applyTheme(activity, dialog, appInfo, themeNum);
                        }
                    });

                    cardViews[themeNum - 1] = card;
                    row.addView(card);
                }
                gridContainer.addView(row);
            }

            scroll.addView(gridContainer);
            root.addView(scroll);

            dialog.setContentView(root);
            Window win = dialog.getWindow();
            if (win != null) {
                win.setLayout(dlgW, dlgH);
                win.setBackgroundDrawable(new ColorDrawable(0x00000000));
                win.setDimAmount(0.78f);
            }

            final boolean[] dismissed = { false };
            dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(DialogInterface di) {
                    dismissed[0] = true;
                    for (int i = 0; i < thumbViews.length; i++) {
                        if (thumbViews[i] != null) {
                            thumbViews[i].setImageBitmap(null);
                        }
                    }
                    synchronized (loadedBitmaps) {
                        for (int i = 0; i < loadedBitmaps.size(); i++) {
                            Bitmap bm = loadedBitmaps.get(i);
                            if (bm != null && !bm.isRecycled()) {
                                bm.recycle();
                            }
                        }
                        loadedBitmaps.clear();
                    }
                }
            });

            dialog.show();

            // Focus and scroll to the currently active theme card
            final int focusIdx = activeTheme - 1;
            final int focusRowIdx = focusIdx / cols;
            scroll.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (focusRowIdx >= 0 && focusRowIdx < rowViews.length && rowViews[focusRowIdx] != null) {
                            int y = rowViews[focusRowIdx].getTop() - dp(d, 16);
                            if (y > 0) {
                                scroll.smoothScrollTo(0, y);
                            }
                        }
                        if (focusIdx >= 0 && focusIdx < cardViews.length && cardViews[focusIdx] != null) {
                            cardViews[focusIdx].requestFocus();
                        }
                    } catch (Throwable ignored) {
                    }
                }
            });

            // Load all 26 theme preview photos smoothly in background
            final Context appCtx = activity.getApplicationContext();
            final Handler mainHandler = new Handler(Looper.getMainLooper());
            new Thread(new Runnable() {
                @Override
                public void run() {
                    BitmapFactory.Options opts = new BitmapFactory.Options();
                    opts.inPreferredConfig = Bitmap.Config.RGB_565;
                    for (int i = 1; i <= TOTAL_THEMES; i++) {
                        if (dismissed[0]) {
                            break;
                        }
                        final int idx = i - 1;
                        Bitmap decoded = null;
                        InputStream is = null;
                        try {
                            is = appCtx.getAssets().open("theme_previews/theme_" + i + ".jpg");
                            decoded = BitmapFactory.decodeStream(is, null, opts);
                        } catch (Throwable ignored) {
                        } finally {
                            try {
                                if (is != null) is.close();
                            } catch (Throwable ignored) {
                            }
                        }
                        if (decoded != null) {
                            final Bitmap bm = decoded;
                            synchronized (loadedBitmaps) {
                                if (dismissed[0]) {
                                    bm.recycle();
                                    break;
                                }
                                loadedBitmaps.add(bm);
                            }
                            mainHandler.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (!dismissed[0] && thumbViews[idx] != null && !bm.isRecycled()) {
                                        thumbViews[idx].setImageBitmap(bm);
                                    }
                                }
                            });
                        }
                    }
                }
            }).start();
        } catch (Throwable t) {
            t.printStackTrace();
            Toast.makeText(activity, "Erro ao abrir galeria de temas", Toast.LENGTH_SHORT).show();
        }
    }

    private static void applyTheme(FragmentActivity activity, Dialog dialog, AppInfoModel appInfo, int themeNum) {
        try {
            String selectedTheme = String.valueOf(themeNum);
            appInfo.setTheme(selectedTheme);
            GlobalThemeManager.notifyThemeChanged(themeNum);
            PreferenceHelper pref = new PreferenceHelper(activity);
            pref.setSharedPreferenceAppInfo(appInfo);
            try {
                Utils.saveToFile(appInfo);
            } catch (Throwable ignored) {
            }
            try {
                dialog.dismiss();
            } catch (Throwable ignored) {
            }
            Toast.makeText(activity, "Tema " + selectedTheme + " aplicado!", Toast.LENGTH_SHORT).show();
            Intent intent = new Intent(activity, HomeActivity.class);
            intent.setFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(intent);
            activity.finish();
        } catch (Throwable ignored) {
        }
    }

    private static GradientDrawable makeCardBg(float d, boolean focused, boolean isCurrent, boolean isFeatured, int accentColor) {
        int fill;
        int stroke;
        int strokeW;
        if (focused) {
            fill = 0xFF1F2B47;
            stroke = accentColor;
            strokeW = dp(d, 3);
        } else if (isCurrent) {
            fill = 0xFF152538;
            stroke = 0xFF10B981;
            strokeW = dp(d, 2);
        } else if (isFeatured) {
            fill = 0xFF181D34;
            stroke = (accentColor & 0x00FFFFFF) | 0x88000000;
            strokeW = dp(d, 1.5f);
        } else {
            fill = 0xFF141B2D;
            stroke = 0xFF283654;
            strokeW = dp(d, 1);
        }
        return roundRect(fill, dp(d, 11), strokeW, stroke);
    }

    private static GradientDrawable roundRect(int fillColor, int radiusPx, int strokeW, int strokeColor) {
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.RECTANGLE);
        gd.setColor(fillColor);
        gd.setCornerRadius(radiusPx);
        if (strokeW > 0) {
            gd.setStroke(strokeW, strokeColor);
        }
        return gd;
    }

    private static int dp(float density, float dpVal) {
        return Math.max(1, Math.round(dpVal * density));
    }
}
