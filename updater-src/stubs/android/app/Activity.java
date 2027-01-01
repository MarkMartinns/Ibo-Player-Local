package android.app;
import android.content.Context;
import android.content.Intent;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
public class Activity extends Context {
    public Context getApplicationContext() { return null; }
    public Object getSystemService(String name) { return null; }
    public android.content.pm.PackageManager getPackageManager() { return null; }
    public String getPackageName() { return null; }
    public java.io.File getExternalFilesDir(String type) { return null; }
    public java.io.File getCacheDir() { return null; }
    public AssetManager getAssets() { return null; }
    public Resources getResources() { return null; }
    public android.content.SharedPreferences getSharedPreferences(String name, int mode) { return null; }
    public void startActivity(Intent intent) {}
    public boolean isFinishing() { return false; }
    public boolean isDestroyed() { return false; }
    public void finish() {}
    public void finishAffinity() {}
    public Intent getIntent() { return null; }
    public void setContentView(int layoutResID) {}
    public <T extends View> T findViewById(int id) { return null; }
    protected void onCreate(Bundle savedInstanceState) {}
    protected void onNewIntent(Intent intent) {}
    public void setIntent(Intent intent) {}
    public boolean dispatchKeyEvent(KeyEvent event) { return false; }
}
