package android.net;
import java.io.File;
import java.util.List;
public abstract class Uri {
    public static Uri parse(String uriString) { return null; }
    public static Uri fromFile(File file) { return null; }
    public String getScheme() { return null; }
    public String getHost() { return null; }
    public List<String> getPathSegments() { return null; }
    public String getQueryParameter(String key) { return null; }
    public static final class Builder {
        public Builder() {}
        public Builder scheme(String scheme) { return this; }
        public Builder authority(String authority) { return this; }
        public Builder appendPath(String segment) { return this; }
        public Builder appendQueryParameter(String key, String value) { return this; }
        public Uri build() { return null; }
    }
}
