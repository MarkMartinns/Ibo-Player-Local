package androidx.constraintlayout.widget;
import android.view.ViewGroup;
public class ConstraintLayout extends ViewGroup {
    public static class LayoutParams extends ViewGroup.MarginLayoutParams {
        public static final int PARENT_ID = 0;
        public static final int UNSET = -1;
        public int leftToLeft = UNSET;
        public int rightToRight = UNSET;
        public int startToStart = UNSET;
        public int startToEnd = UNSET;
        public int endToStart = UNSET;
        public int endToEnd = UNSET;
        public int topToTop = UNSET;
        public int topToBottom = UNSET;
        public int bottomToTop = UNSET;
        public int bottomToBottom = UNSET;
        public LayoutParams(int width, int height) { super(width, height); }
    }
}
