package com.iboupdate;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.flextv.livestore.activities.MovieInfoActivity;
import com.flextv.livestore.activities.SearchActivity;
import com.flextv.livestore.activities.SeriesInfoActivity;
import com.flextv.livestore.apps.Constants;
import com.flextv.livestore.helper.PreferenceHelper;
import com.flextv.livestore.helper.RealmController;
import com.flextv.livestore.models.MovieModel;
import com.flextv.livestore.models.SeriesModel;
import com.flextv.livestore.utils.ImageLoaderJava;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Replaces the legacy PHP-panel ad WebView (MaxViewAds) inside bar/panel Home themes
 * with a full-bleed cinematic "TOP 10 FILMES & SÉRIES DA SEMANA" Hero Banner slideshow.
 * Matches weekly TMDB trending hits directly against the user's loaded Realm playlist
 * so clicking any banner jumps straight to that movie/series (or pre-filled search).
 */
public class HomeCatalogBannerHelper {

    private static final String TAG_BANNER_BOX = "ibo_top10_hero_banner";
    private static final int PLACEHOLDER_VOD = 0x7f0800a9; // default_vod_bg
    private static final long AUTO_SLIDE_MS = 6500L;
    private static final long TMDB_CACHE_TTL_MS = 30L * 60L * 1000L; // 30 min

    private static volatile List<TmdbHit> sCachedTmdb = null;
    private static volatile long sCachedTmdbTime = 0L;
    private static volatile String sCachedLang = "";

    private static final class TmdbHit {
        final boolean isSeries;
        final String tmdbId;
        final String title;
        final String origTitle;
        final String overview;
        final String year;
        final String rating;
        final String backdropUrl;
        final String posterUrl;

        TmdbHit(boolean isSeries, String tmdbId, String title, String origTitle,
                String overview, String year, String rating,
                String backdropUrl, String posterUrl) {
            this.isSeries = isSeries;
            this.tmdbId = tmdbId;
            this.title = title;
            this.origTitle = origTitle;
            this.overview = overview;
            this.year = year;
            this.rating = rating;
            this.backdropUrl = backdropUrl;
            this.posterUrl = posterUrl;
        }
    }

    private static final class LocalMatch {
        final String id;
        final String name;
        final String extra;

        LocalMatch(String id, String name, String extra) {
            this.id = (id != null) ? id : "";
            this.name = (name != null) ? name : "";
            this.extra = (extra != null) ? extra : "";
        }
    }

    private static final class BannerItem {
        int rank;
        final boolean isSeries;
        final String title;
        final String overview;
        final String year;
        final String rating;
        final String imageUrl;
        final boolean inPlaylist;
        final String localId;
        final String localName;
        final String localExtra; // category_name (movie) or category_id (series)

        BannerItem(int rank, boolean isSeries, String title, String overview,
                   String year, String rating, String imageUrl,
                   boolean inPlaylist, String localId, String localName, String localExtra) {
            this.rank = rank;
            this.isSeries = isSeries;
            this.title = title;
            this.overview = overview;
            this.year = year;
            this.rating = rating;
            this.imageUrl = imageUrl;
            this.inPlaylist = inPlaylist;
            this.localId = (localId != null) ? localId : "";
            this.localName = (localName != null) ? localName : "";
            this.localExtra = (localExtra != null) ? localExtra : "";
        }
    }

    private static final class BannerController {
        final Activity activity;
        final FrameLayout container;
        final Handler handler = new Handler(Looper.getMainLooper());
        List<BannerItem> items = new ArrayList<BannerItem>();
        int currentIndex = 0;
        boolean paused = false;
        boolean loadedOnce = false;
        int lastRealmSignature = -1;

        ImageView ivBackdrop;
        TextView tvRank;
        TextView tvType;
        TextView tvMeta;
        TextView tvInList;
        TextView tvTitle;
        TextView tvOverview;
        TextView tvAction;
        LinearLayout dotsRow;
        FrameLayout heroTapTarget;

        final Runnable autoTicker = new Runnable() {
            @Override
            public void run() {
                if (activity.isFinishing() || activity.isDestroyed()) {
                    return;
                }
                if (!paused && items.size() > 1) {
                    showSlide((currentIndex + 1) % items.size(), true);
                }
                handler.postDelayed(this, AUTO_SLIDE_MS);
            }
        };

        BannerController(Activity activity, FrameLayout container) {
            this.activity = activity;
            this.container = container;
        }

        void startAutoSlide() {
            handler.removeCallbacks(autoTicker);
            handler.postDelayed(autoTicker, AUTO_SLIDE_MS);
        }

