package android.app;
import android.content.Context;
public class ProgressDialog extends AlertDialog {
    public static final int STYLE_HORIZONTAL = 1;
    public ProgressDialog(Context context) { super(context); }
    public void setMessage(CharSequence message) {}
    public void setIndeterminate(boolean indeterminate) {}
    public void setProgressStyle(int style) {}
    public void setMax(int max) {}
    public void setProgress(int value) {}
}