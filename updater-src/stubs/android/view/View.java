package android.view;
public class View {
    public interface OnClickListener {
        void onClick(View v);
    }
    public static final int VISIBLE = 0;
    public static final int INVISIBLE = 4;
    public static final int GONE = 8;
    public void setVisibility(int visibility) {}
    public int getVisibility() { return 0; }
    public boolean requestFocus() { return false; }
    public void setOnClickListener(OnClickListener l) {}
    public void setSelected(boolean selected) {}
    public void setEnabled(boolean enabled) {}
    public void setFocusable(boolean focusable) {}
    public void setFocusableInTouchMode(boolean focusableInTouchMode) {}
}
