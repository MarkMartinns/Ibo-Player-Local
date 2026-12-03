package com.iboupdate;

import android.app.Activity;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.widget.Toast;
import androidx.core.content.FileProvider;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import com.flextv.livestore.dlgfragment.UpdateDlgFragment;
import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONArray;
import org.json.JSONObject;

public class GithubUpdater {
    // URL de atualização (aceita tanto API pública do GitHub Releases:
    //   "https://api.github.com/repos/USUARIO/REPO-RELEASES/releases/latest"
    // quanto um JSON customizado com {versionCode, versionName, apk_url, notes}).
    // Quando vazio, o app opera 100% offline sem consultar servidor de atualização.
    public static String UPDATE_ENDPOINT = "https://api.github.com/repos/MarkMartinns/Ibo-Player-Local/releases/latest";

    private static volatile boolean sCheckedThisSession = false;
    private static volatile boolean sIsChecking = false;

    public static String getUpdateInfoUrl(Context context, int versionCode) {
        String base = UPDATE_ENDPOINT;
        if (base == null || base.trim().length() == 0) {
            return "";
        }
        base = base.trim();
        if (base.contains("api.github.com/repos/")) {
            return base;
        }
        if (base.endsWith(".json")) {
            return base;
        }
        String sep = base.contains("?") ? "&" : "?";
        return base + sep + "action=info&pkg=" + context.getPackageName() + "&vc=" + versionCode;
    }

    public static double parseVersionSafe(String ver) {
        if (ver == null) {
            return 1.0d;
        }
        String clean = ver.trim();
        if (clean.startsWith("v") || clean.startsWith("V")) {
            clean = clean.substring(1);
        }
        try {
            return Double.parseDouble(clean);
        } catch (Exception ignored) {
            String[] parts = clean.split("\\.");
            if (parts.length >= 2) {
                try {
                    return Double.parseDouble(parts[0] + "." + parts[1]);
                } catch (Exception ignored2) {
                    return 1.0d;
                }
            }
            return 1.0d;
        }
    }

    private static int parseVersionCodeFromText(String tag, String body) {
        if (body != null) {
            String lower = body.toLowerCase();
            int idx = lower.indexOf("versioncode");
            if (idx >= 0) {
                String tail = body.substring(idx + 11);
                StringBuilder num = new StringBuilder();
                boolean started = false;
                for (int i = 0; i < tail.length(); i++) {
                    char c = tail.charAt(i);
                    if (c >= '0' && c <= '9') {
                        num.append(c);
                        started = true;
                    } else if (started) {
                        break;
                    }
                }
                if (num.length() > 0) {
                    try {
                        return Integer.parseInt(num.toString());
                    } catch (Exception ignored) {
                    }
                }
            }
        }
        if (tag != null) {
            StringBuilder digits = new StringBuilder();
            for (int i = 0; i < tag.length(); i++) {
                char c = tag.charAt(i);
                if (c >= '0' && c <= '9') {
                    digits.append(c);
                }
            }
            if (digits.length() > 0) {
                try {
                    return Integer.parseInt(digits.toString());
                } catch (Exception ignored) {
                }
            }
        }
        return 0;
    }

    public static void checkForUpdate(final FragmentActivity activity, final boolean isManual) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        String configured = UPDATE_ENDPOINT;
        if (configured == null || configured.trim().length() == 0) {
            if (isManual) {
                Toast.makeText(activity, "Atualização automática não configurada neste APK.", Toast.LENGTH_SHORT).show();
            }
            return;
        }
        if (!isManual && sCheckedThisSession) {
            return;
        }
        if (sIsChecking) {
            if (isManual) {
                Toast.makeText(activity, "Verificando atualizações...", Toast.LENGTH_SHORT).show();
            }
            return;
        }
        sIsChecking = true;
        if (!isManual) {
            sCheckedThisSession = true;
        }

        final Context appContext = activity.getApplicationContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    PackageInfo pInfo = appContext.getPackageManager()
                            .getPackageInfo(appContext.getPackageName(), 0);
                    final int currentVersionCode = pInfo.versionCode;
                    final String currentVersionName = pInfo.versionName != null ? pInfo.versionName : "1.0";

