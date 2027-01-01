package android.media.session;
public final class PlaybackState {
    public static final int STATE_PAUSED = 2;
    public static final int STATE_PLAYING = 3;
    public static final long ACTION_STOP = 1L;
    public static final long ACTION_PAUSE = 2L;
    public static final long ACTION_PLAY = 4L;
    public static final long ACTION_PLAY_PAUSE = 512L;
    public static final class Builder {
        public Builder() {}
        public Builder setActions(long actions) { return this; }
        public Builder setState(int state, long position, float speed) { return this; }
        public PlaybackState build() { return null; }
    }
}
