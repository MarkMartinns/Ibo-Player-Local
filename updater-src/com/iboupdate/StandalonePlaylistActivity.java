package com.iboupdate;

import android.content.Intent;
import android.os.Bundle;
import android.os.Process;
import android.view.KeyEvent;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.FragmentManager;
import androidx.recyclerview.widget.GridLayoutManager;
import com.flextv.livestore.activities.HomeActivity;
import com.flextv.livestore.adapter.PortalRecyclerAdapter;
import com.flextv.livestore.apps.BaseActivity;
import com.flextv.livestore.apps.LTVApp;
import com.flextv.livestore.dlgfragment.AddPlaylistDlgFragment;
import com.flextv.livestore.dlgfragment.ConnectDlgFragment;
import com.flextv.livestore.dlgfragment.ExitDlgFragment;
import com.flextv.livestore.dlgfragment.NoConnectionDlgFragment;
import com.flextv.livestore.helper.GetSharedInfo;
import com.flextv.livestore.helper.PreferenceHelper;
import com.flextv.livestore.models.AppInfoModel;
import com.flextv.livestore.models.WordModels;
import com.flextv.livestore.utils.Utils;
import com.flextv.livestore.view.LiveVerticalGridView;
import java.util.ArrayList;
import java.util.List;
import kotlin.Unit;
import kotlin.jvm.functions.Function3;

public class StandalonePlaylistActivity extends BaseActivity {
    // Resource IDs verificados em res/values/public.xml
    private static final int LAYOUT_TV     = 0x7f0e0020; // activity_change_playlist
    private static final int LAYOUT_MOBILE = 0x7f0e0021; // activity_change_playlist_mobile

    private static final int ID_RECYCLER_PLAYLIST = 0x7f0b02f1;
    private static final int ID_PROGRESS_BAR      = 0x7f0b02e2;
    private static final int ID_TXT_VERSION       = 0x7f0b0402;
    private static final int ID_TXT_ADD           = 0x7f0b03b7;
    private static final int ID_NOTI_TITLE        = 0x7f0b02bd;
    private static final int ID_NOTI_CONTENT      = 0x7f0b02bc;
    private static final int ID_IMAGE_VIEW        = 0x7f0b0435;

    private static final int ID_WEBVIEW           = 0x7f0b0501;
    private static final int ID_BTN_PAY           = 0x7f0b0097; // Reaproveitado: "+ Link M3U"
    private static final int ID_BTN_WEB_SITE      = 0x7f0b00a6; // Reaproveitado: "+ Xtream Codes"
    private static final int ID_STR_MAC           = 0x7f0b0368;
    private static final int ID_TXT_MAC           = 0x7f0b03df;
    private static final int ID_STR_DEVICE_KEY    = 0x7f0b035e;
    private static final int ID_TXT_DEVICE_KEY    = 0x7f0b03cc;
    private static final int ID_STR_LINK          = 0x7f0b0364;
    private static final int ID_STR_TRIAL         = 0x7f0b0375;

    public AppInfoModel appInfoModel;
    public PreferenceHelper preferenceHelper;
    public WordModels wordModels;
    public LiveVerticalGridView recyclerPlaylist;
    public View progressBar;
    public PortalRecyclerAdapter portalAdapter;
    public List<AppInfoModel.UrlModel> urlModelList = new ArrayList<AppInfoModel.UrlModel>();
    public AddPlaylistDlgFragment addPlaylistDlgFragment;
    public ConnectDlgFragment connectDlgFragment;
    public ExitDlgFragment exitDlgFragment;
    public NoConnectionDlgFragment noConnectionDlgFragment;
    public AppInfoModel.UrlModel selectedModel;
    public int playlistPosition = 0;
    public boolean isHome = false;

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (GetSharedInfo.isTVDevice(this)) {
            setContentView(LAYOUT_TV);
        } else {
            setContentView(LAYOUT_MOBILE);
        }
        Utils.FullScreenCall(this);

        preferenceHelper = new PreferenceHelper(this);
        appInfoModel = StandaloneHelper.ensureAppInfo(this);
        wordModels = GetSharedInfo.getWordModel(this);
        urlModelList = new ArrayList<AppInfoModel.UrlModel>(appInfoModel.getResult());

        Intent intent = getIntent();
        if (intent != null) {
            isHome = intent.getBooleanExtra("is_home", false);
        }

        initViews();
        setupRecycler();

