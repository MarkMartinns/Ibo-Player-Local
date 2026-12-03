package com.flextv.livestore.dlgfragment;
import androidx.fragment.app.DialogFragment;
public class ExitDlgFragment extends DialogFragment {
    public interface OkButtonClickListener {
        void onCancelClick();
        void onOkClick();
    }
    public static ExitDlgFragment newInstance(String title, String desc, String yes, String no) { return null; }
    public void setOkButtonClickListener(OkButtonClickListener listener) {}
}