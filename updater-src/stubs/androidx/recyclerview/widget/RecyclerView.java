package androidx.recyclerview.widget;
import android.view.View;
public class RecyclerView extends View {
    public static abstract class Adapter<VH> {
        public void notifyDataSetChanged() {}
    }
    public static abstract class LayoutManager {}
    public void setAdapter(Adapter adapter) {}
    public void setLayoutManager(LayoutManager layout) {}
    public void setHasFixedSize(boolean hasFixedSize) {}
    public void setPreserveFocusAfterLayout(boolean preserveFocusAfterLayout) {}
}