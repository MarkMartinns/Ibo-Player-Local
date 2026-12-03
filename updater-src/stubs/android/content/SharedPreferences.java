package android.content;
public interface SharedPreferences {
    interface Editor {
        Editor putString(String key, String value);
        Editor remove(String key);
        Editor clear();
        void apply();
        boolean commit();
    }
    String getString(String key, String defValue);
    Editor edit();
}
