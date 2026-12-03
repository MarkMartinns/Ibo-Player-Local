package com.iboupdate;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.flextv.livestore.activities.MovieInfoActivity;
import com.flextv.livestore.activities.SeriesInfoActivity;
import com.flextv.livestore.helper.PreferenceHelper;
import com.flextv.livestore.helper.RealmController;
import com.flextv.livestore.models.MovieModel;
import com.flextv.livestore.models.SeriesModel;
import com.flextv.livestore.utils.ImageLoaderJava;
import java.util.ArrayList;
import java.util.List;

/**
 * Replaces the legacy PHP-panel ad WebView (MaxViewAds) inside bar/panel Home themes
 * with a live, clickable Movies & Series catalog sourced from the user's loaded playlist.
 */
public class HomeCatalogBannerHelper {

    private static final String TAG_CATALOG_BOX = "ibo_home_catalog_box";
    private static final int PLACEHOLDER_VOD = 0x7f0800a9; // default_vod_bg
    private static final int MAX_ITEMS_PER_TYPE = 14;

    private static final int FILTER_ALL = 0;
    private static final int FILTER_MOVIES = 1;
    private static final int FILTER_SERIES = 2;

    private static final class CatalogEntry {
        final boolean isSeries;
        final String id;
        final String name;
        final String extra; // category_name for movie, category_id for series
        final String posterUrl;
        final String rating;

        CatalogEntry(boolean isSeries, String id, String name, String extra, String posterUrl, String rating) {
            this.isSeries = isSeries;
            this.id = (id != null) ? id : "";
            this.name = (name != null) ? name.trim() : "";
            this.extra = (extra != null) ? extra : "";
            this.posterUrl = (posterUrl != null) ? posterUrl.trim() : "";
            this.rating = (rating != null) ? rating.trim() : "";
        }
    }

