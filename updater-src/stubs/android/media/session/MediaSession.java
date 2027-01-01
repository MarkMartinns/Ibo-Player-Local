package android.media.session;
import android.app.PendingIntent;
import android.content.Context;
import android.media.MediaMetadata;
public final class MediaSession {
    public static final int FLAG_HANDLES_MEDIA_BUTTONS = 1;
    public static final int FLAG_HANDLES_TRANSPORT_CONTROLS = 2;
    public MediaSession(Context context, String tag) {}
    public void setFlags(int flags) {}
    public void setActive(boolean active) {}
    public void setPlaybackState(PlaybackState state) {}
    public void setMetadata(MediaMetadata metadata) {}
    public void setSessionActivity(PendingIntent pi) {}
}
