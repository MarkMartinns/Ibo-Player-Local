package android.content;
import android.content.pm.PackageManager;
import android.content.res.AssetManager;
import android.content.res.Resources;
import java.io.File;
public abstract class Context {
    public abstract Context getApplicationContext();
    public abstract PackageManager getPackageManager();
    public abstract String getPackageName();
    public abstract File getExternalFilesDir(String type);
    public abstract File getCacheDir();
    public abstract AssetManager getAssets();
    public abstract Resources getResources();
    public abstract void startActivity(Intent intent);
}
