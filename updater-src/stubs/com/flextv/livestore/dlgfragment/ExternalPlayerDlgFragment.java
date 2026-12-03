package com.flextv.livestore.dlgfragment;
import android.content.Context;
import androidx.fragment.app.DialogFragment;
import java.util.List;
public class ExternalPlayerDlgFragment extends DialogFragment {
    public interface ItemPositionListener {
        void onItemPosition(int pos);
    }
    public static ExternalPlayerDlgFragment newInstance(Context ctx, List<String> list, String header, int pos, ItemPositionListener listener) { return null; }
}