    public static void attachOrRefresh(final Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            View content = activity.findViewById(0x01020002);
            if (!(content instanceof ViewGroup) || ((ViewGroup) content).getChildCount() == 0) {
                return;
            }
            View root = ((ViewGroup) content).getChildAt(0);
            if (root == null) {
                return;
            }

            View existing = root.findViewWithTag(TAG_CATALOG_BOX);
            if (existing instanceof LinearLayout) {
                populateCatalog(activity, (LinearLayout) existing, FILTER_ALL);
                return;
            }

            View adView = findMaxViewAds(root);
            if (adView == null) {
                return;
            }

            ViewParent vp = adView.getParent();
            if (!(vp instanceof ViewGroup)) {
                return;
            }
            ViewGroup parent = (ViewGroup) vp;
            int idx = parent.indexOfChild(adView);
            ViewGroup.LayoutParams lp = adView.getLayoutParams();
            adView.setVisibility(View.GONE);

            // If parent is a hidden exo_ad_overlay or CardView, make sure parent is visible
            parent.setVisibility(View.VISIBLE);

            final LinearLayout catalogBox = new LinearLayout(activity);
            catalogBox.setTag(TAG_CATALOG_BOX);
            catalogBox.setOrientation(LinearLayout.VERTICAL);
            catalogBox.setClipChildren(false);
            catalogBox.setClipToPadding(false);

            if (lp != null) {
                parent.addView(catalogBox, idx + 1, lp);
            } else {
                parent.addView(catalogBox, new ViewGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            }

            // Wait for layout bounds so poster sizes adapt smoothly to the exact slot height
            catalogBox.post(new Runnable() {
                @Override
                public void run() {
                    if (!activity.isFinishing()) {
                        populateCatalog(activity, catalogBox, FILTER_ALL);
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static void populateCatalog(
            final Activity activity, final LinearLayout box, final int filterMode) {
        try {
            box.removeAllViews();

            final float d = getDensity(activity);
            final GlobalThemeManager.ThemeSpec spec = GlobalThemeManager.getCurrentSpec(activity);

            int boxW = box.getWidth();
            int boxH = box.getHeight();
            if (boxW <= 0 || boxH <= 0) {
                DisplayMetrics dm = activity.getResources().getDisplayMetrics();
                boxW = (dm != null) ? Math.round(dm.widthPixels * 0.65f) : dp(d, 480);
                boxH = (dm != null) ? Math.round(dm.heightPixels * 0.45f) : dp(d, 220);
            }
            final boolean compact = (boxW < dp(d, 340) || boxH < dp(d, 165));

            int padH = dp(d, compact ? 8 : 12);
            int padV = dp(d, compact ? 6 : 9);
            box.setPadding(padH, padV, padH, padV);
            box.setBackground(GlobalThemeManager.roundRect(
                    (spec.bgMid & 0x00FFFFFF) | 0xCC000000,
                    dp(d, 12), dp(d, 1.2f), spec.border));

            // 1. Load live Movies & Series from Realm
            List<CatalogEntry> movies = loadMovies(activity, MAX_ITEMS_PER_TYPE);
            List<CatalogEntry> series = loadSeries(MAX_ITEMS_PER_TYPE);

            List<CatalogEntry> display = new ArrayList<CatalogEntry>();
            if (filterMode == FILTER_MOVIES) {
                display.addAll(movies);
            } else if (filterMode == FILTER_SERIES) {
                display.addAll(series);
            } else {
                // Interleave Movies & Series for a rich mixed showcase
                int max = Math.max(movies.size(), series.size());
                for (int i = 0; i < max && display.size() < 24; i++) {
                    if (i < movies.size()) display.add(movies.get(i));
                    if (i < series.size() && display.size() < 24) display.add(series.get(i));
                }
            }

            // 2. Header Bar (Title + Filter Pills)
            LinearLayout header = new LinearLayout(activity);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout.LayoutParams hLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) hLp).bottomMargin = dp(d, compact ? 5 : 8);
            header.setLayoutParams(hLp);

            View accentDot = new View(activity);
            LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(d, 4), dp(d, compact ? 14 : 18));
            ((ViewGroup.MarginLayoutParams) dotLp).rightMargin = dp(d, 7);
            accentDot.setLayoutParams(dotLp);
            accentDot.setBackground(GlobalThemeManager.roundRect(spec.accent, dp(d, 2), 0, 0));
            header.addView(accentDot);

            TextView tvTitle = new TextView(activity);
            tvTitle.setText(compact ? "Filmes & S\u00e9ries" : "Cat\u00e1logo em Destaque \u2022 Filmes & S\u00e9ries");
            tvTitle.setTextColor(Color.WHITE);
            tvTitle.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 11f : 13f);
            tvTitle.setSingleLine(true);
            tvTitle.setEllipsize(TextUtils.TruncateAt.END);
            tvTitle.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));
            header.addView(tvTitle);

            if (!compact && (movies.size() > 0 || series.size() > 0)) {
                header.addView(makeFilterChip(activity, box, spec, d, "Todos", FILTER_ALL, filterMode == FILTER_ALL));
                if (movies.size() > 0) {
                    header.addView(makeFilterChip(activity, box, spec, d, "Filmes", FILTER_MOVIES, filterMode == FILTER_MOVIES));
                }
                if (series.size() > 0) {
                    header.addView(makeFilterChip(activity, box, spec, d, "S\u00e9ries", FILTER_SERIES, filterMode == FILTER_SERIES));
                }
            }
            box.addView(header);

            // 3. Empty state when no playlist has been loaded yet
            if (display.size() == 0) {
                LinearLayout empty = new LinearLayout(activity);
                empty.setOrientation(LinearLayout.VERTICAL);
                empty.setGravity(Gravity.CENTER);
                empty.setFocusable(true);
                empty.setClickable(true);
                empty.setPadding(dp(d, 14), dp(d, 12), dp(d, 14), dp(d, 12));
                empty.setLayoutParams(new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.0f));
                empty.setBackground(GlobalThemeManager.roundRect(spec.surface, dp(d, 10), dp(d, 1f), spec.border));

                TextView t1 = new TextView(activity);
                t1.setText("Nenhum filme ou s\u00e9rie carregado ainda");
                t1.setTextColor(Color.WHITE);
                t1.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
                t1.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 11f : 13f);
                t1.setGravity(Gravity.CENTER);
                empty.addView(t1);

                TextView t2 = new TextView(activity);
                t2.setText("Toque aqui para adicionar ou atualizar sua lista M3U / Xtream");
                t2.setTextColor(0xFFCBD5E1);
                t2.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 9.5f : 11f);
                t2.setGravity(Gravity.CENTER);
                LinearLayout.LayoutParams t2Lp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                ((ViewGroup.MarginLayoutParams) t2Lp).topMargin = dp(d, 4);
                t2.setLayoutParams(t2Lp);
                empty.addView(t2);