        void showSlide(int idx, boolean resetTimer) {
            if (items == null || items.size() == 0) {
                return;
            }
            if (idx < 0) idx = items.size() - 1;
            if (idx >= items.size()) idx = 0;
            currentIndex = idx;

            final BannerItem item = items.get(currentIndex);
            final float d = getDensity(activity);
            final GlobalThemeManager.ThemeSpec spec = GlobalThemeManager.getCurrentSpec(activity);

            if (ivBackdrop != null) {
                if (item.imageUrl != null && item.imageUrl.length() > 4) {
                    try {
                        ImageLoaderJava.imageLoaderUrlWitPlaceHolder(
                                activity, ivBackdrop, item.imageUrl, PLACEHOLDER_VOD);
                    } catch (Throwable ignored) {
                        ivBackdrop.setImageResource(PLACEHOLDER_VOD);
                    }
                } else {
                    ivBackdrop.setImageResource(PLACEHOLDER_VOD);
                }
            }

            if (tvRank != null) {
                tvRank.setText("\uD83D\uDD25 TOP " + item.rank + " DA SEMANA");
            }
            if (tvType != null) {
                tvType.setText(item.isSeries ? "S\u00c9RIE" : "FILME");
                tvType.setBackground(GlobalThemeManager.roundRect(
                        item.isSeries ? 0xDD7C3AED : 0xDD0284C7, dp(d, 5), 0, 0));
            }
            if (tvMeta != null) {
                StringBuilder mb = new StringBuilder();
                if (item.rating != null && item.rating.length() > 0) {
                    mb.append("\u2605 ").append(item.rating);
                }
                if (item.year != null && item.year.length() > 0) {
                    if (mb.length() > 0) mb.append("  \u2022  ");
                    mb.append(item.year);
                }
                if (mb.length() > 0) {
                    tvMeta.setText(mb.toString());
                    tvMeta.setVisibility(View.VISIBLE);
                } else {
                    tvMeta.setVisibility(View.GONE);
                }
            }
            if (tvInList != null) {
                tvInList.setVisibility(item.inPlaylist ? View.VISIBLE : View.GONE);
            }
            if (tvTitle != null) {
                tvTitle.setText(item.title);
            }
            if (tvOverview != null) {
                if (item.overview != null && item.overview.length() > 0) {
                    tvOverview.setText(item.overview);
                    tvOverview.setVisibility(View.VISIBLE);
                } else {
                    tvOverview.setVisibility(View.GONE);
                }
            }
            if (tvAction != null) {
                tvAction.setText(item.inPlaylist ? "\u25b6  Assistir agora" : "\uD83D\uDD0D  Buscar na sua lista");
                tvAction.setBackground(GlobalThemeManager.roundRect(
                        item.inPlaylist ? spec.accent : 0xCC1E293B,
                        dp(d, 8), dp(d, 1f),
                        item.inPlaylist ? 0xAAFFFFFF : spec.border));
            }
            updateDots(spec, d);

            if (resetTimer) {
                startAutoSlide();
            }
        }

