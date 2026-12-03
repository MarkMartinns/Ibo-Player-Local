package com.flextv.livestore.helper;
import android.content.Context;
import com.flextv.livestore.models.AppInfoModel;
import com.flextv.livestore.models.ResumeModel;
import com.flextv.livestore.models.ResumeSeriesModel;
import java.util.List;
public class PreferenceHelper {
    public PreferenceHelper(Context ctx) {}
    public AppInfoModel getSharedPreferenceAppInfo() { return null; }
    public void setSharedPreferenceAppInfo(AppInfoModel m) {}
    public String getSharedPreferenceLanguageCode() { return ""; }
    public void setSharedPreferenceLanguageCode(String code) {}
    public String getSharedPreferenceMacAddress() { return ""; }
    public void setSharedPreferenceMacAddress(String mac) {}
    public String getSharedPreferenceDeviceKey() { return ""; }
    public void setSharedPreferenceDeviceKey(String key) {}
    public void setSharedPreferenceFirstLunch(boolean b) {}
    public int getSharedPreferencePlaylistPosition() { return 0; }
    public void setSharedPreferencePlaylistPosition(int pos) {}
    public void setSharedPreferenceLastPlaylistDate(long ts) {}
    public boolean getSharedPreferenceISM3U() { return false; }
    public void setSharedPreferenceISM3U(boolean b) {}
    public List<ResumeModel> getSharedPreferenceResumeModel() { return null; }
    public void setSharedPreferenceResumeModel(List<ResumeModel> list) {}
    public List<ResumeModel> getSharedPreferenceSeriesResumeModel() { return null; }
    public void setSharedPreferenceSeriesResumeModel(List<ResumeModel> list) {}
    public List<ResumeSeriesModel> getSharedPreferenceRecentSeriesNames() { return null; }
    public void setSharedPreferenceRecentSeriesNames(List<ResumeSeriesModel> list) {}
}
