package com.flextv.livestore.helper;
import android.content.Context;
import com.flextv.livestore.models.AppInfoModel;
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
    public void setSharedPreferenceISM3U(boolean b) {}
}