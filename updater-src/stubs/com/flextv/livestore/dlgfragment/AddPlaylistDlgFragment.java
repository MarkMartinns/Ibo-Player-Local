package com.flextv.livestore.dlgfragment;
import android.content.Context;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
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
    public boolean is_xc;
    public Button btn_add;
    public Button btn_add_m3u;
    public Button btn_add_xc;
    public EditText et_name;
    public EditText et_url;
    public EditText et_username;
    public EditText et_password;
    public TextView str_url;
    public TextView str_mac_address;
    public TextView txt_mac_address;
    public static AddPlaylistDlgFragment newInstance(Context ctx, int pos, SuccessAddedListener listener) { return null; }
    public void OnGetResponseResult(JSONObject obj, int reqCode) {}
}