        void updateDots(GlobalThemeManager.ThemeSpec spec, float d) {
            if (dotsRow == null) return;
            dotsRow.removeAllViews();
            int count = Math.min(items.size(), 10);
            for (int i = 0; i < count; i++) {
                final int targetIdx = i;
                boolean active = (i == currentIndex);
                View dot = new View(activity);
                int w = dp(d, active ? 18 : 6);
                int h = dp(d, 6);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(w, h);
                if (i > 0) {
                    ((ViewGroup.MarginLayoutParams) lp).leftMargin = dp(d, 4);
                }
                dot.setLayoutParams(lp);
                dot.setBackground(GlobalThemeManager.roundRect(
                        active ? spec.accentBright : 0x77FFFFFF, dp(d, 3), 0, 0));
                dot.setClickable(true);
                dot.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        showSlide(targetIdx, true);
                    }
                });
                dotsRow.addView(dot);
            }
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

            View existing = root.findViewWithTag(TAG_BANNER_BOX);
            if (existing instanceof FrameLayout) {
                Object ctrlTag = existing.getTag();
                // Refresh matching against Realm if playlist count changed
                FrameLayout existingBox = (FrameLayout) existing;
                if (existingBox.getChildCount() > 0) {
                    Object childTag = existingBox.getChildAt(0).getTag();
                    if (childTag instanceof BannerController) {
                        BannerController ctrl = (BannerController) childTag;
                        int sig = computeRealmSignature(activity);
                        if (!ctrl.loadedOnce || sig != ctrl.lastRealmSignature) {
                            ctrl.lastRealmSignature = sig;
                            loadAndBindTop10(ctrl);
                        }
                        return;
                    }
                }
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
            parent.setVisibility(View.VISIBLE);

            final FrameLayout bannerContainer = new FrameLayout(activity);
            bannerContainer.setTag(TAG_BANNER_BOX);
            bannerContainer.setClipChildren(true);
            bannerContainer.setClipToPadding(true);

            if (lp != null) {
                parent.addView(bannerContainer, idx + 1, lp);
            } else {
                parent.addView(bannerContainer, new ViewGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            }

            final BannerController ctrl = new BannerController(activity, bannerContainer);
            bannerContainer.post(new Runnable() {
                @Override
                public void run() {
                    if (!activity.isFinishing()) {
                        buildHeroUi(ctrl);
                        ctrl.lastRealmSignature = computeRealmSignature(activity);
                        loadAndBindTop10(ctrl);
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static void buildHeroUi(final BannerController ctrl) {
        final Activity activity = ctrl.activity;
        final FrameLayout container = ctrl.container;
        container.removeAllViews();

        final float d = getDensity(activity);
        final GlobalThemeManager.ThemeSpec spec = GlobalThemeManager.getCurrentSpec(activity);

        int boxW = container.getWidth();
        int boxH = container.getHeight();
        if (boxW <= 0 || boxH <= 0) {
            DisplayMetrics dm = activity.getResources().getDisplayMetrics();
            boxW = (dm != null) ? Math.round(dm.widthPixels * 0.65f) : dp(d, 480);
            boxH = (dm != null) ? Math.round(dm.heightPixels * 0.45f) : dp(d, 220);
        }
        final boolean compact = (boxW < dp(d, 320) || boxH < dp(d, 155));

        final FrameLayout hero = new FrameLayout(activity);
        hero.setTag(ctrl);
        hero.setFocusable(true);
        hero.setClickable(true);
        hero.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        hero.setBackground(GlobalThemeManager.roundRect(spec.bgTop, dp(d, 14), dp(d, 1.5f), spec.border));
        if (Build.VERSION.SDK_INT >= 21) {
            hero.setClipToOutline(true);
        }
        ctrl.heroTapTarget = hero;

        // Layer 1: Full-Bleed Widescreen Backdrop Image
        ImageView backdrop = new ImageView(activity);
        backdrop.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        backdrop.setScaleType(ImageView.ScaleType.CENTER_CROP);
        backdrop.setBackgroundColor(spec.bgTop);
        hero.addView(backdrop);
        ctrl.ivBackdrop = backdrop;

        // Layer 2A: Left-to-Right Cinematic Dark Scrim
        View leftScrim = new View(activity);
        leftScrim.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        leftScrim.setBackground(new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{ 0xEB050812, 0xB8060A16, 0x26060A16 }));
        hero.addView(leftScrim);

        // Layer 2B: Bottom-to-Top Vignette Scrim
        View bottomScrim = new View(activity);
        bottomScrim.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        bottomScrim.setBackground(new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{ 0x20050812, 0x10050812, 0xE6040710 }));
        hero.addView(bottomScrim);

        // Layer 3: Glowing Focus Border Overlay
        final View focusRing = new View(activity);
        focusRing.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        focusRing.setBackground(GlobalThemeManager.roundRect(0x00000000, dp(d, 14), dp(d, 1.5f), spec.border));
        hero.addView(focusRing);

        // Layer 4: Content Column (Top badges + Bottom Hero Title, Synopsis, CTA)
        LinearLayout contentCol = new LinearLayout(activity);
        contentCol.setOrientation(LinearLayout.VERTICAL);
        int padH = dp(d, compact ? 10 : 18);
        int padV = dp(d, compact ? 8 : 14);
        contentCol.setPadding(padH, padV, padH, padV);
        contentCol.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // Top Ribbon: TOP # DA SEMANA + FILME/SÉRIE + ★ Rating + ✓ NA LISTA
        LinearLayout topRibbon = new LinearLayout(activity);
        topRibbon.setOrientation(LinearLayout.HORIZONTAL);
        topRibbon.setGravity(Gravity.CENTER_VERTICAL);
        topRibbon.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView tvRank = new TextView(activity);
        tvRank.setText("\uD83D\uDD25 TOP 10 DA SEMANA");
        tvRank.setTextColor(Color.WHITE);
        tvRank.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvRank.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 8.5f : 10.5f);
        tvRank.setPadding(dp(d, compact ? 6 : 9), dp(d, 3), dp(d, compact ? 6 : 9), dp(d, 3));
        tvRank.setBackground(GlobalThemeManager.roundRect(0xE6FF2D55, dp(d, 6), dp(d, 1f), 0x80FFFFFF));
        topRibbon.addView(tvRank);
        ctrl.tvRank = tvRank;

        TextView tvType = new TextView(activity);
        tvType.setText("FILME");
        tvType.setTextColor(Color.WHITE);
        tvType.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvType.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 8f : 9.5f);
        tvType.setPadding(dp(d, 6), dp(d, 3), dp(d, 6), dp(d, 3));
        LinearLayout.LayoutParams typeLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) typeLp).leftMargin = dp(d, 6);
        tvType.setLayoutParams(typeLp);
        topRibbon.addView(tvType);
        ctrl.tvType = tvType;

        TextView tvMeta = new TextView(activity);
        tvMeta.setTextColor(0xFFFDE047);
        tvMeta.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvMeta.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 8.5f : 10f);
        tvMeta.setPadding(dp(d, 6), dp(d, 2.5f), dp(d, 6), dp(d, 2.5f));
        tvMeta.setBackground(GlobalThemeManager.roundRect(0xB3060A16, dp(d, 6), 0, 0));
        LinearLayout.LayoutParams metaLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) metaLp).leftMargin = dp(d, 6);
        tvMeta.setLayoutParams(metaLp);
        tvMeta.setVisibility(View.GONE);
        topRibbon.addView(tvMeta);
        ctrl.tvMeta = tvMeta;

        if (!compact) {
            TextView tvInList = new TextView(activity);
            tvInList.setText("\u2713 NA SUA LISTA");
            tvInList.setTextColor(Color.WHITE);
            tvInList.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
            tvInList.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9f);
            tvInList.setPadding(dp(d, 7), dp(d, 3), dp(d, 7), dp(d, 3));
            tvInList.setBackground(GlobalThemeManager.roundRect(0xDD10B981, dp(d, 6), 0, 0));
            LinearLayout.LayoutParams ilLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) ilLp).leftMargin = dp(d, 6);
            tvInList.setLayoutParams(ilLp);
            tvInList.setVisibility(View.GONE);
            topRibbon.addView(tvInList);
            ctrl.tvInList = tvInList;
        }
        contentCol.addView(topRibbon);

        // Flexible spacer pushing title/synopsis/CTA to bottom
        View spacer = new View(activity);
        spacer.setLayoutParams(new LinearLayout.LayoutParams(1, 0, 1.0f));
        contentCol.addView(spacer);

        // Hero Title
        TextView tvTitle = new TextView(activity);
        tvTitle.setText("Carregando Top 10 da Semana...");
        tvTitle.setTextColor(Color.WHITE);
        tvTitle.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 13.5f : 19f);
        tvTitle.setMaxLines(compact ? 2 : 1);
        tvTitle.setEllipsize(TextUtils.TruncateAt.END);
        contentCol.addView(tvTitle);
        ctrl.tvTitle = tvTitle;

        // Hero Synopsis (hidden on very small compact slots)
        if (!compact) {
            TextView tvOverview = new TextView(activity);
            tvOverview.setTextColor(0xFFD8E1F0);
            tvOverview.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            tvOverview.setMaxLines(2);
            tvOverview.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams ovLp = new LinearLayout.LayoutParams(
                    Math.round(boxW * 0.72f), ViewGroup.LayoutParams.WRAP_CONTENT);
            ((ViewGroup.MarginLayoutParams) ovLp).topMargin = dp(d, 4);
            tvOverview.setLayoutParams(ovLp);
            tvOverview.setVisibility(View.GONE);
            contentCol.addView(tvOverview);
            ctrl.tvOverview = tvOverview;
        }

        // Bottom Bar: Left CTA Button + Right Dots & Prev/Next Arrows
        LinearLayout bottomRow = new LinearLayout(activity);
        bottomRow.setOrientation(LinearLayout.HORIZONTAL);
        bottomRow.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams bRowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) bRowLp).topMargin = dp(d, compact ? 6 : 10);
        bottomRow.setLayoutParams(bRowLp);

        TextView tvAction = new TextView(activity);
        tvAction.setText("\u25b6  Assistir agora");
        tvAction.setTextColor(Color.WHITE);
        tvAction.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tvAction.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 9.5f : 11.5f);
        tvAction.setPadding(dp(d, compact ? 10 : 14), dp(d, compact ? 4 : 6),
                dp(d, compact ? 10 : 14), dp(d, compact ? 4 : 6));
        tvAction.setBackground(GlobalThemeManager.roundRect(spec.accent, dp(d, 8), dp(d, 1f), 0x80FFFFFF));
        bottomRow.addView(tvAction);
        ctrl.tvAction = tvAction;

        View bottomSpacer = new View(activity);
        bottomSpacer.setLayoutParams(new LinearLayout.LayoutParams(0, 1, 1.0f));
        bottomRow.addView(bottomSpacer);

        // Slide Indicator Dots
        LinearLayout dotsRow = new LinearLayout(activity);
        dotsRow.setOrientation(LinearLayout.HORIZONTAL);
        dotsRow.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams dotsLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ((ViewGroup.MarginLayoutParams) dotsLp).rightMargin = dp(d, compact ? 4 : 8);
        dotsRow.setLayoutParams(dotsLp);
        bottomRow.addView(dotsRow);
        ctrl.dotsRow = dotsRow;

        // Prev & Next frosted circular arrows (clickable + TV D-Pad focusable)
        TextView btnPrev = makeNavArrow(activity, "\u2039", spec, d, compact);
        btnPrev.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ctrl.showSlide(ctrl.currentIndex - 1, true);
            }
        });
        bottomRow.addView(btnPrev);

        TextView btnNext = makeNavArrow(activity, "\u203a", spec, d, compact);
        LinearLayout.LayoutParams nLp = (LinearLayout.LayoutParams) btnNext.getLayoutParams();
        ((ViewGroup.MarginLayoutParams) nLp).leftMargin = dp(d, 5);
        btnNext.setLayoutParams(nLp);
        btnNext.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ctrl.showSlide(ctrl.currentIndex + 1, true);
            }
        });
        bottomRow.addView(btnNext);

        contentCol.addView(bottomRow);
        hero.addView(contentCol);

        // Focus & Click on the Hero Banner itself
        hero.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                ctrl.paused = hasFocus;
                focusRing.setBackground(GlobalThemeManager.roundRect(
                        0x00000000, dp(d, 14),
                        dp(d, hasFocus ? 3f : 1.5f),
                        hasFocus ? spec.accentBright : spec.border));
                if (Build.VERSION.SDK_INT >= 21) {
                    v.setElevation(dp(d, hasFocus ? 10 : 2));
                }
            }
        });

        hero.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (ctrl.items != null && ctrl.currentIndex >= 0 && ctrl.currentIndex < ctrl.items.size()) {
                    openBannerItem(activity, ctrl.items.get(ctrl.currentIndex));
                }
            }
        });

        container.addView(hero);
    }

    private static TextView makeNavArrow(
            Activity activity, String glyph, final GlobalThemeManager.ThemeSpec spec,
            final float d, boolean compact) {
        int sz = dp(d, compact ? 22 : 28);
        TextView btn = new TextView(activity);
        btn.setText(glyph);
        btn.setTextColor(Color.WHITE);
        btn.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        btn.setTextSize(TypedValue.COMPLEX_UNIT_SP, compact ? 13f : 16f);
        btn.setGravity(Gravity.CENTER);
        btn.setFocusable(true);
        btn.setClickable(true);
        btn.setLayoutParams(new LinearLayout.LayoutParams(sz, sz));
        btn.setBackground(GlobalThemeManager.roundRect(0xB80E1628, sz / 2, dp(d, 1f), 0x70FFFFFF));
        btn.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                v.setBackground(GlobalThemeManager.roundRect(
                        hasFocus ? spec.accent : 0xB80E1628,
                        sz / 2, dp(d, hasFocus ? 2f : 1f),
                        hasFocus ? Color.WHITE : 0x70FFFFFF));
            }
        });
        return btn;
    }

    private static void loadAndBindTop10(final BannerController ctrl) {
        final Activity activity = ctrl.activity;
        ctrl.loadedOnce = true;

        // Snapshot user's local Realm movies & series into plain thread-safe Strings on main thread
        final Map<String, LocalMatch> movieByTmdb = new HashMap<String, LocalMatch>();
        final Map<String, LocalMatch> movieByNorm = new HashMap<String, LocalMatch>();
        final Map<String, LocalMatch> seriesByTmdb = new HashMap<String, LocalMatch>();
        final Map<String, LocalMatch> seriesByNorm = new HashMap<String, LocalMatch>();
        final List<BannerItem> localFallback = new ArrayList<BannerItem>();

        snapshotLocalRealm(activity, movieByTmdb, movieByNorm, seriesByTmdb, seriesByNorm, localFallback);

        // Immediately display local fallback if available so there is zero blank delay while TMDB loads
        if (localFallback.size() > 0 && ctrl.items.size() == 0) {
            ctrl.items = localFallback;
            ctrl.showSlide(0, true);
        }

        final String tmdbLang = resolveTmdbLang(activity);
        new Thread(new Runnable() {
            @Override
            public void run() {
                final List<TmdbHit> hits = getOrFetchWeeklyTrending(tmdbLang);
                final List<BannerItem> built = mergeTop10(
                        hits, movieByTmdb, movieByNorm, seriesByTmdb, seriesByNorm, localFallback);

                ctrl.handler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (activity.isFinishing() || activity.isDestroyed()) {
                            return;
                        }
                        if (built.size() > 0) {
                            ctrl.items = built;
                            ctrl.showSlide(0, true);
                        }
                    }
                });
            }
        }).start();
    }

    private static List<BannerItem> mergeTop10(
            List<TmdbHit> tmdbHits,
            Map<String, LocalMatch> movieByTmdb,
            Map<String, LocalMatch> movieByNorm,
            Map<String, LocalMatch> seriesByTmdb,
            Map<String, LocalMatch> seriesByNorm,
            List<BannerItem> localFallback) {
        List<BannerItem> matched = new ArrayList<BannerItem>();
        List<BannerItem> unmatched = new ArrayList<BannerItem>();

        if (tmdbHits != null && tmdbHits.size() > 0) {
            for (int i = 0; i < tmdbHits.size(); i++) {
                TmdbHit h = tmdbHits.get(i);
                String img = (h.backdropUrl.length() > 4) ? h.backdropUrl : h.posterUrl;
                if (img.length() <= 4) continue;

                if (!h.isSeries) {
                    LocalMatch m = null;
                    if (h.tmdbId.length() > 0) m = movieByTmdb.get(h.tmdbId);
                    if (m == null) m = movieByNorm.get(normalizeTitle(h.title));
                    if (m == null && h.origTitle.length() > 0) m = movieByNorm.get(normalizeTitle(h.origTitle));

                    if (m != null) {
                        matched.add(new BannerItem(0, false, h.title, h.overview, h.year, h.rating, img,
                                true, m.id, m.name, m.extra));
                    } else if (unmatched.size() < 10) {
                        unmatched.add(new BannerItem(0, false, h.title, h.overview, h.year, h.rating, img,
                                false, "", h.title, ""));
                    }
                } else {
                    LocalMatch s = null;
                    if (h.tmdbId.length() > 0) s = seriesByTmdb.get(h.tmdbId);
                    if (s == null) s = seriesByNorm.get(normalizeTitle(h.title));
                    if (s == null && h.origTitle.length() > 0) s = seriesByNorm.get(normalizeTitle(h.origTitle));

                    if (s != null) {
                        matched.add(new BannerItem(0, true, h.title, h.overview, h.year, h.rating, img,
                                true, s.id, s.name, s.extra));
                    } else if (unmatched.size() < 10) {
                        unmatched.add(new BannerItem(0, true, h.title, h.overview, h.year, h.rating, img,
                                false, "", h.title, ""));
                    }
                }
            }
        }

        List<BannerItem> finalTop10 = new ArrayList<BannerItem>();
        for (int i = 0; i < matched.size() && finalTop10.size() < 10; i++) {
            finalTop10.add(matched.get(i));
        }
        for (int i = 0; i < unmatched.size() && finalTop10.size() < 10; i++) {
            finalTop10.add(unmatched.get(i));
        }
        if (finalTop10.size() == 0 && localFallback != null) {
            for (int i = 0; i < localFallback.size() && finalTop10.size() < 10; i++) {
                finalTop10.add(localFallback.get(i));
            }
        }

        // Assign clean sequential rank #1 .. #10
        for (int i = 0; i < finalTop10.size(); i++) {
            finalTop10.get(i).rank = i + 1;
        }
        return finalTop10;
    }

    private static List<TmdbHit> getOrFetchWeeklyTrending(String lang) {
        long now = System.currentTimeMillis();
        if (sCachedTmdb != null && sCachedTmdb.size() > 0
                && lang.equals(sCachedLang)
                && (now - sCachedTmdbTime) < TMDB_CACHE_TTL_MS) {
            return sCachedTmdb;
        }

        String apiKey = Constants.IMDB_KEY;
        if (apiKey == null || apiKey.trim().length() < 8) {
            apiKey = "d96abf17668601f56b3d7b8336a61933";
        }

        List<TmdbHit> result = new ArrayList<TmdbHit>();
        for (int page = 1; page <= 2; page++) {
            HttpURLConnection conn = null;
            BufferedReader br = null;
            try {
                String endpoint = "https://api.themoviedb.org/3/trending/all/week?api_key="
                        + apiKey + "&language=" + lang + "&page=" + page;
                URL url = new URL(endpoint);
                conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("GET");
                conn.setConnectTimeout(7000);
                conn.setReadTimeout(7000);
                if (conn.getResponseCode() != 200) {
                    continue;
                }
                InputStream is = conn.getInputStream();
                br = new BufferedReader(new InputStreamReader(is, "UTF-8"));
                StringBuilder sb = new StringBuilder();
                String line;
                while ((line = br.readLine()) != null) {
                    sb.append(line);
                }
                JSONObject json = new JSONObject(sb.toString());
                JSONArray arr = json.optJSONArray("results");
                if (arr == null) continue;

                for (int i = 0; i < arr.length(); i++) {
                    JSONObject obj = arr.optJSONObject(i);
                    if (obj == null) continue;
                    String mediaType = obj.optString("media_type", "");
                    boolean isSeries;
                    if ("movie".equalsIgnoreCase(mediaType)) {
                        isSeries = false;
                    } else if ("tv".equalsIgnoreCase(mediaType)) {
                        isSeries = true;
                    } else {
                        continue; // skip "person"
                    }
                    String id = String.valueOf(obj.optInt("id", 0));
                    String title = isSeries ? obj.optString("name", "") : obj.optString("title", "");
                    String origTitle = isSeries ? obj.optString("original_name", "") : obj.optString("original_title", "");
                    if (title.trim().length() == 0) title = origTitle;
                    if (title.trim().length() == 0) continue;

                    String backdrop = obj.optString("backdrop_path", "");
                    String poster = obj.optString("poster_path", "");
                    if ("null".equalsIgnoreCase(backdrop)) backdrop = "";
                    if ("null".equalsIgnoreCase(poster)) poster = "";
                    String backdropUrl = (backdrop.length() > 2) ? ("https://image.tmdb.org/t/p/w1280" + backdrop) : "";
                    String posterUrl = (poster.length() > 2) ? ("https://image.tmdb.org/t/p/w780" + poster) : "";
                    if (backdropUrl.length() == 0 && posterUrl.length() == 0) continue;

                    String overview = obj.optString("overview", "").trim();
                    String date = isSeries ? obj.optString("first_air_date", "") : obj.optString("release_date", "");
                    String year = (date != null && date.length() >= 4) ? date.substring(0, 4) : "";
                    double vote = obj.optDouble("vote_average", 0.0);
                    String rating = (vote > 0.1) ? formatFloatRating((float) vote) : "";

                    result.add(new TmdbHit(isSeries, id, title.trim(), origTitle.trim(),
                            overview, year, rating, backdropUrl, posterUrl));
                }
            } catch (Throwable ignored) {
            } finally {
                try { if (br != null) br.close(); } catch (Throwable ignored) {}
                try { if (conn != null) conn.disconnect(); } catch (Throwable ignored) {}
            }
        }

        if (result.size() > 0) {
            sCachedTmdb = result;
            sCachedTmdbTime = now;
            sCachedLang = lang;
        }
        return result;
    }

    private static void snapshotLocalRealm(
            Activity activity,
            Map<String, LocalMatch> movieByTmdb,
            Map<String, LocalMatch> movieByNorm,
            Map<String, LocalMatch> seriesByTmdb,
            Map<String, LocalMatch> seriesByNorm,
            List<BannerItem> localFallback) {
        try {
            boolean isM3u = false;
            try {
                isM3u = new PreferenceHelper(activity).getSharedPreferenceISM3U();
            } catch (Throwable ignored) {
            }
            RealmController rc = RealmController.with();
            if (rc == null) return;

            List<MovieModel> movies = rc.getMoviesByKey("", isM3u);
            if (movies != null) {
                int total = movies.size();
                for (int i = 0; i < total; i++) {
                    MovieModel m = movies.get(i);
                    if (m == null) continue;
                    String nm = m.getName();
                    if (nm == null || nm.trim().length() == 0) continue;
                    LocalMatch lm = new LocalMatch(m.getStream_id(), nm, m.getCategory_name());
                    String tid = m.getTmdb_id();
                    if (tid != null && tid.trim().length() > 0 && !"0".equals(tid.trim())) {
                        movieByTmdb.put(tid.trim(), lm);
                    }
                    String norm = normalizeTitle(nm);
                    if (norm.length() > 1 && !movieByNorm.containsKey(norm)) {
                        movieByNorm.put(norm, lm);
                    }
                }
                for (int i = total - 1; i >= 0 && localFallback.size() < 5; i--) {
                    MovieModel m = movies.get(i);
                    if (m == null || m.getName() == null) continue;
                    String icon = m.getStream_icon();
                    if (icon != null && icon.trim().startsWith("http")) {
                        localFallback.add(new BannerItem(localFallback.size() + 1, false,
                                m.getName().trim(), "", "", formatRating(m.getRating()), icon.trim(),
                                true, m.getStream_id(), m.getName(), m.getCategory_name()));
                    }
                }
            }

            List<SeriesModel> series = rc.getSeriesByKey("");
            if (series != null) {
                int total = series.size();
                for (int i = 0; i < total; i++) {
                    SeriesModel s = series.get(i);
                    if (s == null) continue;
                    String nm = s.getName();
                    if (nm == null || nm.trim().length() == 0) continue;
                    LocalMatch ls = new LocalMatch(s.getSeries_id(), nm, s.getCategory_id());
                    String tid = s.getTmdb();
                    if (tid != null && tid.trim().length() > 0 && !"0".equals(tid.trim())) {
                        seriesByTmdb.put(tid.trim(), ls);
                    }
                    String norm = normalizeTitle(nm);
                    if (norm.length() > 1 && !seriesByNorm.containsKey(norm)) {
                        seriesByNorm.put(norm, ls);
                    }
                }
                for (int i = total - 1; i >= 0 && localFallback.size() < 10; i--) {
                    SeriesModel s = series.get(i);
                    if (s == null || s.getName() == null) continue;
                    String icon = s.getStream_icon();
                    if (icon != null && icon.trim().startsWith("http")) {
                        String r = (s.getRating() > 0f) ? formatFloatRating(s.getRating()) : "";
                        localFallback.add(new BannerItem(localFallback.size() + 1, true,
                                s.getName().trim(), "", "", r, icon.trim(),
                                true, s.getSeries_id(), s.getName(), s.getCategory_id()));
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void openBannerItem(Activity activity, BannerItem item) {
        try {
            if (item.inPlaylist && item.localName.length() > 0) {
                if (item.isSeries) {
                    Intent intent = new Intent(activity, SeriesInfoActivity.class);
                    intent.putExtra("series_id", item.localId);
                    intent.putExtra("name", item.localName);
                    intent.putExtra("category_id", item.localExtra);
                    activity.startActivity(intent);
                } else {
                    Intent intent = new Intent(activity, MovieInfoActivity.class);
                    intent.putExtra("stream_id", item.localId);
                    intent.putExtra("name", item.localName);
                    intent.putExtra("category_name", item.localExtra);
                    activity.startActivity(intent);
                }
                return;
            }

            // Try quick Realm substring lookup on title before falling back to SearchActivity
            RealmController rc = RealmController.with();
            if (rc != null && item.title.length() >= 3) {
                String query = item.title;
                int colon = query.indexOf(':');
                if (colon >= 4) {
                    query = query.substring(0, colon).trim();
                }
                if (item.isSeries) {
                    List<SeriesModel> hits = rc.getSeriesByKey(query);
                    if (hits != null && hits.size() > 0 && hits.get(0) != null) {
                        SeriesModel s = hits.get(0);
                        Intent intent = new Intent(activity, SeriesInfoActivity.class);
                        intent.putExtra("series_id", s.getSeries_id() != null ? s.getSeries_id() : "");
                        intent.putExtra("name", s.getName() != null ? s.getName() : "");
                        intent.putExtra("category_id", s.getCategory_id() != null ? s.getCategory_id() : "");
                        activity.startActivity(intent);
                        return;
                    }
                } else {
                    boolean isM3u = false;
                    try { isM3u = new PreferenceHelper(activity).getSharedPreferenceISM3U(); } catch (Throwable ignored) {}
                    List<MovieModel> hits = rc.getMoviesByKey(query, isM3u);
                    if (hits != null && hits.size() > 0 && hits.get(0) != null) {
                        MovieModel m = hits.get(0);
                        Intent intent = new Intent(activity, MovieInfoActivity.class);
                        intent.putExtra("stream_id", m.getStream_id() != null ? m.getStream_id() : "");
                        intent.putExtra("name", m.getName() != null ? m.getName() : "");
                        intent.putExtra("category_name", m.getCategory_name() != null ? m.getCategory_name() : "");
                        activity.startActivity(intent);
                        return;
                    }
                }
            }

            // Fallback: open SearchActivity pre-filled with the exact Top 10 title!
            Intent search = new Intent(activity, SearchActivity.class);
            search.putExtra("is_live", false);
            search.putExtra("search_key", item.title);
            activity.startActivity(search);
        } catch (Throwable ignored) {
        }
    }

    private static int computeRealmSignature(Activity activity) {
        try {
            boolean isM3u = false;
            try { isM3u = new PreferenceHelper(activity).getSharedPreferenceISM3U(); } catch (Throwable ignored) {}
            RealmController rc = RealmController.with();
            if (rc == null) return 0;
            List<MovieModel> m = rc.getMoviesByKey("", isM3u);
            List<SeriesModel> s = rc.getSeriesByKey("");
            return ((m != null) ? m.size() : 0) * 31 + ((s != null) ? s.size() : 0);
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static String normalizeTitle(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        // Strip common IPTV quality / year / tag suffixes: (2025), [4K], [L], [LEG], [DUB], | FHD
        s = s.replaceAll("\\([^)]*\\)", " ");
        s = s.replaceAll("\\[[^\\]]*\\]", " ");
        s = s.replaceAll("(?i)\\b(4k|uhd|fhd|hd|sd|dub|dublado|leg|legendado|dual|cam|ts)\\b", " ");
        try {
            s = Normalizer.normalize(s, Normalizer.Form.NFD).replaceAll("\\p{InCombiningDiacriticalMarks}+", "");
        } catch (Throwable ignored) {
        }
        s = s.toLowerCase(Locale.US).replaceAll("[^a-z0-9]+", " ").trim();
        return s;
    }

    private static String resolveTmdbLang(Context ctx) {
        try {
            String code = new PreferenceHelper(ctx).getSharedPreferenceLanguageCode();
            if ("en".equalsIgnoreCase(code)) return "en-US";
            if ("es".equalsIgnoreCase(code)) return "es-ES";
            if ("fr".equalsIgnoreCase(code)) return "fr-FR";
        } catch (Throwable ignored) {
        }
        return "pt-BR";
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
