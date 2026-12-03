package android.view;
public abstract class ViewGroup extends View implements ViewParent {
    public interface OnHierarchyChangeListener {
        void onChildViewAdded(View parent, View child);
        void onChildViewRemoved(View parent, View child);
    }
    public static class LayoutParams {
        public static final int MATCH_PARENT = -1;
        public static final int WRAP_CONTENT = -2;
        public int width;
        public int height;
        public LayoutParams(int w, int h) {}
    }
    public static class MarginLayoutParams extends LayoutParams {
        public int leftMargin;
        public int topMargin;
        public int rightMargin;
        public int bottomMargin;
        public MarginLayoutParams(int w, int h) { super(w, h); }
        public int getMarginStart() { return 0; }
        public int getMarginEnd() { return 0; }
        public void setMarginStart(int start) {}
        public void setMarginEnd(int end) {}
    }
    public int getChildCount() { return 0; }
    public View getChildAt(int index) { return null; }
    public int indexOfChild(View child) { return -1; }
    public void addView(View child) {}
    public void addView(View child, LayoutParams params) {}
    public void addView(View child, int index, LayoutParams params) {}
    public void removeView(View view) {}
    public void removeAllViews() {}
    public void setClipChildren(boolean clipChildren) {}
    public void setClipToPadding(boolean clipToPadding) {}
    public void setOnHierarchyChangeListener(OnHierarchyChangeListener listener) {}
}
