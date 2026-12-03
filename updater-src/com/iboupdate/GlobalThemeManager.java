package com.iboupdate;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.flextv.livestore.helper.PreferenceHelper;
import com.flextv.livestore.models.AppInfoModel;

/**
 * GlobalThemeManager synchronizes Settings (Ajustes), Live TV, Movies, Series,
 * Categories, Details, Search, and Playlists with the exact theme selected on Home.
 */
public class GlobalThemeManager {

    private static volatile boolean sInstalled = false;
    private static volatile int sCachedTheme = -1;

    // Android framework state attributes
    private static final int STATE_FOCUSED  = 0x0101009c;
    private static final int STATE_SELECTED = 0x010100a1;
    private static final int STATE_PRESSED  = 0x010100a7;

    // Verified res/values/public.xml IDs across Settings, Live, Movies, Series, Details, Search, Playlists
    private static final int ID_IMAGE_BG           = 0x7f0b01c7;
    private static final int ID_FULL_CONTAINER     = 0x7f0b017b;
    private static final int ID_DESCRIPTION_VIEW   = 0x7f0b00ef;
    private static final int ID_BTN_VIEW           = 0x7f0b00a5;

    private static final int ID_HORIZ_DIVIDER      = 0x7f0b01b3;
    private static final int ID_VERT_DIVIDER1      = 0x7f0b040b;
    private static final int ID_VERT_DIVIDER2      = 0x7f0b040c;
    private static final int ID_DIVIDER_HOME       = 0x7f0b0109;
    private static final int ID_DIVIDER_LIVE       = 0x7f0b010a;
    private static final int ID_DIVIDER_MOVIE      = 0x7f0b010b;
    private static final int ID_DIVIDER_SERIES     = 0x7f0b010c;

    private static final int ID_TXT_HOME           = 0x7f0b03d9;
    private static final int ID_TXT_LIVE           = 0x7f0b03dc;
    private static final int ID_TXT_MOVIE          = 0x7f0b03e2;
    private static final int ID_TXT_SERIES         = 0x7f0b03f7;
    private static final int ID_TXT_SETTING        = 0x7f0b03f8;

    private static final int ID_LY_MAIN_SEARCH     = 0x7f0b0248;
    private static final int ID_LY_SEARCH          = 0x7f0b024e;
    private static final int ID_LY_BACK            = 0x7f0b0233;
    private static final int ID_SORT_SPINNER       = 0x7f0b033d;

    private static final int ID_BTN_BACK           = 0x7f0b0088;
    private static final int ID_BTN_SEARCH         = 0x7f0b009f;
    private static final int ID_BTN_FAV            = 0x7f0b008d;
    private static final int ID_BTN_CATCH_UP       = 0x7f0b008a;
    private static final int ID_BTN_PLAY           = 0x7f0b0098;
    private static final int ID_BTN_TRAILER        = 0x7f0b00a3;
    private static final int ID_BTN_PAY            = 0x7f0b0097;
    private static final int ID_BTN_TV_PAY         = 0x7f0b00a4;
    private static final int ID_BTN_WEB_SITE       = 0x7f0b00a6;

    private static final int ID_RECYCLER_SETTING   = 0x7f0b02f3;
    private static final int ID_RECYCLER_CATEGORY  = 0x7f0b02ea;
    private static final int ID_RECYCLER_CHANNEL   = 0x7f0b02eb;
    private static final int ID_RECYCLER_PLAYLIST  = 0x7f0b02f1;

    // Adapter background resource IDs (verified in res/values/public.xml)
    private static final int RES_VOD_SELECTED      = 0x7f08015d; // item_vod_selected_bg
    private static final int RES_VOD_NORMAL        = 0x7f08015b; // item_group_bg
    private static final int RES_GRID_SELECTED     = 0x7f080157; // item_channel_grid_selected_bg
    private static final int RES_GRID_NORMAL       = 0x7f080156; // item_channel_grid_bg
    private static final int RES_ROW_FOCUSED       = 0x7f080193; // live_teim_focus_bg
    private static final int RES_ROW_NORMAL        = 0x7f060085; // item_channel_bg

    // Color IDs intercepted via Insets$$ExternalSyntheticOutline0.m
    private static final int COLOR_BLACK           = 0x7f060022;
    private static final int COLOR_YELLOW          = 0x7f0602f8;

