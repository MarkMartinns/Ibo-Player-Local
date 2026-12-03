package com.flextv.livestore.dlgfragment;
import android.content.Context;
import androidx.fragment.app.DialogFragment;
import com.flextv.livestore.models.AppInfoModel;
import java.util.List;
import org.json.JSONObject;
public class AddPlaylistDlgFragment extends DialogFragment {
    public interface SuccessAddedListener {
        void onReload(int pos);
        void onSkip();
    }
    public Context context;
    public AppInfoModel appInfoModel;
    public List<AppInfoModel.UrlModel> urlModelList;
    public static AddPlaylistDlgFragment newInstance(Context ctx, int pos, SuccessAddedListener listener) { return null; }
    public void OnGetResponseResult(JSONObject obj, int reqCode) {}
}