                    String endpoint = getUpdateInfoUrl(appContext, currentVersionCode);
                    if (endpoint.length() == 0) {
                        return;
                    }

                    String body = httpGetString(endpoint, currentVersionCode);
                    if (body == null || body.trim().length() == 0) {
                        postManualToast(activity, isManual, "Não foi possível verificar atualizações agora.");
                        return;
                    }

                    JSONObject json = new JSONObject(body);
                    int remoteVersionCode = 0;
                    String remoteVersionName = "";
                    String apkUrl = "";
                    String notes = "";

                    // Suporta resposta direta da API GitHub Releases (/releases/latest)
                    if (json.has("tag_name") && json.has("assets")) {
                        String tag = json.optString("tag_name", "");
                        notes = json.optString("body", "");
                        remoteVersionName = tag.startsWith("v") || tag.startsWith("V") ? tag.substring(1) : tag;

                        JSONArray assets = json.optJSONArray("assets");
                        String versionJsonUrl = "";
                        if (assets != null) {
                            for (int i = 0; i < assets.length(); i++) {
                                JSONObject asset = assets.optJSONObject(i);
                                if (asset == null) continue;
                                String aName = asset.optString("name", "");
                                String dlUrl = asset.optString("browser_download_url", "");
                                if (aName.toLowerCase().endsWith(".apk") && apkUrl.length() == 0) {
                                    apkUrl = dlUrl;
                                } else if ("version.json".equalsIgnoreCase(aName)) {
                                    versionJsonUrl = dlUrl;
                                }
                            }
                        }
                        if (versionJsonUrl.length() > 0) {
                            try {
                                String metaStr = httpGetString(versionJsonUrl, currentVersionCode);
                                if (metaStr != null && metaStr.trim().length() > 0) {
                                    JSONObject meta = new JSONObject(metaStr);
                                    remoteVersionCode = meta.optInt("versionCode", 0);
                                    String vn = meta.optString("versionName", "");
                                    if (vn.length() > 0) remoteVersionName = vn;
                                    String mn = meta.optString("notes", "");
                                    if (mn.length() > 0) notes = mn;
                                }
                            } catch (Exception ignored) {
                            }
                        }
                        if (remoteVersionCode <= 0) {
                            remoteVersionCode = parseVersionCodeFromText(tag, notes);
                        }
                    } else {
                        // Formato JSON customizado / proxy PHP
                        remoteVersionCode = json.optInt("versionCode", 0);
                        remoteVersionName = json.optString("versionName", String.valueOf(remoteVersionCode));
                        apkUrl = json.optString("apk_url", "");
                        notes = json.optString("notes", "");
                    }

                    final String finalVersionName = remoteVersionName;
                    final String finalApkUrl = apkUrl != null ? apkUrl.trim() : "";
                    final String finalNotes = notes != null ? notes : "";

