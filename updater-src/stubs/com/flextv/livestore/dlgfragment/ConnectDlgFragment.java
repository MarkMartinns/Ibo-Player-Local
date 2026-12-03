package com.flextv.livestore.dlgfragment;
import android.content.Context;
import androidx.fragment.app.DialogFragment;
public class ConnectDlgFragment extends DialogFragment {
    public interface SelectList {
        void onSelect(int pos);
    }
    public static ConnectDlgFragment newInstance(Context ctx, String name) { return null; }
    public void setSelectListener(SelectList listener) {}
}