package com.flextv.livestore.models;
import java.io.Serializable;
import java.util.List;
public class AppInfoModel implements Serializable {
    public static class UrlModel implements Serializable {
        public String getId() { return ""; }
        public String getName() { return ""; }
        public String getUrl() { return ""; }
        public void setId(String id) {}
        public void setName(String name) {}
        public void setUrl(String url) {}
    }
    public String getExpiredDate() { return ""; }
    public void setExpiredDate(String s) {}
    public boolean isIs_google_pay() { return false; }
    public void setIs_google_pay(boolean b) {}
    public int getIs_trial() { return 0; }
    public void setIs_trial(int i) {}
    public String getTheme() { return "1"; }
    public void setTheme(String t) {}
    public List<LanguageModel> getLanguageModels() { return null; }
    public void setLanguageModels(List<LanguageModel> list) {}
    public List<UrlModel> getResult() { return null; }
    public void setResult(List<UrlModel> list) {}
}