                    if (remoteVersionCode > currentVersionCode && finalApkUrl.length() > 0) {
                        new Handler(Looper.getMainLooper()).post(new Runnable() {
                            @Override
                            public void run() {
                                if (!isActivityAlive(activity)) {
                                    return;
                                }
                                showUpdateDialog(activity, finalVersionName, finalNotes, finalApkUrl);
                            }
                        });
                    } else {
                        postManualToast(activity, isManual,
                                "O aplicativo já está atualizado (v" + currentVersionName + ").");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    postManualToast(activity, isManual, "Não foi possível verificar atualizações agora.");
                } finally {
                    sIsChecking = false;
                }
            }
        }).start();
    }

    private static void postManualToast(final Activity activity, final boolean isManual, final String msg) {
        if (!isManual) {
            return;
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                if (isActivityAlive(activity)) {
                    Toast.makeText(activity, msg, Toast.LENGTH_SHORT).show();
                }
            }
        });
    }

    private static boolean isActivityAlive(Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 17 && activity.isDestroyed()) {
            return false;
        }
        return true;
    }

    private static void showUpdateDialog(
            final FragmentActivity activity,
            final String versionName,
            final String notes,
            final String apkUrl) {
        try {
            FragmentManager fm = activity.getSupportFragmentManager();
            if (fm.findFragmentByTag("fragment_github_update") != null) {
                return;
            }
            StringBuilder sb = new StringBuilder();
            sb.append("Nova atualização disponível (v").append(versionName).append(")");
            if (notes != null && notes.trim().length() > 0) {
                String trimmed = notes.trim();
                if (trimmed.length() > 260) {
                    trimmed = trimmed.substring(0, 257) + "...";
                }
                sb.append("\n\n").append(trimmed);
            }

            final UpdateDlgFragment dlg = UpdateDlgFragment.newInstance(
                    activity, sb.toString(), "Atualizar", "Depois", true);
            dlg.setOnUpdateAvailableListener(new UpdateDlgFragment.UpdateAvailableListener() {
                @Override
                public void onUpdateAvailable() {
                    if (Build.VERSION.SDK_INT >= 26 && !activity.getPackageManager().canRequestPackageInstalls()) {
                        Toast.makeText(
                                activity,
                                "Ative 'Permitir desta fonte' e clique em Atualizar novamente.",
                                Toast.LENGTH_LONG
                        ).show();
                        try {
                            Intent settingsIntent = new Intent(
                                    Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                                    Uri.parse("package:" + activity.getPackageName())
                            );
                            activity.startActivity(settingsIntent);
                            return;
                        } catch (Exception ignored) {
                        }
                    }
                    try {
                        dlg.dismissAllowingStateLoss();
                    } catch (Exception ignored) {
                    }
                    downloadAndInstall(activity, apkUrl);
                }
            });
            dlg.show(fm, "fragment_github_update");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void downloadAndInstall(final Activity activity, final String apkUrl) {
        if (!isActivityAlive(activity)) {
            return;
        }
        final Handler mainHandler = new Handler(Looper.getMainLooper());
        final ProgressDialog progressDialog = new ProgressDialog(activity);
        progressDialog.setMessage("Baixando atualização...");
        progressDialog.setIndeterminate(true);
        progressDialog.setProgressStyle(ProgressDialog.STYLE_HORIZONTAL);
        progressDialog.setMax(100);
        progressDialog.setCancelable(false);
        try {
            progressDialog.show();
        } catch (Exception e) {
            e.printStackTrace();
            return;
        }

        new Thread(new Runnable() {
            @Override
            public void run() {
                HttpURLConnection conn = null;
                InputStream in = null;
                FileOutputStream out = null;
                try {
                    conn = openFollowingRedirects(apkUrl, 6, 20000, 60000, "IBOPlayer-Updater");
                    int code = conn.getResponseCode();
                    if (code != HttpURLConnection.HTTP_OK) {
                        throw new Exception("HTTP " + code);
                    }

                    long totalBytes = conn.getContentLength();
                    in = new BufferedInputStream(conn.getInputStream());

                    File dir = activity.getExternalFilesDir(null);
                    if (dir == null) {
                        dir = activity.getCacheDir();
                    }
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    File tmpFile = new File(dir, "ibo_update.apk.part");
                    final File apkFile = new File(dir, "ibo_update.apk");
                    if (tmpFile.exists()) {
                        tmpFile.delete();
                    }
                    if (apkFile.exists()) {
                        apkFile.delete();
                    }

                    out = new FileOutputStream(tmpFile, false);
                    byte[] buffer = new byte[16384];
                    long downloaded = 0L;
                    int lastPct = -1;
                    int firstByte = -1;
                    int secondByte = -1;
                    int read;
                    while ((read = in.read(buffer)) != -1) {
                        if (downloaded == 0L && read >= 2) {
                            firstByte = buffer[0] & 0xFF;
                            secondByte = buffer[1] & 0xFF;
                        } else if (downloaded == 0L && read == 1) {
                            firstByte = buffer[0] & 0xFF;
                        } else if (downloaded == 1L && read >= 1) {
                            secondByte = buffer[0] & 0xFF;
                        }
                        out.write(buffer, 0, read);
                        downloaded += read;
                        if (totalBytes > 0L) {
                            final int pct = (int) ((downloaded * 100L) / totalBytes);
                            if (pct != lastPct) {
                                lastPct = pct;
                                mainHandler.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        if (progressDialog.isShowing()) {
                                            progressDialog.setIndeterminate(false);
                                            progressDialog.setProgress(pct);
                                        }
                                    }
                                });
                            }
                        }
                    }
                    out.flush();
                    out.close();
                    out = null;
                    in.close();
                    in = null;

                    if (downloaded < 100000L || firstByte != 0x50 || secondByte != 0x4B) {
                        tmpFile.delete();
                        throw new Exception("Arquivo baixado não é um APK válido");
                    }
                    if (!tmpFile.renameTo(apkFile)) {
                        throw new Exception("Falha ao salvar APK baixado");
                    }

                    mainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            safeDismiss(progressDialog);
                            installApk(activity, apkFile);
                        }
                    });
                } catch (final Exception e) {
                    e.printStackTrace();
                    mainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            safeDismiss(progressDialog);
                            if (isActivityAlive(activity)) {
                                Toast.makeText(
                                        activity,
                                        "Erro ao baixar atualização: " + e.getMessage(),
                                        Toast.LENGTH_LONG
                                ).show();
                            }
                        }
                    });
                } finally {
                    try {
                        if (out != null) out.close();
                    } catch (Exception ignored) {
                    }
                    try {
                        if (in != null) in.close();
                    } catch (Exception ignored) {
                    }
                    if (conn != null) {
                        conn.disconnect();
                    }
                }
            }
        }).start();
    }

    public static void installApk(Activity activity, File apkFile) {
        if (!isActivityAlive(activity) || apkFile == null || !apkFile.exists()) {
            return;
        }
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW);
            String mime = "application/vnd.android.package-archive";
            if (Build.VERSION.SDK_INT >= 24) {
                Uri uri = FileProvider.getUriForFile(
                        activity,
                        activity.getPackageName() + ".provider",
                        apkFile
                );
                intent.setDataAndType(uri, mime);
                intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } else {
                intent.setDataAndType(Uri.fromFile(apkFile), mime);
                intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            }
            activity.startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
            Toast.makeText(activity, "Erro ao abrir instalador: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private static void safeDismiss(ProgressDialog dialog) {
        try {
            if (dialog != null && dialog.isShowing()) {
                dialog.dismiss();
            }
        } catch (Exception ignored) {
        }
    }

    private static String httpGetString(String urlStr, int versionCode) throws Exception {
        HttpURLConnection conn = null;
        BufferedReader reader = null;
        try {
            conn = openFollowingRedirects(urlStr, 5, 10000, 10000, "IBOPlayer-Updater/" + versionCode);
            int code = conn.getResponseCode();
            if (code != HttpURLConnection.HTTP_OK) {
                return null;
            }
            reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line).append('\n');
            }
            return sb.toString();
        } finally {
            try {
                if (reader != null) reader.close();
            } catch (Exception ignored) {
            }
            if (conn != null) {
                conn.disconnect();
            }
        }
    }

    private static HttpURLConnection openFollowingRedirects(
            String urlStr, int maxRedirects, int connectTimeout, int readTimeout, String userAgent)
            throws Exception {
        String current = urlStr;
        for (int i = 0; i <= maxRedirects; i++) {
            URL url = new URL(current);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setInstanceFollowRedirects(false);
            conn.setConnectTimeout(connectTimeout);
            conn.setReadTimeout(readTimeout);
            conn.setRequestProperty("User-Agent", userAgent);
            conn.setRequestProperty("Accept", "*/*");
            conn.connect();
            int status = conn.getResponseCode();
            if (status == 301 || status == 302 || status == 303 || status == 307 || status == 308) {
                String location = conn.getHeaderField("Location");
                conn.disconnect();
                if (location == null || location.trim().length() == 0) {
                    throw new Exception("Redirect sem Location");
                }
                current = new URL(url, location).toString();
                continue;
            }
            return conn;
        }
        throw new Exception("Muitos redirecionamentos");
    }
}
