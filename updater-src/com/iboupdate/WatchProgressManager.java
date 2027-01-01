package com.iboupdate;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Intent;
import android.net.Uri;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.media.MediaMetadata;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Build;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.flextv.livestore.helper.PreferenceHelper;
import com.flextv.livestore.helper.RealmChangeItemListener;
import com.flextv.livestore.helper.RealmController;
import com.flextv.livestore.models.CategoryModel;
import com.flextv.livestore.models.MovieModel;
import com.flextv.livestore.models.ResumeModel;
import com.flextv.livestore.models.ResumeSeriesModel;
import com.flextv.livestore.models.SeriesModel;
import com.google.android.exoplayer2.ExoPlayer;
import com.google.android.exoplayer2.Player;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

public class WatchProgressManager {
    private static final String PREF_NAME = "ibo_watch_progress_v1";
    private static final String KEY_MOVIES = "movies_json";
    private static final String KEY_EPISODES = "episodes_json";
    private static final String KEY_SERIES = "series_json";

    private static final long MIN_SAVE_MS = 5000L; // 5 segundos (corrige o antigo limite de 2 min)
    private static final int WATCHED_PERCENT = 92;

    private static final String TAG_BADGE = "ibo_watch_badge";
    private static final String TAG_EP_BADGE = "ibo_ep_badge";
    private static final String TAG_INFO_BADGE = "ibo_info_badge";
    private static final int ID_IMAGE_LOGO = 0x7f0b01dd;

    private static final Object LOCK = new Object();
    private static boolean sLoaded = false;
    private static JSONObject sMovies = new JSONObject();
    private static JSONObject sEpisodes = new JSONObject();
    private static JSONObject sSeries = new JSONObject();

