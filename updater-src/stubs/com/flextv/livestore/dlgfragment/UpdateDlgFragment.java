package com.flextv.livestore.dlgfragment;
import android.content.Context;
import androidx.fragment.app.DialogFragment;
public class UpdateDlgFragment extends DialogFragment {
    public interface UpdateAvailableListener {
        void onUpdateAvailable();
    }
    public static UpdateDlgFragment newInstance(Context ctx, String desc, String ok, String cancel, boolean available) {
        return null;
    }
    public void setOnUpdateAvailableListener(UpdateAvailableListener listener) {}
}