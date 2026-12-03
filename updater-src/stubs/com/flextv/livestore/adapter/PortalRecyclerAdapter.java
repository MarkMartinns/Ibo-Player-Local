package com.flextv.livestore.adapter;
import android.content.Context;
import androidx.recyclerview.widget.RecyclerView;
import com.flextv.livestore.models.AppInfoModel;
import java.util.List;
import kotlin.Unit;
import kotlin.jvm.functions.Function3;
public class PortalRecyclerAdapter extends RecyclerView.Adapter {
    public PortalRecyclerAdapter(List<AppInfoModel.UrlModel> list, Context ctx, int pos, Function3<AppInfoModel.UrlModel, Integer, Boolean, Unit> cb) {}
    public void setData(List<AppInfoModel.UrlModel> list) {}
}