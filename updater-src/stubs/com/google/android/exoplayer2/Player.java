package com.google.android.exoplayer2;
public interface Player {
    int STATE_IDLE = 1;
    int STATE_BUFFERING = 2;
    int STATE_READY = 3;
    int STATE_ENDED = 4;
    long getCurrentPosition();
    long getDuration();
    int getPlaybackState();
    void seekTo(long positionMs);
}
