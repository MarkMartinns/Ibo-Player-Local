package android.view;
import android.content.Context;
import android.graphics.drawable.Drawable;
public class View {
    public interface OnClickListener {
        void onClick(View v);
    }
    public interface OnFocusChangeListener {
        void onFocusChange(View v, boolean hasFocus);
    }
    public interface OnAttachStateChangeListener {
        void onViewAttachedToWindow(View v);
        void onViewDetachedFromWindow(View v);
    }
    public static final int VISIBLE = 0;
    public static final int INVISIBLE = 4;
    public static final int GONE = 8;
    public View() {}
    public View(Context context) {}
    public Context getContext() { return null; }
    public ViewParent getParent() { return null; }
    public int getId() { return -1; }
    public void setId(int id) {}
    public Object getTag() { return null; }
    public void setTag(Object tag) {}
    public <T extends View> T findViewWithTag(Object tag) { return null; }
    public int getWidth() { return 0; }
    public int getHeight() { return 0; }
    public int getTop() { return 0; }
    public int getBottom() { return 0; }
    public int getPaddingLeft() { return 0; }
    public int getPaddingTop() { return 0; }
    public int getPaddingRight() { return 0; }
    public int getPaddingBottom() { return 0; }
    public void setPadding(int left, int top, int right, int bottom) {}
    public ViewGroup.LayoutParams getLayoutParams() { return null; }
    public void setLayoutParams(ViewGroup.LayoutParams params) {}
    public void setBackground(Drawable background) {}
    public void setBackgroundColor(int color) {}
    public void setBackgroundResource(int resid) {}
    public void setElevation(float elevation) {}
    public void setAlpha(float alpha) {}
    public void bringToFront() {}
    public void requestLayout() {}
    public boolean post(Runnable action) { return false; }
    public <T extends View> T findViewById(int id) { return null; }
    public void setVisibility(int visibility) {}
    public int getVisibility() { return 0; }
    public boolean requestFocus() { return false; }
    public void setOnClickListener(OnClickListener l) {}
    public void setOnFocusChangeListener(OnFocusChangeListener l) {}
    public void addOnAttachStateChangeListener(OnAttachStateChangeListener listener) {}
    public boolean isAttachedToWindow() { return true; }
    public void setScaleX(float scaleX) {}
    public void setScaleY(float scaleY) {}
    public void setClipToOutline(boolean clipToOutline) {}
    public boolean isFocused() { return false; }
    public void setSelected(boolean selected) {}
    public void setEnabled(boolean enabled) {}
    public void setFocusable(boolean focusable) {}
    public void setFocusableInTouchMode(boolean focusableInTouchMode) {}
    public void setClickable(boolean clickable) {}
}
