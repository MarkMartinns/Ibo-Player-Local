package android.view;
public class View {
    public static final int VISIBLE = 0;
    public static final int INVISIBLE = 4;
    public static final int GONE = 8;
    public void setVisibility(int visibility) {}
    public int getVisibility() { return 0; }
    public boolean requestFocus() { return false; }
}