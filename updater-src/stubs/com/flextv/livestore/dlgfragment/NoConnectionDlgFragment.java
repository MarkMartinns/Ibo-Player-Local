package com.flextv.livestore.dlgfragment;
import android.content.Context;
import androidx.fragment.app.DialogFragment;
public class NoConnectionDlgFragment extends DialogFragment {
    public interface OnRetryClickListener {
        void onRetryClick();
    }
    public static NoConnectionDlgFragment newInstance(Context ctx, String msg) { return null; }
    public void setOnRetryClickListener(OnRetryClickListener listener) {}
}