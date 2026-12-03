package com.flextv.livestore.helper;
import com.flextv.livestore.models.MovieModel;
import com.flextv.livestore.models.ResumeModel;
import com.flextv.livestore.models.ResumeSeriesModel;
import com.flextv.livestore.models.SeriesModel;
import io.realm.Realm;
import io.realm.RealmResults;
import java.util.List;
public class RealmController {
    public Realm realm;
    public static RealmController with() { return null; }
    public void addPositionToMovies(String name, String tmdbId, boolean isRecent, long time, int pro, RealmChangeItemListener listener) {}
    public void addToRecentSeries(String name, boolean isRecent, int seasonPos, int episodePos, RealmChangeItemListener listener) {}
    public List<ResumeModel> getResumeMovies() { return null; }
    public List<ResumeSeriesModel> getResentSeriesNames() { return null; }
    public RealmResults<MovieModel> getMoviesByKey(String key, boolean isM3u) { return null; }
    public RealmResults<SeriesModel> getSeriesByKey(String key) { return null; }
    public MovieModel getMovieByName(String name) { return null; }
    public MovieModel getMovieById(String id) { return null; }
    public SeriesModel getSeriesByName(String name) { return null; }
    public SeriesModel getSeriesById(String id) { return null; }
}