                empty.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                    @Override
                    public void onFocusChange(View v, boolean hasFocus) {
                        v.setBackground(GlobalThemeManager.roundRect(
                                hasFocus ? spec.surfaceFocus : spec.surface,
                                dp(d, 10), dp(d, hasFocus ? 2.5f : 1f),
                                hasFocus ? spec.accentBright : spec.border));
                    }
                });
                empty.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            Intent intent = new Intent(activity, StandalonePlaylistActivity.class);
                            intent.putExtra("is_home", true);
                            activity.startActivity(intent);
                        } catch (Throwable ignored) {
                        }
                    }
                });
                box.addView(empty);
                return;
            }

            // 4. Horizontal Scrollable Clickable Poster Carousel
            int headerEstH = dp(d, compact ? 22 : 30);
            int availH = Math.max(dp(d, 96), boxH - padV * 2 - headerEstH - dp(d, 6));
            int titleH = dp(d, compact ? 26 : 32);
            int posterH = Math.max(dp(d, 66), Math.min(dp(d, 195), availH - titleH - dp(d, 10)));
            int posterW = Math.max(dp(d, 52), Math.round(posterH * 0.68f));

            HorizontalScrollView hsv = new HorizontalScrollView(activity);
            hsv.setHorizontalScrollBarEnabled(false);
            hsv.setClipChildren(false);
            hsv.setClipToPadding(false);
            hsv.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.0f));

            LinearLayout rail = new LinearLayout(activity);
            rail.setOrientation(LinearLayout.HORIZONTAL);
            rail.setGravity(Gravity.CENTER_VERTICAL);
            rail.setClipChildren(false);
            rail.setClipToPadding(false);
            rail.setPadding(dp(d, 2), dp(d, 3), dp(d, 4), dp(d, 3));

            for (int i = 0; i < display.size(); i++) {
                final CatalogEntry entry = display.get(i);
                LinearLayout card = buildPosterCard(activity, entry, spec, d, posterW, posterH, compact);
                if (i > 0) {
                    LinearLayout.LayoutParams clp = (LinearLayout.LayoutParams) card.getLayoutParams();
                    ((ViewGroup.MarginLayoutParams) clp).leftMargin = dp(d, compact ? 7 : 10);
                    card.setLayoutParams(clp);
                }
                rail.addView(card);
            }

            hsv.addView(rail);
            box.addView(hsv);
        } catch (Throwable ignored) {
        }
    }

    private static TextView makeFilterChip(
            final Activity activity, final LinearLayout box,
            final GlobalThemeManager.ThemeSpec spec, final float d,
            String label, final int mode, final boolean active) {
        TextView chip = new TextView(activity);
        chip.setText(label);
        chip.setTextColor(Color.WHITE);
        chip.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        chip.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
        chip.setPadding(dp(d, 9), dp(d, 3), dp(d, 9), dp(d, 3));
        chip.setFocusable(true);
        chip.setClickable(true);
        chip.setBackground(GlobalThemeManager.roundRect(
                active ? spec.accent : spec.surface,
                dp(d, 10), dp(d, 1f), active ? Color.WHITE : spec.border));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) lp).leftMargin = dp(d, 6);
        chip.setLayoutParams(lp);
        chip.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                v.setBackground(GlobalThemeManager.roundRect(
                        hasFocus ? spec.surfaceFocus : (active ? spec.accent : spec.surface),
                        dp(d, 10), dp(d, hasFocus ? 2f : 1f),
                        hasFocus ? Color.WHITE : (active ? Color.WHITE : spec.border)));
            }
        });
        chip.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                populateCatalog(activity, box, mode);
            }
        });
        return chip;
    }

    private static LinearLayout buildPosterCard(
            final Activity activity, final CatalogEntry entry,
            final GlobalThemeManager.ThemeSpec spec, final float d,
            int posterW, int posterH, boolean compact) {
        final LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setFocusable(true);
        card.setClickable(true);
        card.setPadding(dp(d, 4), dp(d, 4), dp(d, 4), dp(d, 4));
        card.setBackground(GlobalThemeManager.roundRect(spec.cardNormal, dp(d, 10), dp(d, 1f), spec.border));
        card.setLayoutParams(new LinearLayout.LayoutParams(
                posterW + dp(d, 8), ViewGroup.LayoutParams.WRAP_CONTENT));

        // Poster frame with rounded corners & badges
        FrameLayout posterFrame = new FrameLayout(activity);
        posterFrame.setLayoutParams(new LinearLayout.LayoutParams(posterW, posterH));
        posterFrame.setBackground(GlobalThemeManager.roundRect(0xFF0A0E1A, dp(d, 7), 0, 0));
        if (Build.VERSION.SDK_INT >= 21) {
            posterFrame.setClipToOutline(true);
        }

        ImageView iv = new ImageView(activity);
        iv.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
        if (entry.posterUrl.length() > 4) {
            try {
                ImageLoaderJava.imageLoaderUrlWitPlaceHolder(activity, iv, entry.posterUrl, PLACEHOLDER_VOD);
            } catch (Throwable ignored) {
                iv.setImageResource(PLACEHOLDER_VOD);
            }
        } else {
            iv.setImageResource(PLACEHOLDER_VOD);
        }
        posterFrame.addView(iv);

        // Type Badge: FILME / SÉRIE
        TextView badge = new TextView(activity);
        badge.setText(entry.isSeries ? "S\u00c9RIE" : "FILME");
        badge.setTextColor(Color.WHITE);
        badge.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        badge.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 7.5f : 8.5f);
        badge.setPadding(dp(d, 5), dp(d, 1.5f), dp(d, 5), dp(d, 1.5f));
        badge.setBackground(GlobalThemeManager.roundRect(
                entry.isSeries ? 0xDD7C3AED : ((spec.accent & 0x00FFFFFF) | 0xDD000000),
                dp(d, 4), 0, 0));
        FrameLayout.LayoutParams bLp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.TOP | Gravity.LEFT);
        ((ViewGroup.MarginLayoutParams) bLp).leftMargin = dp(d, 4);
        ((ViewGroup.MarginLayoutParams) bLp).topMargin = dp(d, 4);
        badge.setLayoutParams(bLp);
        posterFrame.addView(badge);

        // Optional Rating badge
        if (entry.rating.length() > 0 && !"0".equals(entry.rating) && !"0.0".equals(entry.rating)) {
            TextView tvRate = new TextView(activity);
            tvRate.setText("\u2605 " + entry.rating);
            tvRate.setTextColor(0xFFFDE047);
            tvRate.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvRate.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 7.5f : 8.5f);
            tvRate.setPadding(dp(d, 4), dp(d, 1.5f), dp(d, 4), dp(d, 1.5f));
            tvRate.setBackground(GlobalThemeManager.roundRect(0xCC060914, dp(d, 4), 0, 0));
            FrameLayout.LayoutParams rLp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM | Gravity.RIGHT);
            ((ViewGroup.MarginLayoutParams) rLp).rightMargin = dp(d, 4);
            ((ViewGroup.MarginLayoutParams) rLp).bottomMargin = dp(d, 4);
            tvRate.setLayoutParams(rLp);
            posterFrame.addView(tvRate);
        }

        card.addView(posterFrame);

        // Title below poster
        TextView tvName = new TextView(activity);
        tvName.setText(entry.name);
        tvName.setTextColor(Color.WHITE);
        tvName.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvName.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 9f : 10f);
        tvName.setMaxLines(2);
        tvName.setEllipsize(TextUtils.TruncateAt.END);
        tvName.setGravity(Gravity.CENTER_HORIZONTAL);
        LinearLayout.LayoutParams nameLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) nameLp).topMargin = dp(d, 4);
        tvName.setLayoutParams(nameLp);
        card.addView(tvName);

        // Smooth TV D-Pad Focus highlight + Elevation
        card.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                v.setBackground(GlobalThemeManager.roundRect(
                        hasFocus ? spec.cardFocus : spec.cardNormal,
                        dp(d, 10),
                        dp(d, hasFocus ? 2.5f : 1f),
                        hasFocus ? spec.accentBright : spec.border));
                v.setScaleX(hasFocus ? 1.05f : 1.0f);
                v.setScaleY(hasFocus ? 1.05f : 1.0f);
                if (Build.VERSION.SDK_INT >= 21) {
                    v.setElevation(dp(d, hasFocus ? 10 : 1));
                }
                if (hasFocus) {
                    v.bringToFront();
                }
            }
        });

        // Click -> open exact Movie or Series Detail page directly!
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openEntry(activity, entry);
            }
        });

        return card;
    }

    private static void openEntry(Activity activity, CatalogEntry entry) {
        try {
            if (entry.isSeries) {
                Intent intent = new Intent(activity, SeriesInfoActivity.class);
                intent.putExtra("series_id", entry.id);
                intent.putExtra("name", entry.name);
                intent.putExtra("category_id", entry.extra);
                activity.startActivity(intent);
            } else {
                Intent intent = new Intent(activity, MovieInfoActivity.class);
                intent.putExtra("stream_id", entry.id);
                intent.putExtra("name", entry.name);
                intent.putExtra("category_name", entry.extra);
                activity.startActivity(intent);
            }
        } catch (Throwable ignored) {
        }
    }

    private static List<CatalogEntry> loadMovies(Activity activity, int limit) {
        List<CatalogEntry> out = new ArrayList<CatalogEntry>();
        try {
            boolean isM3u = false;
            try {
                isM3u = new PreferenceHelper(activity).getSharedPreferenceISM3U();
            } catch (Throwable ignored) {
            }
            RealmController rc = RealmController.with();
            if (rc == null) return out;
            List<MovieModel> list = rc.getMoviesByKey("", isM3u);
            if (list == null) return out;
            int total = list.size();
            if (total <= 0) return out;

            // Sample from newest end first (more likely to be latest releases) with real posters
            int scanMax = Math.min(total, 200);
            for (int i = total - 1; i >= total - scanMax && out.size() < limit; i--) {
                MovieModel m = list.get(i);
                if (m == null || m.getName() == null || m.getName().trim().length() == 0) continue;
                String icon = m.getStream_icon();
                if (icon != null && icon.trim().startsWith("http")) {
                    out.add(new CatalogEntry(false, m.getStream_id(), m.getName(),
                            m.getCategory_name(), icon, formatRating(m.getRating())));
                }
            }
            // Fill remaining slots even if posters are missing
            if (out.size() < limit) {
                for (int i = 0; i < total && out.size() < limit; i++) {
                    MovieModel m = list.get(i);
                    if (m == null || m.getName() == null || m.getName().trim().length() == 0) continue;
                    if (!containsName(out, m.getName())) {
                        out.add(new CatalogEntry(false, m.getStream_id(), m.getName(),
                                m.getCategory_name(), m.getStream_icon(), formatRating(m.getRating())));
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private static List<CatalogEntry> loadSeries(int limit) {
        List<CatalogEntry> out = new ArrayList<CatalogEntry>();
        try {
            RealmController rc = RealmController.with();
            if (rc == null) return out;
            List<SeriesModel> list = rc.getSeriesByKey("");
            if (list == null) return out;
            int total = list.size();
            if (total <= 0) return out;

            int scanMax = Math.min(total, 200);
            for (int i = total - 1; i >= total - scanMax && out.size() < limit; i--) {
                SeriesModel s = list.get(i);
                if (s == null || s.getName() == null || s.getName().trim().length() == 0) continue;
                String icon = s.getStream_icon();
                if (icon != null && icon.trim().startsWith("http")) {
                    String r = (s.getRating() > 0f) ? formatFloatRating(s.getRating()) : "";
                    out.add(new CatalogEntry(true, s.getSeries_id(), s.getName(),
                            s.getCategory_id(), icon, r));
                }
            }
            if (out.size() < limit) {
                for (int i = 0; i < total && out.size() < limit; i++) {
                    SeriesModel s = list.get(i);
                    if (s == null || s.getName() == null || s.getName().trim().length() == 0) continue;
                    if (!containsName(out, s.getName())) {
                        String r = (s.getRating() > 0f) ? formatFloatRating(s.getRating()) : "";
                        out.add(new CatalogEntry(true, s.getSeries_id(), s.getName(),
                                s.getCategory_id(), s.getStream_icon(), r));
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private static boolean containsName(List<CatalogEntry> list, String name) {
        String trimmed = name.trim();
        for (int i = 0; i < list.size(); i++) {
            if (trimmed.equalsIgnoreCase(list.get(i).name)) {
                return true;
            }
        }
        return false;
    }

    private static String formatRating(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        if (s.length() == 0 || "0".equals(s) || "0.0".equals(s) || "null".equalsIgnoreCase(s)) return "";
        try {
            float f = Float.parseFloat(s);
            if (f <= 0f) return "";
            return formatFloatRating(f);
        } catch (Throwable ignored) {
            return (s.length() <= 4) ? s : "";
        }
    }

    private static String formatFloatRating(float f) {
        int tenths = Math.round(f * 10f);
        return (tenths / 10) + "." + (tenths % 10);
    }

    private static View findMaxViewAds(View view) {
        if (view == null) return null;
        if (view.getClass().getName().endsWith("MaxViewAds")) {
            return view;
        }
        if (view instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) view;
            for (int i = 0; i < vg.getChildCount(); i++) {
                View found = findMaxViewAds(vg.getChildAt(i));
                if (found != null) return found;
            }
        }
        return null;
    }

    private static float getDensity(Context ctx) {
        try {
            DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
            if (dm != null && dm.density > 0f) return dm.density;
        } catch (Throwable ignored) {
        }
        return 2.0f;
    }

    private static int dp(float density, float dpVal) {
        return Math.max(1, Math.round(dpVal * density));
    }
}
