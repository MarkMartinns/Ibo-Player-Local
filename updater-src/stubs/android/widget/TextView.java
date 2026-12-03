package android.widget;
import android.content.Context;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.view.View;
public class TextView extends View {
    public TextView() {}
    public TextView(Context context) { super(context); }
    public void setText(CharSequence text) {}
    public CharSequence getText() { return ""; }
    public void setHint(CharSequence hint) {}
    public void setTextColor(int color) {}
    public int getCurrentTextColor() { return 0; }
    public void setTypeface(Typeface tf, int style) {}
    public void setGravity(int gravity) {}
    public void setSingleLine(boolean singleLine) {}
    public void setMaxLines(int maxLines) {}
    public void setEllipsize(TextUtils.TruncateAt where) {}
    public float getTextSize() { return 0f; }
    public void setTextSize(int unit, float size) {}
}