        // Verifica atualizações (se endpoint estiver configurado)
        GithubUpdater.checkForUpdate(this, false);
    }

    private void initViews() {
        recyclerPlaylist = (LiveVerticalGridView) findViewById(ID_RECYCLER_PLAYLIST);
        progressBar = findViewById(ID_PROGRESS_BAR);

        // Oculta elementos do painel PHP antigo (QR code, MAC/Key)
        hideView(ID_WEBVIEW);
        hideView(ID_STR_MAC);
        hideView(ID_TXT_MAC);
        hideView(ID_STR_DEVICE_KEY);
        hideView(ID_TXT_DEVICE_KEY);
        hideView(ID_STR_LINK);
        hideView(ID_STR_TRIAL);

        View logoView = findViewById(ID_IMAGE_VIEW);
        if (logoView instanceof ImageView) {
            logoView.setVisibility(View.VISIBLE);
        }

        // Botões diretos de login/adição no painel direito
        View btnXtream = findViewById(ID_BTN_WEB_SITE);
        if (btnXtream instanceof Button) {
            btnXtream.setVisibility(View.VISIBLE);
            ((Button) btnXtream).setText("+ Xtream Codes");
            btnXtream.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openAddPlaylistDialog(-1, true);
                }
            });
        }

        View btnM3u = findViewById(ID_BTN_PAY);
        if (btnM3u instanceof Button) {
            btnM3u.setVisibility(View.VISIBLE);
            ((Button) btnM3u).setText("+ Link M3U");
            btnM3u.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openAddPlaylistDialog(-1, false);
                }
            });
        }

        View titleView = findViewById(ID_TXT_ADD);
        if (titleView instanceof TextView) {
            ((TextView) titleView).setText("Minhas Listas");
        }

        View notiTitle = findViewById(ID_NOTI_TITLE);
        if (notiTitle instanceof TextView) {
            ((TextView) notiTitle).setText("IBO Player Pro \u2014 Modo Local");
        }

        View notiContent = findViewById(ID_NOTI_CONTENT);
        if (notiContent instanceof TextView) {
            ((TextView) notiContent).setText("Toque em + Xtream Codes ou + Link M3U para adicionar e conectar ao seu servidor.");
        }

        if (LTVApp.instance != null) {
            LTVApp.instance.loadVersion();
        }
        View versionView = findViewById(ID_TXT_VERSION);
        if (versionView instanceof TextView) {
            String ver = (LTVApp.version_name != null) ? LTVApp.version_name : "4.8";
            ((TextView) versionView).setText("v" + ver);
        }
    }

    private void hideView(int id) {
        View v = findViewById(id);
        if (v != null) {
            v.setVisibility(View.GONE);
        }
    }

    private void setupRecycler() {
        playlistPosition = preferenceHelper.getSharedPreferencePlaylistPosition();
        if (playlistPosition < 0 || playlistPosition >= urlModelList.size()) {
            playlistPosition = 0;
        }

        if (GetSharedInfo.isTVDevice(this)) {
            recyclerPlaylist.setNumColumns(2);
            recyclerPlaylist.setPreserveFocusAfterLayout(true);
        } else {
            recyclerPlaylist.setLayoutManager(new GridLayoutManager(this, 2));
            recyclerPlaylist.setHasFixedSize(true);
        }

        portalAdapter = new PortalRecyclerAdapter(
                urlModelList,
                this,
                playlistPosition,
                new Function3<AppInfoModel.UrlModel, Integer, Boolean, Unit>() {
                    @Override
                    public Unit invoke(AppInfoModel.UrlModel model, Integer pos, Boolean isClicked) {
                        if (Boolean.TRUE.equals(isClicked)) {
                            int index = (pos != null) ? pos.intValue() : -1;
                            if (model == null) {
                                // Cartão "+ Add Playlist" abre por padrão em Xtream Codes (com aba M3U ao lado)
                                openAddPlaylistDialog(-1, true);
                            } else {
                                selectedModel = model;
                                openConnectMenuDialog(model, index);
                            }
                        }
                        return Unit.INSTANCE;
                    }
                }
        );
        recyclerPlaylist.setAdapter(portalAdapter);
        recyclerPlaylist.requestFocus();
    }

    private void refreshPlaylists() {
        appInfoModel = StandaloneHelper.ensureAppInfo(this);
        urlModelList = new ArrayList<AppInfoModel.UrlModel>(appInfoModel.getResult());
        if (playlistPosition >= urlModelList.size()) {
            playlistPosition = 0;
        }
        if (portalAdapter != null) {
            portalAdapter.setData(urlModelList);
        }
    }

    private void openAddPlaylistDialog(final int editPosition, boolean defaultXtream) {
        FragmentManager fm = getSupportFragmentManager();
        if (fm.findFragmentByTag("fragment_add") != null) {
            return;
        }
        addPlaylistDlgFragment = AddPlaylistDlgFragment.newInstance(
                this,
                editPosition,
                new AddPlaylistDlgFragment.SuccessAddedListener() {
                    @Override
                    public void onReload(int pos) {
                        onPlaylistSaved(editPosition);
                    }

                    @Override
                    public void onSkip() {
                        onPlaylistSaved(editPosition);
                    }
                }
        );
        addPlaylistDlgFragment.is_xc = defaultXtream;
        addPlaylistDlgFragment.show(fm, "fragment_add");
    }

    private void onPlaylistSaved(int editPosition) {
        dismissAddDialog();
        refreshPlaylists();
        if (urlModelList.size() > 0) {
            int targetIdx = (editPosition >= 0 && editPosition < urlModelList.size())
                    ? editPosition
                    : (urlModelList.size() - 1);
            AppInfoModel.UrlModel target = urlModelList.get(targetIdx);
            Toast.makeText(this, "Conectando a \"" + target.getName() + "\"...", Toast.LENGTH_SHORT).show();
            connectToPlaylist(target, targetIdx);
        }
    }

    private void dismissAddDialog() {
        try {
            if (addPlaylistDlgFragment != null) {
                addPlaylistDlgFragment.dismissAllowingStateLoss();
            }
        } catch (Exception ignored) {
        }
    }

    private void openConnectMenuDialog(final AppInfoModel.UrlModel model, final int pos) {
        FragmentManager fm = getSupportFragmentManager();
        if (fm.findFragmentByTag("fragment_connect") != null) {
            return;
        }
        connectDlgFragment = ConnectDlgFragment.newInstance(this, model.getName());
        connectDlgFragment.setSelectListener(new ConnectDlgFragment.SelectList() {
            @Override
            public void onSelect(int option) {
                if (option == 0) {
                    // Conectar
                    connectToPlaylist(model, pos);
                } else if (option == 1) {
                    // Editar
                    openAddPlaylistDialog(pos, true);
                } else if (option == 2) {
                    // Excluir
                    confirmDeletePlaylist(model, pos);
                }
            }
        });
        connectDlgFragment.show(fm, "fragment_connect");
    }

    private void connectToPlaylist(AppInfoModel.UrlModel model, int pos) {
        if (model == null) {
            return;
        }
        String url = StandaloneHelper.normalizePlaylistUrl(model.getUrl());
        if (url == null || url.trim().length() == 0) {
            Toast.makeText(this, "URL da lista inv\u00e1lida.", Toast.LENGTH_SHORT).show();
            return;
        }
        selectedModel = model;
        playlistPosition = pos;
        preferenceHelper.setSharedPreferencePlaylistPosition(pos);
        preferenceHelper.setSharedPreferenceLastPlaylistDate(0L);
        setStop(false);

        if (progressBar != null) {
            progressBar.setVisibility(View.VISIBLE);
        }

        if (url.contains("username=") && url.contains("password=")) {
            preferenceHelper.setSharedPreferenceISM3U(false);
            goToLogin(url, wordModels);
        } else if (GetSharedInfo.checkXUILink(url)) {
            preferenceHelper.setSharedPreferenceISM3U(false);
            goToXUILogin(url, wordModels);
        } else {
            preferenceHelper.setSharedPreferenceISM3U(true);
            reloadM3UData(url, wordModels);
        }
    }

    private void confirmDeletePlaylist(final AppInfoModel.UrlModel model, final int pos) {
        FragmentManager fm = getSupportFragmentManager();
        if (fm.findFragmentByTag("fragment_delete") != null) {
            return;
        }
        String title = wordModels.getDelete_playlist();
        if (title == null || title.length() == 0) title = "Excluir Lista";
        String desc = "Deseja remover a lista \"" + model.getName() + "\"?";
        String yes = wordModels.getStr_yes();
        if (yes == null || yes.length() == 0) yes = "Sim";
        String no = wordModels.getNo();
        if (no == null || no.length() == 0) no = "N\u00e3o";

        final ExitDlgFragment dlg = ExitDlgFragment.newInstance(title, desc, yes, no);
        dlg.setOkButtonClickListener(new ExitDlgFragment.OkButtonClickListener() {
            @Override
            public void onOkClick() {
                try {
                    dlg.dismissAllowingStateLoss();
                } catch (Exception ignored) {
                }
                deleteLocalPlaylist(pos);
            }

            @Override
            public void onCancelClick() {
            }
        });
        dlg.show(fm, "fragment_delete");
    }

    private void deleteLocalPlaylist(int pos) {
        if (pos < 0 || pos >= urlModelList.size()) {
            return;
        }
        urlModelList.remove(pos);
        appInfoModel.setResult(urlModelList);
        preferenceHelper.setSharedPreferenceAppInfo(appInfoModel);
        if (playlistPosition >= urlModelList.size()) {
            playlistPosition = 0;
            preferenceHelper.setSharedPreferencePlaylistPosition(0);
        }
        try {
            Utils.saveToFile(appInfoModel);
        } catch (Exception ignored) {
        }
        refreshPlaylists();
        Toast.makeText(this, "Lista removida.", Toast.LENGTH_SHORT).show();
    }

    @Override
    public void doNextTask(boolean success) {
        if (progressBar != null) {
            progressBar.setVisibility(View.GONE);
        }
        if (success) {
            preferenceHelper.setSharedPreferenceLastPlaylistDate(System.currentTimeMillis() / 1000L);
            preferenceHelper.setSharedPreferencePlaylistPosition(playlistPosition);
            Intent intent = new Intent(this, HomeActivity.class);
            startActivity(intent);
            finish();
        } else {
            showConnectionError();
        }
    }

    private void showConnectionError() {
        String msg = wordModels.getPlaylist_is_not_working();
        if (msg == null || msg.length() == 0) {
            msg = "N\u00e3o foi poss\u00edvel carregar a lista. Verifique a URL, usu\u00e1rio ou senha.";
        }
        Toast.makeText(this, msg, Toast.LENGTH_LONG).show();
        try {
            FragmentManager fm = getSupportFragmentManager();
            if (fm.findFragmentByTag("no_connection") != null) {
                return;
            }
            noConnectionDlgFragment = NoConnectionDlgFragment.newInstance(this, msg);
            noConnectionDlgFragment.setOnRetryClickListener(new NoConnectionDlgFragment.OnRetryClickListener() {
                @Override
                public void onRetryClick() {
                    if (selectedModel != null) {
                        connectToPlaylist(selectedModel, playlistPosition);
                    }
                }
            });
            noConnectionDlgFragment.show(fm, "no_connection");
        } catch (Exception ignored) {
        }
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        if (event.getAction() == KeyEvent.ACTION_DOWN && event.getKeyCode() == KeyEvent.KEYCODE_BACK) {
            if (progressBar != null && progressBar.getVisibility() == View.VISIBLE) {
                String msg = wordModels.getPlaylist_is_loading();
                if (msg == null || msg.length() == 0) msg = "Carregando lista...";
                Toast.makeText(this, msg, Toast.LENGTH_SHORT).show();
                return true;
            }
            if (isHome && urlModelList.size() > 0) {
                Intent intent = new Intent(this, HomeActivity.class);
                startActivity(intent);
                finish();
                return true;
            }
            showExitDialog();
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    private void showExitDialog() {
        try {
            FragmentManager fm = getSupportFragmentManager();
            if (fm.findFragmentByTag("fragment_exit") != null) {
                return;
            }
            String title = wordModels.getExit();
            if (title == null || title.length() == 0) title = "Sair";
            String desc = wordModels.getExit_description();
            if (desc == null || desc.length() == 0) desc = "Deseja sair do aplicativo?";
            String yes = wordModels.getStr_yes();
            if (yes == null || yes.length() == 0) yes = "Sim";
            String no = wordModels.getNo();
            if (no == null || no.length() == 0) no = "N\u00e3o";

            exitDlgFragment = ExitDlgFragment.newInstance(title, desc, yes, no);
            exitDlgFragment.setOkButtonClickListener(new ExitDlgFragment.OkButtonClickListener() {
                @Override
                public void onOkClick() {
                    finishAffinity();
                    Process.killProcess(Process.myPid());
                }

                @Override
                public void onCancelClick() {
                }
            });
            exitDlgFragment.show(fm, "fragment_exit");
        } catch (Exception ignored) {
            finish();
        }
    }
}