    public static final class ThemeSpec {
        public final String bgDrawableName; // null = atmospheric gradient / tinted bg
        public final int bgTop;
        public final int bgMid;
        public final int bgBottom;
        public final int surface;
        public final int surfaceFocus;
        public final int cardNormal;
        public final int cardFocus;
        public final int rowSelected;
        public final int border;
        public final int accent;
        public final int accentBright;
        public final int divider;

        public ThemeSpec(
                String bgDrawableName,
                int bgTop, int bgMid, int bgBottom,
                int surface, int surfaceFocus,
                int cardNormal, int cardFocus,
                int rowSelected,
                int border, int accent, int accentBright, int divider) {
            this.bgDrawableName = bgDrawableName;
            this.bgTop = bgTop;
            this.bgMid = bgMid;
            this.bgBottom = bgBottom;
            this.surface = surface;
            this.surfaceFocus = surfaceFocus;
            this.cardNormal = cardNormal;
            this.cardFocus = cardFocus;
            this.rowSelected = rowSelected;
            this.border = border;
            this.accent = accent;
            this.accentBright = accentBright;
            this.divider = divider;
        }
    }

    public static void install(Application app) {
        if (app == null || sInstalled) {
            return;
        }
        sInstalled = true;
        try {
            app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override
                public void onActivityCreated(Activity activity, Bundle savedInstanceState) {
                }

                @Override
                public void onActivityStarted(Activity activity) {
                    applyToActivity(activity);
                }

                @Override
                public void onActivityResumed(Activity activity) {
                    applyToActivity(activity);
                    try {
                        if (activity != null && "HomeActivity".equals(activity.getClass().getSimpleName())) {
                            HomeCatalogBannerHelper.attachOrRefresh(activity);
                        }
                    } catch (Throwable ignored) {
                    }
                }

                @Override
                public void onActivityPaused(Activity activity) {
                }

                @Override
                public void onActivityStopped(Activity activity) {
                }

                @Override
                public void onActivitySaveInstanceState(Activity activity, Bundle outState) {
                }

                @Override
                public void onActivityDestroyed(Activity activity) {
                }
            });
        } catch (Throwable ignored) {
        }
    }

    public static void notifyThemeChanged(int themeNum) {
        if (themeNum >= 1 && themeNum <= 26) {
            sCachedTheme = themeNum;
        } else {
            sCachedTheme = -1;
        }
    }

    public static int getActiveTheme(Context context) {
        if (context == null) {
            return (sCachedTheme >= 1 && sCachedTheme <= 26) ? sCachedTheme : 1;
        }
        try {
            PreferenceHelper pref = new PreferenceHelper(context);
            AppInfoModel info = pref.getSharedPreferenceAppInfo();
            if (info != null && info.getTheme() != null) {
                int parsed = Integer.parseInt(info.getTheme().trim());
                if (parsed >= 1 && parsed <= 26) {
                    sCachedTheme = parsed;
                    return parsed;
                }
            }
        } catch (Throwable ignored) {
        }
        return (sCachedTheme >= 1 && sCachedTheme <= 26) ? sCachedTheme : 1;
    }

    public static ThemeSpec getCurrentSpec(Context context) {
        return getSpecForTheme(getActiveTheme(context));
    }

    public static ThemeSpec getSpecForTheme(int t) {
        switch (t) {
            case 8: // Esmeralda Matrix
                return new ThemeSpec("ct_bg_8",
                        0xFF030E0A, 0xFF061B14, 0xFF030B0D,
                        0xCC0A241C, 0xE6059669,
                        0xC8091E18, 0xEB0E3B2E,
                        0xD9065F46,
                        0x6634D399, 0xFF10B981, 0xFF34D399, 0x5534D399);

            case 9: // Cinema Crimson
                return new ThemeSpec("ct_bg_9",
                        0xFF16060B, 0xFF0D0408, 0xFF060205,
                        0xCC240B14, 0xE6BE123C,
                        0xC81C0810, 0xEB3B0D1D,
                        0xD9881337,
                        0x66FB7185, 0xFFE11D48, 0xFFFB7185, 0x55FB7185);

            case 11: // Ouro Imperial
                return new ThemeSpec("ct_bg_11",
                        0xFF0E0B06, 0xFF16110A, 0xFF090704,
                        0xCC221A10, 0xE6D97706,
                        0xC81A140C, 0xEB382914,
                        0xD992400E,
                        0x66F59E0B, 0xFFF59E0B, 0xFFFDE68A, 0x55F59E0B);

            case 18: // Aurora Cyber
                return new ThemeSpec("ct_bg_18",
                        0xFF050818, 0xFF0B102B, 0xFF060818,
                        0xCC131838, 0xE60891B2,
                        0xC80E122C, 0xEB1D2452,
                        0xD9155E75,
                        0x6622D3EE, 0xFF06B6D4, 0xFF67E8F9, 0x5522D3EE);

            case 20: // Oceano Glass
                return new ThemeSpec("ct_bg_20",
                        0xFF06162E, 0xFF040E20, 0xFF020814,
                        0xCC0A2242, 0xE60284C7,
                        0xC8081B36, 0xEB0F3562,
                        0xD9075985,
                        0x6638BDF8, 0xFF38BDF8, 0xFF7DD3FC, 0x5538BDF8);

            case 21: // Pôr do Sol AMOLED
                return new ThemeSpec("ct_bg_21",
                        0xFF000000, 0xFF080408, 0xFF000000,
                        0xE0140A10, 0xE6EA580C,
                        0xE60B0609, 0xF02B111C,
                        0xD99A3412,
                        0x66F97316, 0xFFF97316, 0xFFFB923C, 0x55F97316);

            case 24: // Neon Glow (Flagship!)
                return new ThemeSpec("t24_bg",
                        0xFF060810, 0xFF0B1022, 0xFF050914,
                        0xCC171E33, 0xE6D81B60,
                        0xCC13192C, 0xEB2A1C46,
                        0xD99D174D,
                        0x66FF4D79, 0xFFFF2D55, 0xFF38F2FF, 0x55FF4D79);

            case 25: // Apple TV Minimal
                return new ThemeSpec("ct_bg_25",
                        0xFF0E131D, 0xFF0B0F17, 0xFF121824,
                        0xCC1B2434, 0xE62563EB,
                        0xCC161E2C, 0xEB27354D,
                        0xD91D4ED8,
                        0x55CBD5E1, 0xFF60A5FA, 0xFF93C5FD, 0x44CBD5E1);

            case 26: // Roxo Synthwave
                return new ThemeSpec("ct_bg_26",
                        0xFF090418, 0xFF16072D, 0xFF0C041A,
                        0xCC210B3B, 0xE6C026D3,
                        0xCC19082E, 0xEB3B1262,
                        0xD986198F,
                        0x66E879F9, 0xFFD946EF, 0xFFF0ABFC, 0x55E879F9);

            // Harmonized palettes for classic themes (1..23)
            case 2: // Cartões Coloridos (Vibrant Magenta/Gold)
                return new ThemeSpec(null,
                        0xFF091229, 0xFF121536, 0xFF080D1F,
                        0xCC1A1E42, 0xE69333EA,
                        0xC8141836, 0xEB2C225C,
                        0xD96D28D9,
                        0x66C084FC, 0xFFA855F7, 0xFFFDE047, 0x4D94A3B8);

            case 6:  // Pôster Cinema
            case 16: // Banners Grandes
                return new ThemeSpec(null,
                        0xFF120B1A, 0xFF1A1024, 0xFF0B0712,
                        0xCC231632, 0xE6DC2626,
                        0xC81B1126, 0xEB3A192E,
                        0xD9991B1B,
                        0x66F87171, 0xFFEF4444, 0xFFFCA5A5, 0x4DF87171);

            case 5:  // 4 Colunas
            case 7:  // Pilares Verticais
            case 15: // Painel Assimétrico
            case 19: // 4 Ícones HD
                return new ThemeSpec(null,
                        0xFF071426, 0xFF0C203B, 0xFF06101E,
                        0xCC122A4C, 0xE60EA5E9,
                        0xC80E223E, 0xEB183C6E,
                        0xD90369A1,
                        0x6638BDF8, 0xFF0EA5E9, 0xFF7DD3FC, 0x4D38BDF8);

            case 14: // Faixas Horizontais
            case 17: // Gaveta Lateral
            case 22: // Sidebar Moderna
            case 23: // Cantos 2x2
                return new ThemeSpec(null,
                        0xFF0D0B24, 0xFF16133B, 0xFF09071A,
                        0xCC1D194A, 0xE67C3AED,
                        0xC816133A, 0xEB2D246E,
                        0xD95B21B6,
                        0x66A78BFA, 0xFF8B5CF6, 0xFFC4B5FD, 0x4DA78BFA);

            default: // Classic Royal Blue (1, 3, 4, 10, 12, 13)
                return new ThemeSpec(null,
                        0xFF071228, 0xFF0E2044, 0xFF060E1F,
                        0xCC13264D, 0xE62563EB,
                        0xC80F1E3D, 0xEB1C3870,
                        0xD91D4ED8,
                        0x5560A5FA, 0xFF3B82F6, 0xFF93C5FD, 0x4460A5FA);
        }
    }

    /**
     * Hooked directly in mATVViewBG.loadImage() so there is ZERO 1-frame flash of background1.jpg.
     * Returns true when GlobalThemeManager takes over rendering the ImageView background.
     */
    public static boolean applyBackgroundTo(ImageView iv) {
        if (iv == null) {
            return false;
        }
        try {
            Context ctx = iv.getContext();
            if (ctx == null) {
                return false;
            }
            // Do not override mATVViewBG on HomeActivity (Home layouts control their own art)
            String cls = ctx.getClass().getSimpleName();
            if ("HomeActivity".equals(cls)) {
                return false;
            }

            ThemeSpec spec = getCurrentSpec(ctx);
            iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            if (spec.bgDrawableName != null) {
                int resId = ctx.getResources().getIdentifier(
                        spec.bgDrawableName, "drawable", ctx.getPackageName());
                if (resId != 0) {
                    iv.clearColorFilter();
                    iv.setImageResource(resId);
                    return true;
                }
            }
            // Classic themes: draw harmonized smooth atmospheric dark gradient
            GradientDrawable gd = new GradientDrawable(
                    GradientDrawable.Orientation.TL_BR,
                    new int[]{ spec.bgTop, spec.bgMid, spec.bgBottom });
            iv.clearColorFilter();
            iv.setImageDrawable(gd);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Hooked via ActivityLifecycleCallbacks on every non-Home, non-Player activity.
     */
    public static void applyToActivity(final Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            String name = activity.getClass().getSimpleName();
            if ("HomeActivity".equals(name)
                    || "SplashActivity".equals(name)
                    || name.contains("Player")
                    || name.contains("PlayActivity")) {
                return;
            }

            final ThemeSpec spec = getCurrentSpec(activity);
            final float d = getDensity(activity);

            // 1. Background image / root container
            View bgView = activity.findViewById(ID_IMAGE_BG);
            if (bgView instanceof ImageView) {
                applyBackgroundTo((ImageView) bgView);
            } else {
                View content = activity.findViewById(0x01020002);
                if (content instanceof ViewGroup && ((ViewGroup) content).getChildCount() > 0) {
                    View root = ((ViewGroup) content).getChildAt(0);
                    if (root != null) {
                        if (spec.bgDrawableName != null) {
                            int resId = activity.getResources().getIdentifier(
                                    spec.bgDrawableName, "drawable", activity.getPackageName());
                            if (resId != 0) {
                                root.setBackgroundResource(resId);
                            }
                        } else {
                            root.setBackground(new GradientDrawable(
                                    GradientDrawable.Orientation.TL_BR,
                                    new int[]{ spec.bgTop, spec.bgMid, spec.bgBottom }));
                        }
                    }
                }
            }

            // 2. Dividers (crisp luminous hairlines matching the theme)
            int[] dividers = {
                ID_HORIZ_DIVIDER, ID_VERT_DIVIDER1, ID_VERT_DIVIDER2,
                ID_DIVIDER_HOME, ID_DIVIDER_LIVE, ID_DIVIDER_MOVIE, ID_DIVIDER_SERIES
            };
            for (int i = 0; i < dividers.length; i++) {
                View div = activity.findViewById(dividers[i]);
                if (div != null) {
                    div.setBackgroundColor(spec.divider);
                }
            }

            // 3. Top navigation active tabs (replace hardcoded yellow with theme accentBright)
            int[] tabs = { ID_TXT_HOME, ID_TXT_LIVE, ID_TXT_MOVIE, ID_TXT_SERIES, ID_TXT_SETTING };
            for (int i = 0; i < tabs.length; i++) {
                View tv = activity.findViewById(tabs[i]);
                if (tv instanceof TextView) {
                    TextView textView = (TextView) tv;
                    int cur = textView.getCurrentTextColor();
                    if (isLegacyYellow(cur)) {
                        textView.setTextColor(spec.accentBright);
                    }
                }
            }

            // 4. Frosted search bars, sort spinners, back & action buttons
            int[] pillViews = {
                ID_LY_MAIN_SEARCH, ID_LY_SEARCH, ID_LY_BACK, ID_SORT_SPINNER,
                ID_BTN_BACK, ID_BTN_SEARCH, ID_BTN_FAV, ID_BTN_CATCH_UP,
                ID_BTN_PLAY, ID_BTN_TRAILER, ID_BTN_PAY, ID_BTN_TV_PAY, ID_BTN_WEB_SITE
            };
            for (int i = 0; i < pillViews.length; i++) {
                View pv = activity.findViewById(pillViews[i]);
                if (pv != null) {
                    boolean isPrimary = (pillViews[i] == ID_BTN_PLAY || pillViews[i] == ID_BTN_PAY
                            || pillViews[i] == ID_BTN_WEB_SITE);
                    pv.setBackground(makeInteractiveBg(spec, d, isPrimary ? 10 : 8, isPrimary));
                }
            }

            // 5. Detail panels (MovieInfo / SeriesInfo description & button containers)
            View descView = activity.findViewById(ID_DESCRIPTION_VIEW);
            if (descView != null) {
                descView.setBackground(makePanelBg(spec, d, 12));
            }
            View btnView = activity.findViewById(ID_BTN_VIEW);
            if (btnView != null) {
                btnView.setBackgroundColor(0x00000000);
            }

            // 6. Settings RecyclerView: automatically theme every Settings card item with glass + neon focus ring!
            View rvSetting = activity.findViewById(ID_RECYCLER_SETTING);
            if (rvSetting instanceof ViewGroup) {
                attachSettingThemeListener((ViewGroup) rvSetting, spec, d);
            }

            // 7. Playlist RecyclerView: theme playlist cards cleanly
            View rvPlaylist = activity.findViewById(ID_RECYCLER_PLAYLIST);
            if (rvPlaylist instanceof ViewGroup) {
                attachSettingThemeListener((ViewGroup) rvPlaylist, spec, d);
            }
        } catch (Throwable ignored) {
        }
    }

    /**
     * Drop-in replacement for View.setBackgroundResource(int) inside catalog adapters
     * (VodRecyclerAdapter, SeriesRecyclerAdapter, EpisodeRecyclerAdapter,
     *  MovieCreditRecyclerAdapter, RecyclerVodCategoryAdapter,
     *  RecyclerLiveCategoryAdapter, RecyclerLiveChannelAdapter).
     */
    public static void applyItemBg(View view, int resId) {
        if (view == null) {
            return;
        }
        try {
            Context ctx = view.getContext();
            if (ctx == null) {
                view.setBackgroundResource(resId);
                return;
            }
            ThemeSpec spec = getCurrentSpec(ctx);
            float d = getDensity(ctx);

            if (resId == RES_VOD_SELECTED) {
                view.setBackground(roundRect(spec.cardFocus, dp(d, 10), dp(d, 2.5f), spec.accent));
                return;
            }
            if (resId == RES_VOD_NORMAL) {
                view.setBackground(roundRect(spec.cardNormal, dp(d, 10), dp(d, 1f), spec.border));
                return;
            }
            if (resId == RES_GRID_SELECTED) {
                GradientDrawable gd = new GradientDrawable(
                        GradientDrawable.Orientation.TL_BR,
                        new int[]{ spec.surfaceFocus, spec.cardFocus });
                gd.setCornerRadius(dp(d, 10));
                gd.setStroke(dp(d, 2.5f), Color.WHITE);
                view.setBackground(gd);
                return;
            }
            if (resId == RES_GRID_NORMAL) {
                view.setBackground(roundRect(spec.surface, dp(d, 10), dp(d, 1f), spec.border));
                return;
            }
            if (resId == RES_ROW_FOCUSED) {
                view.setBackground(roundRect(spec.rowSelected, dp(d, 8), dp(d, 1.5f), spec.accentBright));
                return;
            }
            if (resId == RES_ROW_NORMAL) {
                view.setBackground(roundRect(0x30000000, dp(d, 6), 0, 0));
                return;
            }

            view.setBackgroundResource(resId);
        } catch (Throwable ignored) {
            try {
                view.setBackgroundResource(resId);
            } catch (Throwable ignored2) {
            }
        }
    }

    /**
     * Hooked inside Insets$$ExternalSyntheticOutline0.m(Context, int, TextView)
     * to replace legacy yellow/black adapter highlight colors with the active theme's colors!
     */
    public static void applyThemedTextColor(Context ctx, int colorResId, TextView tv) {
        if (ctx == null || tv == null) {
            return;
        }
        try {
            if (colorResId == COLOR_YELLOW) {
                ThemeSpec spec = getCurrentSpec(ctx);
                tv.setTextColor(spec.accentBright);
                return;
            }
            if (colorResId == COLOR_BLACK) {
                // Focused movie/series/credit poster titles sit on dark glass cards -> pure white!
                tv.setTextColor(Color.WHITE);
                return;
            }
            tv.setTextColor(ctx.getResources().getColor(colorResId));
        } catch (Throwable ignored) {
            try {
                tv.setTextColor(ctx.getResources().getColor(colorResId));
            } catch (Throwable ignored2) {
            }
        }
    }

    private static void attachSettingThemeListener(final ViewGroup vg, final ThemeSpec spec, final float d) {
        for (int i = 0; i < vg.getChildCount(); i++) {
            styleSettingCard(vg.getChildAt(i), spec, d);
        }
        vg.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() {
            @Override
            public void onChildViewAdded(View parent, View child) {
                styleSettingCard(child, spec, d);
            }

            @Override
            public void onChildViewRemoved(View parent, View child) {
            }
        });
    }

    private static void styleSettingCard(View child, ThemeSpec spec, float d) {
        if (child == null) {
            return;
        }
        try {
            StateListDrawable sld = new StateListDrawable();
            GradientDrawable focused = new GradientDrawable(
                    GradientDrawable.Orientation.TL_BR,
                    new int[]{ spec.surfaceFocus, spec.cardFocus });
            focused.setCornerRadius(dp(d, 12));
            focused.setStroke(dp(d, 2.5f), spec.accentBright);

            GradientDrawable normal = roundRect(spec.surface, dp(d, 12), dp(d, 1f), spec.border);

            sld.addState(new int[]{ STATE_FOCUSED }, focused);
            sld.addState(new int[]{ STATE_SELECTED }, focused);
            sld.addState(new int[]{ STATE_PRESSED }, focused);
            sld.addState(new int[0], normal);
            child.setBackground(sld);
        } catch (Throwable ignored) {
        }
    }

    private static Drawable makeInteractiveBg(ThemeSpec spec, float d, int radiusDp, boolean primary) {
        StateListDrawable sld = new StateListDrawable();
        int rad = dp(d, radiusDp);
        GradientDrawable focused = roundRect(spec.surfaceFocus, rad, dp(d, 2f), Color.WHITE);
        GradientDrawable normal = roundRect(
                primary ? spec.rowSelected : spec.surface,
                rad,
                dp(d, 1f),
                primary ? spec.accent : spec.border);
        sld.addState(new int[]{ STATE_FOCUSED }, focused);
        sld.addState(new int[]{ STATE_SELECTED }, focused);
        sld.addState(new int[]{ STATE_PRESSED }, focused);
        sld.addState(new int[0], normal);
        return sld;
    }

    private static GradientDrawable makePanelBg(ThemeSpec spec, float d, int radiusDp) {
        return roundRect(spec.surface, dp(d, radiusDp), dp(d, 1f), spec.border);
    }

    private static boolean isLegacyYellow(int argb) {
        int rgb = argb & 0x00FFFFFF;
        return rgb == 0x00FFEB3B || rgb == 0x00FDE407 || rgb == 0x00FFFF00 || rgb == 0x00FFC619;
    }

    public static GradientDrawable roundRect(int fillColor, int radiusPx, int strokeW, int strokeColor) {
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.RECTANGLE);
        gd.setColor(fillColor);
        gd.setCornerRadius(radiusPx);
        if (strokeW > 0) {
            gd.setStroke(strokeW, strokeColor);
        }
        return gd;
    }

    private static float getDensity(Context ctx) {
        try {
            DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
            if (dm != null && dm.density > 0f) {
                return dm.density;
            }
        } catch (Throwable ignored) {
        }
        return 2.0f;
    }

    private static int dp(float density, float dpVal) {
        return Math.max(1, Math.round(dpVal * density));
    }
}
