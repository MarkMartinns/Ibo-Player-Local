package com.iboupdate;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import com.flextv.livestore.helper.GetSharedInfo;
import com.flextv.livestore.helper.PreferenceHelper;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Roteadora do deep link "Continue a ver" (iboplayer://resume/...).
 * Recebe o PendingIntent da MediaSession ou o VIEW do MEDIA_URI vindo do
 * launcher, valida os parametros e abre o player exato (filme ou episodio)
 * com os mesmos extras que as telas internas montam. Nunca aceita URL de
 * stream: a URL continua derivada pelo player a partir do Realm/servidor.
 */
public class ResumeDeepLinkActivity extends Activity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        handle(getIntent());
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handle(intent);
    }

    private void handle(Intent intent) {
        try {
            if (intent == null) {
                openHome();
                return;
            }
            String kind = extra(intent, "kind");
            Uri data = intent.getData();
            if ((kind == null || kind.length() == 0) && data != null) {
                List<String> seg = data.getPathSegments();
                if (seg != null && seg.size() > 0) kind = seg.get(0);
            }
            if ("movie".equals(kind)) {
                openMovie(intent, data);
            } else if ("series".equals(kind)) {
                openSeries(intent, data);
            } else {
                openHome();
            }
        } catch (Throwable ignored) {
            openHome();
        } finally {
            finish();
        }
    }

    private void openMovie(Intent src, Uri data) {
        String name = first(extra(src, "name"), query(data, "name"));
        if (name == null || name.trim().length() == 0) {
            openHome();
            return;
        }
        String streamId = first(extra(src, "stream_id"), query(data, "stream_id"));
        String tmdbId = first(extra(src, "tmdb_id"), query(data, "tmdb_id"));
        String category = first(extra(src, "category_name"), query(data, "category_name"));
        long pos = src.getLongExtra("resume_position_ms", parseLong(query(data, "pos"), 0L));

        boolean tv = GetSharedInfo.isTVDevice(this);
        Intent i = new Intent();
        i.setClassName(getPackageName(), tv
                ? "com.flextv.livestore.activities.MoviePlayerActivity"
                : "com.flextv.livestore.activities.mobile.MovieMobilePlayer");
        // stream_id vazio (nunca null) faz o player resolver pelo nome no Realm.
        i.putExtra("name", name);
        i.putExtra("stream_id", streamId != null ? streamId : "");
        i.putExtra("tmdb_id", tmdbId != null ? tmdbId : "");
        i.putExtra("description", "");
        i.putExtra("category_name", category != null ? category : "");
        i.putExtra("ibo_deep_link", true);
        i.putExtra("resume_position_ms", pos);
        i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
        startActivity(i);
    }

    private void openSeries(Intent src, Uri data) {
        String seriesName = first(extra(src, "series_name"), query(data, "series_name"));
        if (seriesName == null || seriesName.trim().length() == 0) {
            openHome();
            return;
        }
        String seasonName = first(extra(src, "season_name"), query(data, "season_name"));
        String episodeTitle = first(extra(src, "episode_title"), query(data, "episode_title"));
        int seasonPos = src.getIntExtra("season_pos",
                (int) parseLong(query(data, "season_pos"), 0L));
        int episodePos = src.getIntExtra("position",
                (int) parseLong(query(data, "episode_pos"), 0L));
        if (seasonPos < 0) seasonPos = 0;
        if (episodePos < 0) episodePos = 0;
        long pos = src.getLongExtra("resume_position_ms", parseLong(query(data, "pos"), 0L));

        // Fora de M3U o player usa a lista episode_models gravada pela
        // SeasonActivity. Se ela nao corresponder a este episodio, abrir o
        // player tocaria o episodio errado (ou crash) -> volta para a Home.
        if (!isM3u() && !episodeListMatches(episodePos, episodeTitle)) {
            openHome();
            return;
        }

        boolean tv = GetSharedInfo.isTVDevice(this);
        Intent i = new Intent();
        i.setClassName(getPackageName(), tv
                ? "com.flextv.livestore.activities.SeriesPlayerActivity"
                : "com.flextv.livestore.activities.mobile.SeriesMobilePlayer");
        i.putExtra("position", episodePos);
        i.putExtra("season_pos", seasonPos);
        i.putExtra("series_name", seriesName);
        i.putExtra("season_name", seasonName != null ? seasonName : "");
        i.putExtra("tmdb_id", "");
        i.putExtra("ibo_deep_link", true);
        i.putExtra("resume_position_ms", pos);
        i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
        startActivity(i);
    }

    private boolean isM3u() {
        try {
            return new PreferenceHelper(this).getSharedPreferenceISM3U();
        } catch (Throwable ignored) {
            return false;
        }
    }

    private boolean episodeListMatches(int episodePos, String episodeTitle) {
        try {
            PreferenceHelper ph = new PreferenceHelper(this);
            Method m = ph.getClass().getMethod("getSharedPreferenceEpisodeModels");
            Object listObj = m.invoke(ph);
            if (!(listObj instanceof List)) return false;
            List list = (List) listObj;
            if (episodePos < 0 || episodePos >= list.size()) return false;
            if (episodeTitle == null || episodeTitle.trim().length() == 0) return true;
            Object ep = list.get(episodePos);
            if (ep == null) return false;
            Method gt = ep.getClass().getMethod("getTitle");
            Object title = gt.invoke(ep);
            return title != null
                    && episodeTitle.trim().equalsIgnoreCase(String.valueOf(title).trim());
        } catch (Throwable ignored) {
            return false;
        }
    }

    private void openHome() {
        try {
            Intent i = new Intent();
            i.setClassName(getPackageName(), "com.flextv.livestore.MainActivity");
            i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
            startActivity(i);
        } catch (Throwable ignored) {
        }
    }

    private static String extra(Intent i, String key) {
        try {
            return i.getStringExtra(key);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String query(Uri data, String key) {
        try {
            return data != null ? data.getQueryParameter(key) : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String first(String a, String b) {
        return (a != null && a.length() > 0) ? a : b;
    }

    private static long parseLong(String s, long def) {
        try {
            return s != null ? Long.parseLong(s.trim()) : def;
        } catch (Throwable ignored) {
            return def;
        }
    }
}
