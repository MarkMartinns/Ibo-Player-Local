package android.graphics;
import java.io.InputStream;
public class BitmapFactory {
    public static class Options {
        public Bitmap.Config inPreferredConfig;
        public int inSampleSize;
        public boolean inJustDecodeBounds;
    }
    public static Bitmap decodeStream(InputStream is) { return null; }
    public static Bitmap decodeStream(InputStream is, Rect outPadding, Options opts) { return null; }
}