    private static void ensureLoaded(Context ctx) {
        if (sLoaded || ctx == null) {
            return;
        }
        synchronized (LOCK) {
            if (sLoaded) {
                return;
            }
            try {
                SharedPreferences sp = ctx.getApplicationContext()
                        .getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE);
                String m = sp.getString(KEY_MOVIES, "{}");
                String e = sp.getString(KEY_EPISODES, "{}");
                String s = sp.getString(KEY_SERIES, "{}");
                sMovies = (m != null && m.length() > 1) ? new JSONObject(m) : new JSONObject();
                sEpisodes = (e != null && e.length() > 1) ? new JSONObject(e) : new JSONObject();
                sSeries = (s != null && s.length() > 1) ? new JSONObject(s) : new JSONObject();
            } catch (Throwable ignored) {
                sMovies = new JSONObject();
                sEpisodes = new JSONObject();
                sSeries = new JSONObject();
            }
            sLoaded = true;
        }
    }

    private static void persist(Context ctx) {
        if (ctx == null) {
            return;
        }
        try {
            SharedPreferences sp = ctx.getApplicationContext()
                    .getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE);
            sp.edit()
                    .putString(KEY_MOVIES, sMovies.toString())
                    .putString(KEY_EPISODES, sEpisodes.toString())
                    .putString(KEY_SERIES, sSeries.toString())
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    private static String norm(String s) {
        if (s == null) return "";
        return s.trim().toLowerCase();
    }

    private static String epKey(String seriesName, String seasonName, String episodeTitle) {
        return norm(seriesName) + "|" + norm(seasonName) + "|" + norm(episodeTitle);
    }

    private static String epLegacyKey(String seriesName, String seasonName, String episodeTitle) {
        String a = (seriesName == null) ? "" : seriesName;
        String b = (seasonName == null) ? "" : seasonName;
        String c = (episodeTitle == null) ? "" : episodeTitle;
        return norm(a + b + c);
    }

    private static boolean isFinished(long posMs, long durMs, boolean isMovie, boolean forceEnded) {
        if (forceEnded) {
            return true;
        }
        if (durMs <= 0L) {
            return false;
        }
        int pct = (int) ((posMs * 100L) / durMs);
        if (pct >= WATCHED_PERCENT) {
            return true;
        }
        long rem = durMs - posMs;
        if (isMovie && durMs >= 1200000L && rem <= 45000L) {
            return true;
        }
        if (!isMovie && durMs >= 180000L && rem <= 15000L) {
            return true;
        }
        return false;
    }

    // ==================== FORMATAÇÃO E TEXTOS ====================

    public static String formatTime(long ms) {
        if (ms <= 0L) return "00:00";
        long totalSec = ms / 1000L;
        long hours = totalSec / 3600L;
        long mins = (totalSec % 3600L) / 60L;
        long secs = totalSec % 60L;
        if (hours > 0L) {
            return hours + ":" + (mins < 10L ? "0" : "") + mins + ":" + (secs < 10L ? "0" : "") + secs;
        }
        return (mins < 10L ? "0" : "") + mins + ":" + (secs < 10L ? "0" : "") + secs;
    }

    public static String getContinueCategoryTitle(Context ctx) {
        try {
            String lang = new PreferenceHelper(ctx).getSharedPreferenceLanguageCode();
            if ("en".equalsIgnoreCase(lang)) return "Continue Watching";
            if ("es".equalsIgnoreCase(lang)) return "Seguir viendo";
            if ("fr".equalsIgnoreCase(lang)) return "Continuer \u00e0 regarder";
        } catch (Throwable ignored) {
        }
        return "Continuar assistindo";
    }

    public static String getResumeTitle(Context ctx) {
        try {
            String lang = new PreferenceHelper(ctx).getSharedPreferenceLanguageCode();
            if ("en".equalsIgnoreCase(lang)) return "Continue watching";
            if ("es".equalsIgnoreCase(lang)) return "Continuar reproducci\u00f3n";
        } catch (Throwable ignored) {
        }
        return "Continuar reprodu\u00e7\u00e3o";
    }

    public static String getResumeMessage(Context ctx, long posMs) {
        String timeStr = formatTime(posMs);
        try {
            String lang = new PreferenceHelper(ctx).getSharedPreferenceLanguageCode();
            if ("en".equalsIgnoreCase(lang)) return "Resume playback from where you stopped (" + timeStr + ")?";
            if ("es".equalsIgnoreCase(lang)) return "\u00bfContinuar desde donde lo dejaste (" + timeStr + ")?";
        } catch (Throwable ignored) {
        }
        return "Deseja continuar de onde parou (" + timeStr + ")?";
    }

    public static String getResumeYesText(Context ctx) {
        try {
            String lang = new PreferenceHelper(ctx).getSharedPreferenceLanguageCode();
            if ("en".equalsIgnoreCase(lang)) return "Continue";
            if ("es".equalsIgnoreCase(lang)) return "Continuar";
        } catch (Throwable ignored) {
        }
        return "Continuar";
    }

    public static String getResumeNoText(Context ctx) {
        try {
            String lang = new PreferenceHelper(ctx).getSharedPreferenceLanguageCode();
            if ("en".equalsIgnoreCase(lang)) return "Start over";
            if ("es".equalsIgnoreCase(lang)) return "Desde el inicio";
        } catch (Throwable ignored) {
        }
        return "Do in\u00edcio";
    }

    // ==================== CATEGORIA "CONTINUAR ASSISTINDO" ====================

    public static void ensureContinueWatchingCategory(Context ctx, List<CategoryModel> list, boolean isMovie) {
        if (list == null) {
            return;
        }
        try {
            String title = getContinueCategoryTitle(ctx);
            CategoryModel found = null;
            int foundIdx = -1;
            for (int i = 0; i < list.size(); i++) {
                CategoryModel cm = list.get(i);
                if (cm != null && "resume_id".equalsIgnoreCase(cm.getId())) {
                    found = cm;
                    foundIdx = i;
                    break;
                }
            }
            if (found != null) {
                found.setName(title);
                if (foundIdx > 0) {
                    list.remove(foundIdx);
                    list.add(0, found);
                }
            } else {
                list.add(0, new CategoryModel("resume_id", title));
            }
            // Sincroniza itens salvos com o Realm para nunca ficarem vazios após recarga
            syncRealmProgress(ctx, isMovie);
        } catch (Throwable ignored) {
        }
    }

    public static void syncRealmProgress(final Context ctx, boolean isMovie) {
        if (ctx == null) return;
        ensureLoaded(ctx);
        try {
            RealmController rc = RealmController.with();
            if (rc == null) return;
            if (isMovie) {
                synchronized (LOCK) {
                    Iterator<String> it = sMovies.keys();
                    if (it == null) return;
                    while (it.hasNext()) {
                        String k = it.next();
                        JSONObject o = sMovies.optJSONObject(k);
                        if (o == null) continue;
                        String name = o.optString("name", "");
                        if (name.length() == 0) continue;
                        boolean inProg = o.optBoolean("in_progress", false);
                        boolean watched = o.optBoolean("watched", false);
                        long pos = o.optLong("pos", 0L);
                        int pro = o.optInt("pro", 0);
                        String tmdb = o.optString("tmdb", "");
                        MovieModel mm = rc.getMovieByName(name);
                        if (mm != null) {
                            boolean needUpdate = (mm.isIs_recent() != inProg)
                                    || (inProg && mm.getTime() != pos)
                                    || (watched && mm.getPro() != 100)
                                    || (inProg && mm.getPro() != pro);
                            if (needUpdate) {
                                rc.addPositionToMovies(name, tmdb, inProg, inProg ? pos : 0L, watched ? 100 : pro,
                                        new RealmChangeItemListener() {
                                            @Override
                                            public void onItemChanged() {
                                            }
                                        });
                            }
                        }
                    }
                }
            } else {
                synchronized (LOCK) {
                    Iterator<String> it = sSeries.keys();
                    if (it == null) return;
                    while (it.hasNext()) {
                        String k = it.next();
                        JSONObject o = sSeries.optJSONObject(k);
                        if (o == null) continue;
                        String name = o.optString("name", "");
                        if (name.length() == 0) continue;
                        boolean inProg = o.optBoolean("in_progress", false);
                        int sp = o.optInt("season_pos", 0);
                        int ep = o.optInt("episode_pos", 0);
                        SeriesModel sm = rc.getSeriesByName(name);
                        if (sm != null) {
                            if (sm.isIs_recent() != inProg || sm.getSeason_pos() != sp || sm.getEpisode_pos() != ep) {
                                rc.addToRecentSeries(name, inProg, sp, ep, new RealmChangeItemListener() {
                                    @Override
                                    public void onItemChanged() {
                                    }
                                });
                            }
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    // ==================== FILMES: SALVAR E CONSULTAR ====================

    public static void onMoviePlayerRelease(
            final Context ctx,
            ExoPlayer player,
            String movieName,
            String tmdbId,
            boolean forceEnded) {
        if (ctx == null || movieName == null || movieName.trim().length() == 0) {
            return;
        }
        long pos = 0L;
        long dur = 0L;
        if (player != null) {
            try {
                Player p = player;
                pos = p.getCurrentPosition();
                dur = p.getDuration();
                if (!forceEnded && p.getPlaybackState() == 4) { // STATE_ENDED
                    forceEnded = true;
                }
            } catch (Throwable ignored) {
            }
        }
        saveMovieState(ctx, movieName, tmdbId, pos, dur, forceEnded);
        publishMediaSession(ctx, movieName, "IBO Player Pro \u2022 Filme", sLastArtUrl, pos, dur, false,
                movieMediaId("", tmdbId, movieName),
                movieResumeUri(movieName, "", tmdbId, "", pos),
                movieResumeIntent(ctx, movieName, "", tmdbId, "", pos));
    }

    public static void saveMovieState(
            final Context ctx,
            final String movieName,
            String tmdbId,
            long posMs,
            long durMs,
            boolean forceEnded) {
        if (ctx == null || movieName == null || movieName.trim().length() == 0) {
            return;
        }
        ensureLoaded(ctx);
        String key = norm(movieName);
        String safeTmdb = (tmdbId == null) ? "" : tmdbId;
        boolean finished = isFinished(posMs, durMs, true, forceEnded);

        if (!finished && posMs < MIN_SAVE_MS) {
            // Não apaga progresso anterior se o usuário abriu e saiu em < 5s
            return;
        }

        final boolean isRecent;
        final long savePos;
        final int savePro;
        final boolean watched;

        if (finished) {
            isRecent = false;
            savePos = 0L;
            savePro = 100;
            watched = true;
        } else {
            int pct = (durMs > 0L) ? (int) ((posMs * 100L) / durMs) : 5;
            if (pct < 1) pct = 1;
            if (pct > 99) pct = 99;
            isRecent = true;
            savePos = posMs;
            savePro = pct;
            watched = false;
        }

        synchronized (LOCK) {
            try {
                JSONObject o = new JSONObject();
                o.put("name", movieName);
                o.put("tmdb", safeTmdb);
                o.put("pos", savePos);
                o.put("dur", durMs > 0L ? durMs : 0L);
                o.put("pro", savePro);
                o.put("watched", watched);
                o.put("in_progress", isRecent);
                o.put("ts", System.currentTimeMillis());
                sMovies.put(key, o);
                persist(ctx);
            } catch (Throwable ignored) {
            }
        }

        try {
            RealmController rc = RealmController.with();
            if (rc != null) {
                rc.addPositionToMovies(movieName, safeTmdb, isRecent, savePos, savePro,
                        new RealmChangeItemListener() {
                            @Override
                            public void onItemChanged() {
                                try {
                                    PreferenceHelper ph = new PreferenceHelper(ctx);
                                    List<ResumeModel> list = RealmController.with().getResumeMovies();
                                    if (list != null) {
                                        ph.setSharedPreferenceResumeModel(list);
                                    }
                                } catch (Throwable ignored) {
                                }
                            }
                        });
            }
        } catch (Throwable ignored) {
        }

        if (finished && forceEnded) {
            try {
                Toast.makeText(ctx, "Filme marcado como assistido \u2713", Toast.LENGTH_SHORT).show();
            } catch (Throwable ignored) {
            }
        }
    }

    public static long getMovieResumePosition(Context ctx, MovieModel movie) {
        if (ctx == null || movie == null) return 0L;
        ensureLoaded(ctx);
        long resumePos = 0L;
        String key = norm(movie.getName());
        synchronized (LOCK) {
            JSONObject o = sMovies.optJSONObject(key);
            if (o != null) {
                if (!o.optBoolean("watched", false)) {
                    long pos = o.optLong("pos", 0L);
                    if (pos >= MIN_SAVE_MS) resumePos = pos;
                }
                publishMediaSession(ctx, movie.getName(), "IBO Player Pro \u2022 Filme",
                        movie.getStream_icon(), resumePos, 0L, true,
                        movieMediaId(movie.getStream_id(), movie.getTmdb_id(), movie.getName()),
                        movieResumeUri(movie.getName(), movie.getStream_id(),
                                movie.getTmdb_id(), movie.getCategory_name(), resumePos),
                        movieResumeIntent(ctx, movie.getName(), movie.getStream_id(),
                                movie.getTmdb_id(), movie.getCategory_name(), resumePos));
                return resumePos;
            }
        }
        long realmTime = movie.getTime();
        int realmPro = movie.getPro();
        if (realmTime >= MIN_SAVE_MS && realmPro < WATCHED_PERCENT) {
            resumePos = realmTime;
        }
        publishMediaSession(ctx, movie.getName(), "IBO Player Pro \u2022 Filme",
                movie.getStream_icon(), resumePos, 0L, true,
                movieMediaId(movie.getStream_id(), movie.getTmdb_id(), movie.getName()),
                movieResumeUri(movie.getName(), movie.getStream_id(),
                        movie.getTmdb_id(), movie.getCategory_name(), resumePos),
                movieResumeIntent(ctx, movie.getName(), movie.getStream_id(),
                        movie.getTmdb_id(), movie.getCategory_name(), resumePos));
        return resumePos;
    }

    public static boolean isMovieWatched(Context ctx, MovieModel movie) {
        if (ctx == null || movie == null) return false;
        ensureLoaded(ctx);
        String key = norm(movie.getName());
        synchronized (LOCK) {
            JSONObject o = sMovies.optJSONObject(key);
            if (o != null) {
                return o.optBoolean("watched", false);
            }
        }
        return movie.getPro() >= 100;
    }

    public static int getMovieProgress(Context ctx, MovieModel movie) {
        if (ctx == null || movie == null) return 0;
        ensureLoaded(ctx);
        String key = norm(movie.getName());
        synchronized (LOCK) {
            JSONObject o = sMovies.optJSONObject(key);
            if (o != null) {
                if (o.optBoolean("watched", false)) return 100;
                return o.optInt("pro", 0);
            }
        }
        return movie.getPro();
    }

    // ==================== SÉRIES & EPISÓDIOS: SALVAR E CONSULTAR ====================

    public static void onEpisodeStarted(
            final Context ctx,
            String seriesName,
            String seasonName,
            String episodeTitle,
            int seasonPos,
            int episodePos) {
        if (ctx == null || seriesName == null || seriesName.trim().length() == 0) {
            return;
        }
        ensureLoaded(ctx);
        String sKey = norm(seriesName);
        synchronized (LOCK) {
            try {
                JSONObject o = sSeries.optJSONObject(sKey);
                if (o == null) o = new JSONObject();
                o.put("name", seriesName);
                o.put("season_pos", Math.max(0, seasonPos));
                o.put("episode_pos", Math.max(0, episodePos));
                o.put("season_name", seasonName != null ? seasonName : "");
                o.put("episode_title", episodeTitle != null ? episodeTitle : "");
                o.put("in_progress", true);
                o.put("ts", System.currentTimeMillis());
                sSeries.put(sKey, o);
                persist(ctx);
            } catch (Throwable ignored) {
            }
        }
        updateSeriesInRealm(ctx, seriesName, true, Math.max(0, seasonPos), Math.max(0, episodePos));
        publishMediaSession(ctx, seriesName, buildEpSubtitle(seasonName, episodeTitle),
                null, 0L, 0L, true,
                seriesMediaId(seriesName, seasonPos, episodePos),
                seriesResumeUri(seriesName, seasonName, episodeTitle, seasonPos, episodePos, 0L),
                seriesResumeIntent(ctx, seriesName, seasonName, episodeTitle,
                        seasonPos, episodePos, 0L));
    }

    public static void onSeriesPlayerRelease(
            final Context ctx,
            ExoPlayer player,
            String seriesName,
            String seasonName,
            String episodeTitle,
            String resumeKey,
            int seasonPos,
            int episodePos,
            int totalEpisodesInSeason,
            boolean forceEnded) {
        if (ctx == null || seriesName == null || seriesName.trim().length() == 0) {
            return;
        }
        long pos = 0L;
        long dur = 0L;
        if (player != null) {
            try {
                Player p = player;
                pos = p.getCurrentPosition();
                dur = p.getDuration();
                if (!forceEnded && p.getPlaybackState() == 4) { // STATE_ENDED
                    forceEnded = true;
                }
            } catch (Throwable ignored) {
            }
        }
        saveEpisodeState(ctx, seriesName, seasonName, episodeTitle, resumeKey,
                seasonPos, episodePos, totalEpisodesInSeason, pos, dur, forceEnded);
        publishMediaSession(ctx, seriesName, buildEpSubtitle(seasonName, episodeTitle),
                null, pos, dur, false,
                seriesMediaId(seriesName, seasonPos, episodePos),
                seriesResumeUri(seriesName, seasonName, episodeTitle, seasonPos, episodePos, pos),
                seriesResumeIntent(ctx, seriesName, seasonName, episodeTitle,
                        seasonPos, episodePos, pos));
    }

    public static void saveEpisodeState(
            final Context ctx,
            String seriesName,
            String seasonName,
            String episodeTitle,
            String resumeKey,
            int seasonPos,
            int episodePos,
            int totalEpisodesInSeason,
            long posMs,
            long durMs,
            boolean forceEnded) {
        if (ctx == null || seriesName == null || seriesName.trim().length() == 0) {
            return;
        }
        ensureLoaded(ctx);
        boolean finished = isFinished(posMs, durMs, false, forceEnded);

        if (!finished && posMs < MIN_SAVE_MS) {
            // Ainda garante que a série apareça em Continuar assistindo no episódio atual
            onEpisodeStarted(ctx, seriesName, seasonName, episodeTitle, seasonPos, episodePos);
            return;
        }

        String eKey = epKey(seriesName, seasonName, episodeTitle);
        String legKey = (resumeKey != null && resumeKey.length() > 0)
                ? norm(resumeKey)
                : epLegacyKey(seriesName, seasonName, episodeTitle);
        String rawResumeKey = (resumeKey != null && resumeKey.length() > 0)
                ? resumeKey
                : ((seriesName != null ? seriesName : "")
                    + (seasonName != null ? seasonName : "")
                    + (episodeTitle != null ? episodeTitle : ""));

        long savePos;
        int savePro;
        boolean watched;
        if (finished) {
            savePos = 0L;
            savePro = 100;
            watched = true;
        } else {
            int pct = (durMs > 0L) ? (int) ((posMs * 100L) / durMs) : 5;
            if (pct < 1) pct = 1;
            if (pct > 99) pct = 99;
            savePos = posMs;
            savePro = pct;
            watched = false;
        }

        int targetSeason = Math.max(0, seasonPos);
        int targetEp = Math.max(0, episodePos);
        long seriesPos = savePos;
        int seriesPro = savePro;
        boolean seriesEpFinished = finished;

        if (finished && totalEpisodesInSeason > 0 && (episodePos + 1) < totalEpisodesInSeason) {
            targetEp = episodePos + 1;
            seriesPos = 0L;
            seriesPro = 0;
            seriesEpFinished = false;
        }

        synchronized (LOCK) {
            try {
                JSONObject eo = new JSONObject();
                eo.put("key", rawResumeKey);
                eo.put("series", seriesName);
                eo.put("season", seasonName != null ? seasonName : "");
                eo.put("title", episodeTitle != null ? episodeTitle : "");
                eo.put("pos", savePos);
                eo.put("dur", durMs > 0L ? durMs : 0L);
                eo.put("pro", savePro);
                eo.put("watched", watched);
                eo.put("ts", System.currentTimeMillis());
                sEpisodes.put(eKey, eo);
                if (!legKey.equals(eKey)) {
                    sEpisodes.put(legKey, eo);
                }

                JSONObject so = new JSONObject();
                so.put("name", seriesName);
                so.put("season_pos", targetSeason);
                so.put("episode_pos", targetEp);
                so.put("season_name", seasonName != null ? seasonName : "");
                so.put("episode_title", episodeTitle != null ? episodeTitle : "");
                so.put("pos", seriesPos);
                so.put("pro", seriesPro);
                so.put("in_progress", true);
                so.put("watched", seriesEpFinished);
                so.put("ts", System.currentTimeMillis());
                sSeries.put(norm(seriesName), so);
                persist(ctx);
            } catch (Throwable ignored) {
            }
        }

        // Atualiza lista legada de episódios no PreferenceHelper (sem duplicatas!)
        try {
            PreferenceHelper ph = new PreferenceHelper(ctx);
            List<ResumeModel> list = ph.getSharedPreferenceSeriesResumeModel();
            if (list == null) {
                list = new ArrayList<ResumeModel>();
            }
            Iterator<ResumeModel> it = list.iterator();
            while (it.hasNext()) {
                ResumeModel rm = it.next();
                if (rm != null && rm.getName() != null && rm.getName().equalsIgnoreCase(rawResumeKey)) {
                    it.remove();
                }
            }
            ResumeModel rm = new ResumeModel();
            rm.setName(rawResumeKey);
            rm.setLast_position(savePos);
            rm.setPro(savePro);
            list.add(0, rm);
            ph.setSharedPreferenceSeriesResumeModel(list);
        } catch (Throwable ignored) {
        }

        updateSeriesInRealm(ctx, seriesName, true, targetSeason, targetEp);
    }

    private static void updateSeriesInRealm(
            final Context ctx, String seriesName, boolean isRecent, int seasonPos, int episodePos) {
        try {
            RealmController rc = RealmController.with();
            if (rc != null) {
                rc.addToRecentSeries(seriesName, isRecent, seasonPos, episodePos,
                        new RealmChangeItemListener() {
                            @Override
                            public void onItemChanged() {
                                try {
                                    PreferenceHelper ph = new PreferenceHelper(ctx);
                                    List<ResumeSeriesModel> rec = RealmController.with().getResentSeriesNames();
                                    if (rec != null) {
                                        ph.setSharedPreferenceRecentSeriesNames(rec);
                                    }
                                } catch (Throwable ignored) {
                                }
                            }
                        });
            }
        } catch (Throwable ignored) {
        }
    }

    private static JSONObject findEpisodeObj(Context ctx, String seriesName, String seasonName, String epTitle, String resumeKey) {
        ensureLoaded(ctx);
        synchronized (LOCK) {
            String k1 = epKey(seriesName, seasonName, epTitle);
            JSONObject o = sEpisodes.optJSONObject(k1);
            if (o != null) return o;
            if (resumeKey != null && resumeKey.length() > 0) {
                o = sEpisodes.optJSONObject(norm(resumeKey));
                if (o != null) return o;
            }
            String k2 = epLegacyKey(seriesName, seasonName, epTitle);
            return sEpisodes.optJSONObject(k2);
        }
    }

    public static long getEpisodeResumePosition(
            Context ctx, String seriesName, String seasonName, String epTitle, String resumeKey) {
        if (ctx == null) return 0L;
        JSONObject o = findEpisodeObj(ctx, seriesName, seasonName, epTitle, resumeKey);
        if (o != null) {
            if (o.optBoolean("watched", false)) return 0L;
            long pos = o.optLong("pos", 0L);
            return (pos >= MIN_SAVE_MS) ? pos : 0L;
        }
        try {
            PreferenceHelper ph = new PreferenceHelper(ctx);
            List<ResumeModel> list = ph.getSharedPreferenceSeriesResumeModel();
            if (list != null && resumeKey != null) {
                for (int i = 0; i < list.size(); i++) {
                    ResumeModel rm = list.get(i);
                    if (rm != null && resumeKey.equalsIgnoreCase(rm.getName())) {
                        if (rm.getPro() >= WATCHED_PERCENT) return 0L;
                        return (rm.getLast_position() >= MIN_SAVE_MS) ? rm.getLast_position() : 0L;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return 0L;
    }

    public static int getEpisodeProgress(Context ctx, String seriesName, String seasonName, String epTitle) {
        if (ctx == null) return 0;
        JSONObject o = findEpisodeObj(ctx, seriesName, seasonName, epTitle, null);
        if (o != null) {
            if (o.optBoolean("watched", false)) return 100;
            return o.optInt("pro", 0);
        }
        return 0;
    }

    public static boolean isEpisodeWatched(Context ctx, String seriesName, String seasonName, String epTitle) {
        if (ctx == null) return false;
        JSONObject o = findEpisodeObj(ctx, seriesName, seasonName, epTitle, null);
        return o != null && o.optBoolean("watched", false);
    }

    // ==================== DECORADORES VISUAIS (BADGES & BARRAS) ====================

    private static float density(Context ctx) {
        try {
            DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
            if (dm != null && dm.density > 0f) return dm.density;
        } catch (Throwable ignored) {
        }
        return 2.0f;
    }

    private static TextView getOrCreateBadge(View root, String tag, int anchorId, boolean topEnd) {
        if (!(root instanceof ViewGroup)) return null;
        View existing = root.findViewWithTag(tag);
        if (existing instanceof TextView) {
            return (TextView) existing;
        }
        Context ctx = root.getContext();
        if (ctx == null) return null;
        float d = density(ctx);

        TextView tv = new TextView(ctx);
        tv.setTag(tag);
        tv.setTextColor(Color.WHITE);
        tv.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
        tv.setSingleLine(true);
        tv.setGravity(Gravity.CENTER);
        tv.setFocusable(false);
        tv.setClickable(false);
        int ph = Math.round(5f * d);
        int pv = Math.round(2f * d);
        tv.setPadding(ph, pv, ph, pv);
        if (Build.VERSION.SDK_INT >= 21) {
            tv.setElevation(8f * d);
        }

        ViewGroup vg = (ViewGroup) root;
        if (vg instanceof ConstraintLayout) {
            ConstraintLayout.LayoutParams lp = new ConstraintLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            int target = (anchorId > 0) ? anchorId : ConstraintLayout.LayoutParams.PARENT_ID;
            if (topEnd) {
                lp.topToTop = target;
                lp.endToEnd = target;
            } else {
                lp.bottomToBottom = target;
                lp.endToEnd = target;
            }
            int m = Math.round(4f * d);
            ViewGroup.MarginLayoutParams mlp = lp;
            mlp.topMargin = m;
            mlp.bottomMargin = m;
            mlp.rightMargin = m;
            if (Build.VERSION.SDK_INT >= 17) {
                mlp.setMarginEnd(m);
            }
            vg.addView(tv, lp);
        } else {
            vg.addView(tv);
        }
        return tv;
    }

    private static void stylePill(TextView tv, int bgColor, String text) {
        if (tv == null) return;
        float d = density(tv.getContext());
        GradientDrawable bg = new GradientDrawable();
        bg.setShape(GradientDrawable.RECTANGLE);
        bg.setColor(bgColor);
        bg.setCornerRadius(6f * d);
        bg.setStroke(Math.max(1, Math.round(1f * d)), 0x55FFFFFF);
        tv.setBackground(bg);
        tv.setText(text);
        tv.setVisibility(View.VISIBLE);
        tv.bringToFront();
    }

    public static void decorateMovieCard(View itemView, MovieModel movie, ProgressBar seekBar, TextView txtName) {
        if (itemView == null || movie == null) return;
        try {
            Context ctx = itemView.getContext();
            boolean watched = isMovieWatched(ctx, movie);
            int pro = getMovieProgress(ctx, movie);

            TextView badge = getOrCreateBadge(itemView, TAG_BADGE, 0, true);
            if (watched) {
                stylePill(badge, 0xE610B981, "\u2713 Assistido");
                if (seekBar != null) {
                    seekBar.setProgress(100);
                    seekBar.setVisibility(View.VISIBLE);
                    if (Build.VERSION.SDK_INT >= 21) {
                        seekBar.setProgressTintList(ColorStateList.valueOf(0xFF10B981));
                    }
                }
            } else if (pro > 0) {
                stylePill(badge, 0xE6DC1424, "\u25B6 " + pro + "%");
                if (seekBar != null) {
                    seekBar.setProgress(pro);
                    seekBar.setVisibility(View.VISIBLE);
                    if (Build.VERSION.SDK_INT >= 21) {
                        seekBar.setProgressTintList(ColorStateList.valueOf(0xFFDC1424));
                    }
                }
            } else {
                if (badge != null) badge.setVisibility(View.GONE);
                if (seekBar != null) seekBar.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    public static void decorateSeriesCard(View itemView, SeriesModel series, TextView txtName) {
        if (itemView == null || series == null) return;
        try {
            Context ctx = itemView.getContext();
            ensureLoaded(ctx);
            JSONObject so = null;
            synchronized (LOCK) {
                so = sSeries.optJSONObject(norm(series.getName()));
            }
            TextView badge = getOrCreateBadge(itemView, TAG_BADGE, 0, true);
            if (so != null && so.optBoolean("in_progress", false)) {
                int sp = so.optInt("season_pos", 0) + 1;
                int ep = so.optInt("episode_pos", 0) + 1;
                boolean epWatched = so.optBoolean("watched", false);
                if (epWatched) {
                    stylePill(badge, 0xE610B981, "\u2713 T" + sp + "\u00B7E" + ep);
                } else {
                    stylePill(badge, 0xE60EA5E9, "\u25B6 T" + sp + "\u00B7E" + ep);
                }
            } else if (series.isIs_recent()) {
                int sp = series.getSeason_pos() + 1;
                int ep = series.getEpisode_pos() + 1;
                stylePill(badge, 0xE60EA5E9, "\u25B6 T" + sp + "\u00B7E" + ep);
            } else {
                if (badge != null) badge.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    public static void decorateEpisodeRow(
            View itemView,
            String seriesName,
            String seasonName,
            String epTitle,
            ProgressBar seekbar,
            TextView txtName) {
        if (itemView == null) return;
        try {
            Context ctx = itemView.getContext();
            JSONObject eo = findEpisodeObj(ctx, seriesName, seasonName, epTitle, null);
            boolean watched = eo != null && eo.optBoolean("watched", false);
            int pro = (eo != null) ? (watched ? 100 : eo.optInt("pro", 0)) : 0;
            long pos = (eo != null) ? eo.optLong("pos", 0L) : 0L;

            TextView badge = getOrCreateBadge(itemView, TAG_EP_BADGE, ID_IMAGE_LOGO, true);
            if (watched) {
                stylePill(badge, 0xE610B981, "\u2713 Assistido");
                if (seekbar != null) {
                    seekbar.setProgress(100);
                    seekbar.setVisibility(View.VISIBLE);
                    if (Build.VERSION.SDK_INT >= 21) {
                        seekbar.setProgressTintList(ColorStateList.valueOf(0xFF10B981));
                    }
                }
            } else if (pro > 0) {
                String lbl = (pos >= MIN_SAVE_MS) ? ("\u25B6 " + formatTime(pos)) : ("\u25B6 " + pro + "%");
                stylePill(badge, 0xE6DC1424, lbl);
                if (seekbar != null) {
                    seekbar.setProgress(pro);
                    seekbar.setVisibility(View.VISIBLE);
                    if (Build.VERSION.SDK_INT >= 21) {
                        seekbar.setProgressTintList(ColorStateList.valueOf(0xFFDC1424));
                    }
                }
            } else {
                if (badge != null) badge.setVisibility(View.GONE);
                if (seekbar != null) seekbar.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    public static void decorateMovieInfo(Activity activity, MovieModel movie, TextView txtPlay) {
        if (activity == null || movie == null) return;
        try {
            View content = activity.findViewById(0x01020002);
            View root = (content instanceof ViewGroup && ((ViewGroup) content).getChildCount() > 0)
                    ? ((ViewGroup) content).getChildAt(0) : null;
            boolean watched = isMovieWatched(activity, movie);
            long pos = getMovieResumePosition(activity, movie);
            int pro = getMovieProgress(activity, movie);

            TextView badge = (root != null) ? getOrCreateBadge(root, TAG_INFO_BADGE, ID_IMAGE_LOGO, true) : null;
            if (watched) {
                if (txtPlay != null) txtPlay.setText("Assistir novamente");
                stylePill(badge, 0xE610B981, "\u2713 Assistido");
            } else if (pos >= MIN_SAVE_MS) {
                if (txtPlay != null) txtPlay.setText("Continuar (" + formatTime(pos) + ")");
                stylePill(badge, 0xE6DC1424, "\u25B6 " + pro + "%");
            } else {
                if (badge != null) badge.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    public static void decorateSeriesInfo(Activity activity, SeriesModel series, TextView txtPlay) {
        if (activity == null || series == null) return;
        try {
            ensureLoaded(activity);
            View content = activity.findViewById(0x01020002);
            View root = (content instanceof ViewGroup && ((ViewGroup) content).getChildCount() > 0)
                    ? ((ViewGroup) content).getChildAt(0) : null;
            JSONObject so = null;
            synchronized (LOCK) {
                so = sSeries.optJSONObject(norm(series.getName()));
            }
            TextView badge = (root != null) ? getOrCreateBadge(root, TAG_INFO_BADGE, ID_IMAGE_LOGO, true) : null;
            if (so != null && so.optBoolean("in_progress", false)) {
                int sp = so.optInt("season_pos", 0) + 1;
                int ep = so.optInt("episode_pos", 0) + 1;
                long pos = so.optLong("pos", 0L);
                boolean epWatched = so.optBoolean("watched", false);
                if (epWatched) {
                    if (txtPlay != null) txtPlay.setText("Continuar (T" + sp + " \u00B7 E" + ep + " \u2713)");
                    stylePill(badge, 0xE610B981, "\u2713 T" + sp + "\u00B7E" + ep);
                } else {
                    String extra = (pos >= MIN_SAVE_MS) ? (" \u2022 " + formatTime(pos)) : "";
                    if (txtPlay != null) txtPlay.setText("Continuar (T" + sp + " \u00B7 E" + ep + extra + ")");
                    stylePill(badge, 0xE60EA5E9, "\u25B6 T" + sp + "\u00B7E" + ep);
                }
            } else if (series.isIs_recent()) {
                int sp = series.getSeason_pos() + 1;
                int ep = series.getEpisode_pos() + 1;
                if (txtPlay != null) txtPlay.setText("Continuar (T" + sp + " \u00B7 E" + ep + ")");
                stylePill(badge, 0xE60EA5E9, "\u25B6 T" + sp + "\u00B7E" + ep);
            } else {
                if (badge != null) badge.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    // ==================== MEDIASESSION (ANDROID TV) ====================

    private static MediaSession sMediaSession;
    private static String sLastArtUrl = null;
    private static Bitmap sLastArtBmp = null;
    private static int sArtGen = 0;

    private static String buildEpSubtitle(String seasonName, String episodeTitle) {
        StringBuilder sb = new StringBuilder("IBO Player Pro");
        if (seasonName != null && seasonName.trim().length() > 0) {
            sb.append(" \u2022 ").append(seasonName.trim());
        }
        if (episodeTitle != null && episodeTitle.trim().length() > 0) {
            sb.append(" \u2022 ").append(episodeTitle.trim());
        }
        return sb.toString();
    }

    private static synchronized void publishMediaSession(
            final Context ctx,
            final String title,
            final String subtitle,
            final String artUrl,
            final long posMs,
            final long durMs,
            final boolean playing,
            final String mediaId,
            final String mediaUri,
            final Intent resumeIntent) {
        if (ctx == null || title == null || title.trim().length() == 0) return;
        if (Build.VERSION.SDK_INT < 21) return;
        try {
            if (sMediaSession == null) {
                sMediaSession = new MediaSession(ctx.getApplicationContext(), "IboPlayerProSession");
                sMediaSession.setFlags(MediaSession.FLAG_HANDLES_MEDIA_BUTTONS
                        | MediaSession.FLAG_HANDLES_TRANSPORT_CONTROLS);
            }
            sMediaSession.setActive(true);
            if (resumeIntent != null) {
                // Deep link: tocar no card/Now Playing retoma o conteudo exato.
                // O data URI faz parte da identidade do PendingIntent, por isso
                // conteudos diferentes nao colidem com o mesmo requestCode.
                resumeIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                        | Intent.FLAG_ACTIVITY_CLEAR_TOP
                        | Intent.FLAG_ACTIVITY_SINGLE_TOP);
                int piFlags = PendingIntent.FLAG_UPDATE_CURRENT
                        | (Build.VERSION.SDK_INT >= 23 ? PendingIntent.FLAG_IMMUTABLE : 0);
                PendingIntent pi = PendingIntent.getActivity(
                        ctx.getApplicationContext(), 0, resumeIntent, piFlags);
                sMediaSession.setSessionActivity(pi);
            }

            final String cleanTitle = title.trim();
            final String cleanSub = (subtitle != null && subtitle.trim().length() > 0)
                    ? subtitle.trim() : "IBO Player Pro";

            PlaybackState.Builder ps = new PlaybackState.Builder()
                    .setActions(PlaybackState.ACTION_PLAY
                            | PlaybackState.ACTION_PAUSE
                            | PlaybackState.ACTION_PLAY_PAUSE
                            | PlaybackState.ACTION_STOP)
                    .setState(playing ? PlaybackState.STATE_PLAYING : PlaybackState.STATE_PAUSED,
                            Math.max(0L, posMs), playing ? 1.0f : 0.0f);
            sMediaSession.setPlaybackState(ps.build());

            Bitmap cachedBmp = (artUrl != null && artUrl.equals(sLastArtUrl)) ? sLastArtBmp : null;
            updateSessionMetadata(cleanTitle, cleanSub, durMs, artUrl, cachedBmp, mediaId, mediaUri);

            if (artUrl != null && (artUrl.startsWith("http://") || artUrl.startsWith("https://"))
                    && !artUrl.equals(sLastArtUrl)) {
                sLastArtUrl = artUrl;
                sLastArtBmp = null;
                final int gen = ++sArtGen;
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        Bitmap bmp = fetchArtBitmap(artUrl);
                        if (bmp != null && gen == sArtGen) {
                            synchronized (WatchProgressManager.class) {
                                sLastArtBmp = bmp;
                                updateSessionMetadata(cleanTitle, cleanSub, durMs, artUrl, bmp, mediaId, mediaUri);
                            }
                        }
                    }
                }, "ibo-media-art").start();
            }
        } catch (Throwable ignored) {
        }
    }

    private static void updateSessionMetadata(
            String title, String subtitle, long durMs, String artUrl, Bitmap bmp,
            String mediaId, String mediaUri) {
        if (sMediaSession == null) return;
        try {
            MediaMetadata.Builder mb = new MediaMetadata.Builder()
                    .putString(MediaMetadata.METADATA_KEY_TITLE, title)
                    .putString(MediaMetadata.METADATA_KEY_DISPLAY_TITLE, title)
                    .putString(MediaMetadata.METADATA_KEY_ARTIST, subtitle)
                    .putString(MediaMetadata.METADATA_KEY_DISPLAY_SUBTITLE, subtitle);
            if (durMs > 0L) {
                mb.putLong(MediaMetadata.METADATA_KEY_DURATION, durMs);
            }
            if (mediaId != null && mediaId.length() > 0) {
                mb.putString(MediaMetadata.METADATA_KEY_MEDIA_ID, mediaId);
            }
            if (mediaUri != null && mediaUri.length() > 0) {
                mb.putString(MediaMetadata.METADATA_KEY_MEDIA_URI, mediaUri);
            }
            if (artUrl != null && artUrl.length() > 0) {
                mb.putString(MediaMetadata.METADATA_KEY_ART_URI, artUrl);
                mb.putString(MediaMetadata.METADATA_KEY_ALBUM_ART_URI, artUrl);
            }
            if (bmp != null) {
                mb.putBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART, bmp);
                mb.putBitmap(MediaMetadata.METADATA_KEY_ART, bmp);
            }
            sMediaSession.setMetadata(mb.build());
        } catch (Throwable ignored) {
        }
    }


    // ==================== DEEP LINK "CONTINUE A VER" ====================
    // Identidade sem credenciais: nunca URL de stream/host/user/pass.
    // O launcher guarda MEDIA_ID/MEDIA_URI e dispara o sessionActivity
    // (ou VIEW do MEDIA_URI) -> ResumeDeepLinkActivity -> player exato.

    private static String safe(String v) {
        return v != null ? v : "";
    }

    private static String movieMediaId(String streamId, String tmdbId, String name) {
        if (streamId != null && streamId.trim().length() > 0) {
            return "movie:" + streamId.trim();
        }
        if (tmdbId != null && tmdbId.trim().length() > 0) {
            return "movie:tmdb:" + tmdbId.trim();
        }
        return "movie:" + norm(name);
    }

    private static String seriesMediaId(String seriesName, int seasonPos, int episodePos) {
        return "series:" + norm(seriesName)
                + "|s" + Math.max(0, seasonPos) + "|e" + Math.max(0, episodePos);
    }

    private static String movieResumeUri(String name, String streamId, String tmdbId,
                                         String category, long posMs) {
        return new Uri.Builder().scheme("iboplayer").authority("resume")
                .appendPath("movie")
                .appendQueryParameter("name", safe(name))
                .appendQueryParameter("stream_id", safe(streamId))
                .appendQueryParameter("tmdb_id", safe(tmdbId))
                .appendQueryParameter("category_name", safe(category))
                .appendQueryParameter("pos", String.valueOf(Math.max(0L, posMs)))
                .build().toString();
    }

    private static String seriesResumeUri(String seriesName, String seasonName,
                                          String episodeTitle, int seasonPos,
                                          int episodePos, long posMs) {
        return new Uri.Builder().scheme("iboplayer").authority("resume")
                .appendPath("series")
                .appendQueryParameter("series_name", safe(seriesName))
                .appendQueryParameter("season_name", safe(seasonName))
                .appendQueryParameter("episode_title", safe(episodeTitle))
                .appendQueryParameter("season_pos", String.valueOf(Math.max(0, seasonPos)))
                .appendQueryParameter("episode_pos", String.valueOf(Math.max(0, episodePos)))
                .appendQueryParameter("pos", String.valueOf(Math.max(0L, posMs)))
                .build().toString();
    }

    private static Intent movieResumeIntent(Context ctx, String name, String streamId,
                                            String tmdbId, String category, long posMs) {
        Intent i = new Intent(ctx, ResumeDeepLinkActivity.class);
        i.setData(Uri.parse(movieResumeUri(name, streamId, tmdbId, category, posMs)));
        i.putExtra("kind", "movie");
        i.putExtra("name", safe(name));
        i.putExtra("stream_id", safe(streamId));
        i.putExtra("tmdb_id", safe(tmdbId));
        i.putExtra("category_name", safe(category));
        i.putExtra("ibo_deep_link", true);
        i.putExtra("resume_position_ms", Math.max(0L, posMs));
        return i;
    }

    private static Intent seriesResumeIntent(Context ctx, String seriesName,
                                             String seasonName, String episodeTitle,
                                             int seasonPos, int episodePos, long posMs) {
        Intent i = new Intent(ctx, ResumeDeepLinkActivity.class);
        i.setData(Uri.parse(seriesResumeUri(seriesName, seasonName, episodeTitle,
                seasonPos, episodePos, posMs)));
        i.putExtra("kind", "series");
        i.putExtra("series_name", safe(seriesName));
        i.putExtra("season_name", safe(seasonName));
        i.putExtra("episode_title", safe(episodeTitle));
        i.putExtra("season_pos", Math.max(0, seasonPos));
        i.putExtra("position", Math.max(0, episodePos));
        i.putExtra("ibo_deep_link", true);
        i.putExtra("resume_position_ms", Math.max(0L, posMs));
        return i;
    }

    private static Bitmap fetchArtBitmap(String urlStr) {
        try {
            HttpURLConnection c = (HttpURLConnection) new URL(urlStr).openConnection();
            c.setConnectTimeout(4000);
            c.setReadTimeout(6000);
            c.setInstanceFollowRedirects(true);
            InputStream in = c.getInputStream();
            if (in == null) return null;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = 2;
            Bitmap b = BitmapFactory.decodeStream(in, null, opts);
            in.close();
            return b;
        } catch (Throwable ignored) {
            return null;
        }
    }
}
