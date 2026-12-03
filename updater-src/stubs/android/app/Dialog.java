package android.app;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import android.view.Window;
public class Dialog implements DialogInterface {
    public Dialog(Context context) {}
    public Dialog(Context context, int themeResId) {}
    public boolean requestWindowFeature(int featureId) { return true; }
    public Window getWindow() { return null; }
    public void setContentView(View view) {}
    public void setCancelable(boolean flag) {}
    public void setCanceledOnTouchOutside(boolean cancel) {}
    public void setOnDismissListener(DialogInterface.OnDismissListener listener) {}
    public void show() {}
    public void dismiss() {}
    public void cancel() {}
    public boolean isShowing() { return false; }
}
