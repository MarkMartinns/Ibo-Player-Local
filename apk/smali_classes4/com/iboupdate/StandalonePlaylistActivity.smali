.class public Lcom/iboupdate/StandalonePlaylistActivity;
.super Lcom/flextv/livestore/apps/BaseActivity;
.source "StandalonePlaylistActivity.java"


# static fields
.field private static final ID_BTN_PAY:I = 0x7f0b0097

.field private static final ID_BTN_WEB_SITE:I = 0x7f0b00a6

.field private static final ID_IMAGE_VIEW:I = 0x7f0b0435

.field private static final ID_NOTI_CONTENT:I = 0x7f0b02bc

.field private static final ID_NOTI_TITLE:I = 0x7f0b02bd

.field private static final ID_PROGRESS_BAR:I = 0x7f0b02e2

.field private static final ID_RECYCLER_PLAYLIST:I = 0x7f0b02f1

.field private static final ID_STR_DEVICE_KEY:I = 0x7f0b035e

.field private static final ID_STR_LINK:I = 0x7f0b0364

.field private static final ID_STR_MAC:I = 0x7f0b0368

.field private static final ID_STR_TRIAL:I = 0x7f0b0375

.field private static final ID_TXT_ADD:I = 0x7f0b03b7

.field private static final ID_TXT_DEVICE_KEY:I = 0x7f0b03cc

.field private static final ID_TXT_MAC:I = 0x7f0b03df

.field private static final ID_TXT_VERSION:I = 0x7f0b0402

.field private static final ID_WEBVIEW:I = 0x7f0b0501

.field private static final LAYOUT_MOBILE:I = 0x7f0e0021

.field private static final LAYOUT_TV:I = 0x7f0e0020


# instance fields
.field public addPlaylistDlgFragment:Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

.field public appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

.field public connectDlgFragment:Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;

.field public exitDlgFragment:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

.field public isHome:Z

.field public noConnectionDlgFragment:Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;

.field public playlistPosition:I

.field public portalAdapter:Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;

.field public preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

.field public progressBar:Landroid/view/View;

.field public recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

.field public selectedModel:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

.field public urlModelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/flextv/livestore/models/AppInfoModel$UrlModel;",
            ">;"
        }
    .end annotation
.end field

.field public wordModels:Lcom/flextv/livestore/models/WordModels;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/flextv/livestore/apps/BaseActivity;-><init>()V

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    .line 68
    const/4 v0, 0x0

    iput v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    .line 69
    iput-boolean v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->isHome:Z

    return-void
.end method

.method static synthetic access$000(Lcom/iboupdate/StandalonePlaylistActivity;IZ)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/iboupdate/StandalonePlaylistActivity;->openAddPlaylistDialog(IZ)V

    return-void
.end method

.method static synthetic access$100(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/iboupdate/StandalonePlaylistActivity;->openConnectMenuDialog(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    return-void
.end method

.method static synthetic access$200(Lcom/iboupdate/StandalonePlaylistActivity;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->onPlaylistSaved(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/iboupdate/StandalonePlaylistActivity;->connectToPlaylist(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    return-void
.end method

.method static synthetic access$400(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/iboupdate/StandalonePlaylistActivity;->confirmDeletePlaylist(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    return-void
.end method

.method static synthetic access$500(Lcom/iboupdate/StandalonePlaylistActivity;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->deleteLocalPlaylist(I)V

    return-void
.end method

.method private confirmDeletePlaylist(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 6

    .line 325
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 326
    const-string v1, "fragment_delete"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 327
    return-void

    .line 329
    :cond_0
    iget-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v2}, Lcom/flextv/livestore/models/WordModels;->getDelete_playlist()Ljava/lang/String;

    move-result-object v2

    .line 330
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    const-string v2, "Excluir Lista"

    .line 331
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Deseja remover a lista \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/flextv/livestore/models/AppInfoModel$UrlModel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\"?"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 332
    iget-object v3, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v3}, Lcom/flextv/livestore/models/WordModels;->getStr_yes()Ljava/lang/String;

    move-result-object v3

    .line 333
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4

    :cond_3
    const-string v3, "Sim"

    .line 334
    :cond_4
    iget-object v4, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v4}, Lcom/flextv/livestore/models/WordModels;->getNo()Ljava/lang/String;

    move-result-object v4

    .line 335
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6

    :cond_5
    const-string v4, "N\u00e3o"

    .line 337
    :cond_6
    invoke-static {v2, p1, v3, v4}, Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;->newInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

    move-result-object p1

    .line 338
    new-instance v2, Lcom/iboupdate/StandalonePlaylistActivity$6;

    invoke-direct {v2, p0, p1, p2}, Lcom/iboupdate/StandalonePlaylistActivity$6;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;I)V

    invoke-virtual {p1, v2}, Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;->setOkButtonClickListener(Lcom/flextv/livestore/dlgfragment/ExitDlgFragment$OkButtonClickListener;)V

    .line 352
    invoke-virtual {p1, v0, v1}, Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 353
    return-void
.end method

.method private connectToPlaylist(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 4

    .line 294
    if-nez p1, :cond_0

    .line 295
    return-void

    .line 297
    :cond_0
    invoke-virtual {p1}, Lcom/flextv/livestore/models/AppInfoModel$UrlModel;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/iboupdate/StandaloneHelper;->normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 298
    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 302
    :cond_1
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->selectedModel:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    .line 303
    iput p2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    .line 304
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-virtual {p1, p2}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferencePlaylistPosition(I)V

    .line 305
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v2, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceLastPlaylistDate(J)V

    .line 306
    invoke-virtual {p0, v1}, Lcom/iboupdate/StandalonePlaylistActivity;->setStop(Z)V

    .line 308
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->progressBar:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 309
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->progressBar:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 312
    :cond_2
    const-string p1, "username="

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "password="

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 313
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-virtual {p1, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceISM3U(Z)V

    .line 314
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {p0, v0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->goToLogin(Ljava/lang/String;Lcom/flextv/livestore/models/WordModels;)V

    goto :goto_0

    .line 315
    :cond_3
    invoke-static {v0}, Lcom/flextv/livestore/helper/GetSharedInfo;->checkXUILink(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 316
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-virtual {p1, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceISM3U(Z)V

    .line 317
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {p0, v0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->goToXUILogin(Ljava/lang/String;Lcom/flextv/livestore/models/WordModels;)V

    goto :goto_0

    .line 319
    :cond_4
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceISM3U(Z)V

    .line 320
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {p0, v0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->reloadM3UData(Ljava/lang/String;Lcom/flextv/livestore/models/WordModels;)V

    .line 322
    :goto_0
    return-void

    .line 299
    :cond_5
    :goto_1
    const-string p1, "URL da lista inv\u00e1lida."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 300
    return-void
.end method

.method private deleteLocalPlaylist(I)V
    .locals 2

    .line 356
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 359
    :cond_0
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 360
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/flextv/livestore/models/AppInfoModel;->setResult(Ljava/util/List;)V

    .line 361
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {p1, v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V

    .line 362
    iget p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt p1, v0, :cond_1

    .line 363
    iput v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    .line 364
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-virtual {p1, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferencePlaylistPosition(I)V

    .line 367
    :cond_1
    :try_start_0
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-static {p1}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 369
    goto :goto_0

    .line 368
    :catch_0
    move-exception p1

    .line 370
    :goto_0
    invoke-direct {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->refreshPlaylists()V

    .line 371
    const-string p1, "Lista removida."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 372
    return-void

    .line 357
    :cond_2
    :goto_1
    return-void
.end method

.method private dismissAddDialog()V
    .locals 1

    .line 262
    :try_start_0
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->addPlaylistDlgFragment:Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

    if-eqz v0, :cond_0

    .line 263
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->addPlaylistDlgFragment:Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

    invoke-virtual {v0}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->dismissAllowingStateLoss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 266
    :cond_0
    goto :goto_0

    .line 265
    :catch_0
    move-exception v0

    .line 267
    :goto_0
    return-void
.end method

.method private hideView(I)V
    .locals 1

    .line 167
    invoke-virtual {p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 168
    if-eqz p1, :cond_0

    .line 169
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 171
    :cond_0
    return-void
.end method

.method private initViews()V
    .locals 4

    .line 99
    const v0, 0x7f0b02f1

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/flextv/livestore/view/LiveVerticalGridView;

    iput-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

    .line 100
    const v0, 0x7f0b02e2

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->progressBar:Landroid/view/View;

    .line 103
    const v0, 0x7f0b0501

    invoke-direct {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->hideView(I)V

    .line 104
    const v0, 0x7f0b0368

    invoke-direct {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->hideView(I)V

    .line 105
    const v0, 0x7f0b03df

    invoke-direct {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->hideView(I)V

    .line 106
    const v0, 0x7f0b035e

    invoke-direct {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->hideView(I)V

    .line 107
    const v0, 0x7f0b03cc

    invoke-direct {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->hideView(I)V

    .line 108
    const v0, 0x7f0b0364

    invoke-direct {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->hideView(I)V

    .line 109
    const v0, 0x7f0b0375

    invoke-direct {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->hideView(I)V

    .line 111
    const v0, 0x7f0b0435

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 112
    instance-of v1, v0, Landroid/widget/ImageView;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 113
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 117
    :cond_0
    const v0, 0x7f0b00a6

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 118
    instance-of v1, v0, Landroid/widget/Button;

    if-eqz v1, :cond_1

    .line 119
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 120
    move-object v1, v0

    check-cast v1, Landroid/widget/Button;

    const-string v3, "+ Xtream Codes"

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 121
    new-instance v1, Lcom/iboupdate/StandalonePlaylistActivity$1;

    invoke-direct {v1, p0}, Lcom/iboupdate/StandalonePlaylistActivity$1;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    :cond_1
    const v0, 0x7f0b0097

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 130
    instance-of v1, v0, Landroid/widget/Button;

    if-eqz v1, :cond_2

    .line 131
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 132
    move-object v1, v0

    check-cast v1, Landroid/widget/Button;

    const-string v2, "+ Link M3U"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 133
    new-instance v1, Lcom/iboupdate/StandalonePlaylistActivity$2;

    invoke-direct {v1, p0}, Lcom/iboupdate/StandalonePlaylistActivity$2;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    :cond_2
    const v0, 0x7f0b03b7

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 142
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 143
    check-cast v0, Landroid/widget/TextView;

    const-string v1, "Minhas Listas"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    :cond_3
    const v0, 0x7f0b02bd

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 147
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 148
    check-cast v0, Landroid/widget/TextView;

    const-string v1, "IBO Player Pro \u2014 Modo Local"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    :cond_4
    const v0, 0x7f0b02bc

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 152
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_5

    .line 153
    check-cast v0, Landroid/widget/TextView;

    const-string v1, "Toque em + Xtream Codes ou + Link M3U para adicionar e conectar ao seu servidor."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    :cond_5
    sget-object v0, Lcom/flextv/livestore/apps/LTVApp;->instance:Lcom/flextv/livestore/apps/LTVApp;

    if-eqz v0, :cond_6

    .line 157
    sget-object v0, Lcom/flextv/livestore/apps/LTVApp;->instance:Lcom/flextv/livestore/apps/LTVApp;

    invoke-virtual {v0}, Lcom/flextv/livestore/apps/LTVApp;->loadVersion()V

    .line 159
    :cond_6
    const v0, 0x7f0b0402

    invoke-virtual {p0, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 160
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_8

    .line 161
    sget-object v1, Lcom/flextv/livestore/apps/LTVApp;->version_name:Ljava/lang/String;

    if-eqz v1, :cond_7

    sget-object v1, Lcom/flextv/livestore/apps/LTVApp;->version_name:Ljava/lang/String;

    goto :goto_0

    :cond_7
    const-string v1, "4.7"

    .line 162
    :goto_0
    check-cast v0, Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "v"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    :cond_8
    return-void
.end method

.method private onPlaylistSaved(I)V
    .locals 3

    .line 248
    invoke-direct {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->dismissAddDialog()V

    .line 249
    invoke-direct {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->refreshPlaylists()V

    .line 250
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 251
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 252
    goto :goto_0

    .line 253
    :cond_0
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 254
    :goto_0
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    .line 255
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Conectando a \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/flextv/livestore/models/AppInfoModel$UrlModel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 256
    invoke-direct {p0, v0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->connectToPlaylist(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    .line 258
    :cond_1
    return-void
.end method

.method private openAddPlaylistDialog(IZ)V
    .locals 3

    .line 224
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 225
    const-string v1, "fragment_add"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 226
    return-void

    .line 228
    :cond_0
    new-instance v2, Lcom/iboupdate/StandalonePlaylistActivity$4;

    invoke-direct {v2, p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity$4;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;I)V

    invoke-static {p0, p1, v2}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->newInstance(Landroid/content/Context;ILcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment$SuccessAddedListener;)Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

    move-result-object p1

    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->addPlaylistDlgFragment:Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

    .line 243
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->addPlaylistDlgFragment:Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

    iput-boolean p2, p1, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    .line 244
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->addPlaylistDlgFragment:Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

    invoke-virtual {p1, v0, v1}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 245
    return-void
.end method

.method private openConnectMenuDialog(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 4

    .line 270
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 271
    const-string v1, "fragment_connect"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 272
    return-void

    .line 274
    :cond_0
    invoke-virtual {p1}, Lcom/flextv/livestore/models/AppInfoModel$UrlModel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;->newInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;

    move-result-object v2

    iput-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->connectDlgFragment:Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;

    .line 275
    iget-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->connectDlgFragment:Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;

    new-instance v3, Lcom/iboupdate/StandalonePlaylistActivity$5;

    invoke-direct {v3, p0, p1, p2}, Lcom/iboupdate/StandalonePlaylistActivity$5;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    invoke-virtual {v2, v3}, Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;->setSelectListener(Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment$SelectList;)V

    .line 290
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->connectDlgFragment:Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;

    invoke-virtual {p1, v0, v1}, Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 291
    return-void
.end method

.method private refreshPlaylists()V
    .locals 2

    .line 213
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v0

    iput-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getResult()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    .line 215
    iget v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 216
    const/4 v0, 0x0

    iput v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->portalAdapter:Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;

    if-eqz v0, :cond_1

    .line 219
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->portalAdapter:Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;->setData(Ljava/util/List;)V

    .line 221
    :cond_1
    return-void
.end method

.method private setupRecycler()V
    .locals 4

    .line 174
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferencePlaylistPosition()I

    move-result v0

    iput v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    .line 175
    iget v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 176
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    .line 179
    :cond_1
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->isTVDevice(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz v0, :cond_2

    .line 180
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

    invoke-virtual {v0, v2}, Lcom/flextv/livestore/view/LiveVerticalGridView;->setNumColumns(I)V

    .line 181
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

    invoke-virtual {v0, v1}, Lcom/flextv/livestore/view/LiveVerticalGridView;->setPreserveFocusAfterLayout(Z)V

    goto :goto_0

    .line 183
    :cond_2
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

    new-instance v3, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {v3, p0, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v3}, Lcom/flextv/livestore/view/LiveVerticalGridView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 184
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

    invoke-virtual {v0, v1}, Lcom/flextv/livestore/view/LiveVerticalGridView;->setHasFixedSize(Z)V

    .line 187
    :goto_0
    new-instance v0, Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    iget v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    new-instance v3, Lcom/iboupdate/StandalonePlaylistActivity$3;

    invoke-direct {v3, p0}, Lcom/iboupdate/StandalonePlaylistActivity$3;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;)V

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;-><init>(Ljava/util/List;Landroid/content/Context;ILkotlin/jvm/functions/Function3;)V

    iput-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->portalAdapter:Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;

    .line 208
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->portalAdapter:Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;

    invoke-virtual {v0, v1}, Lcom/flextv/livestore/view/LiveVerticalGridView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 209
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->recyclerPlaylist:Lcom/flextv/livestore/view/LiveVerticalGridView;

    invoke-virtual {v0}, Lcom/flextv/livestore/view/LiveVerticalGridView;->requestFocus()Z

    .line 210
    return-void
.end method

.method private showConnectionError()V
    .locals 4

    .line 391
    const-string v0, "no_connection"

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v1}, Lcom/flextv/livestore/models/WordModels;->getPlaylist_is_not_working()Ljava/lang/String;

    move-result-object v1

    .line 392
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    .line 393
    :cond_0
    const-string v1, "N\u00e3o foi poss\u00edvel carregar a lista. Verifique a URL, usu\u00e1rio ou senha."

    .line 395
    :cond_1
    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 397
    :try_start_0
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    .line 398
    invoke-virtual {v2, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 399
    return-void

    .line 401
    :cond_2
    invoke-static {p0, v1}, Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;->newInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;

    move-result-object v1

    iput-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->noConnectionDlgFragment:Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;

    .line 402
    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->noConnectionDlgFragment:Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;

    new-instance v3, Lcom/iboupdate/StandalonePlaylistActivity$7;

    invoke-direct {v3, p0}, Lcom/iboupdate/StandalonePlaylistActivity$7;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;)V

    invoke-virtual {v1, v3}, Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;->setOnRetryClickListener(Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment$OnRetryClickListener;)V

    .line 410
    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->noConnectionDlgFragment:Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;

    invoke-virtual {v1, v2, v0}, Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 412
    goto :goto_0

    .line 411
    :catch_0
    move-exception v0

    .line 413
    :goto_0
    return-void
.end method

.method private showExitDialog()V
    .locals 7

    .line 438
    const-string v0, "fragment_exit"

    :try_start_0
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    .line 439
    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 440
    return-void

    .line 442
    :cond_0
    iget-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v2}, Lcom/flextv/livestore/models/WordModels;->getExit()Ljava/lang/String;

    move-result-object v2

    .line 443
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    const-string v2, "Sair"

    .line 444
    :cond_2
    iget-object v3, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v3}, Lcom/flextv/livestore/models/WordModels;->getExit_description()Ljava/lang/String;

    move-result-object v3

    .line 445
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4

    :cond_3
    const-string v3, "Deseja sair do aplicativo?"

    .line 446
    :cond_4
    iget-object v4, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v4}, Lcom/flextv/livestore/models/WordModels;->getStr_yes()Ljava/lang/String;

    move-result-object v4

    .line 447
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6

    :cond_5
    const-string v4, "Sim"

    .line 448
    :cond_6
    iget-object v5, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {v5}, Lcom/flextv/livestore/models/WordModels;->getNo()Ljava/lang/String;

    move-result-object v5

    .line 449
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_8

    :cond_7
    const-string v5, "N\u00e3o"

    .line 451
    :cond_8
    invoke-static {v2, v3, v4, v5}, Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;->newInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

    move-result-object v2

    iput-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->exitDlgFragment:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

    .line 452
    iget-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->exitDlgFragment:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

    new-instance v3, Lcom/iboupdate/StandalonePlaylistActivity$8;

    invoke-direct {v3, p0}, Lcom/iboupdate/StandalonePlaylistActivity$8;-><init>(Lcom/iboupdate/StandalonePlaylistActivity;)V

    invoke-virtual {v2, v3}, Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;->setOkButtonClickListener(Lcom/flextv/livestore/dlgfragment/ExitDlgFragment$OkButtonClickListener;)V

    .line 463
    iget-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity;->exitDlgFragment:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

    invoke-virtual {v2, v1, v0}, Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 466
    goto :goto_0

    .line 464
    :catch_0
    move-exception v0

    .line 465
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->finish()V

    .line 467
    :goto_0
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 417
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 418
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->progressBar:Landroid/view/View;

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->progressBar:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    .line 419
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/WordModels;->getPlaylist_is_loading()Ljava/lang/String;

    move-result-object p1

    .line 420
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const-string p1, "Carregando lista..."

    .line 421
    :cond_1
    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 422
    return v0

    .line 424
    :cond_2
    iget-boolean p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->isHome:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 425
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/flextv/livestore/activities/HomeActivity;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 426
    invoke-virtual {p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->startActivity(Landroid/content/Intent;)V

    .line 427
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->finish()V

    .line 428
    return v0

    .line 430
    :cond_3
    invoke-direct {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->showExitDialog()V

    .line 431
    return v0

    .line 433
    :cond_4
    invoke-super {p0, p1}, Lcom/flextv/livestore/apps/BaseActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public doNextTask(Z)V
    .locals 4

    .line 376
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->progressBar:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->progressBar:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 379
    :cond_0
    if-eqz p1, :cond_1

    .line 380
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceLastPlaylistDate(J)V

    .line 381
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    iget v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    invoke-virtual {p1, v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferencePlaylistPosition(I)V

    .line 382
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/flextv/livestore/activities/HomeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 383
    invoke-virtual {p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->startActivity(Landroid/content/Intent;)V

    .line 384
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->finish()V

    .line 385
    goto :goto_0

    .line 386
    :cond_1
    invoke-direct {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->showConnectionError()V

    .line 388
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 73
    invoke-super {p0, p1}, Lcom/flextv/livestore/apps/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 74
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->isTVDevice(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 75
    const p1, 0x7f0e0020

    invoke-virtual {p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->setContentView(I)V

    goto :goto_0

    .line 77
    :cond_0
    const p1, 0x7f0e0021

    invoke-virtual {p0, p1}, Lcom/iboupdate/StandalonePlaylistActivity;->setContentView(I)V

    .line 79
    :goto_0
    invoke-static {p0}, Lcom/flextv/livestore/utils/Utils;->FullScreenCall(Landroid/app/Activity;)V

    .line 81
    new-instance p1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    .line 82
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object p1

    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    .line 83
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->getWordModel(Landroid/content/Context;)Lcom/flextv/livestore/models/WordModels;

    move-result-object p1

    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->wordModels:Lcom/flextv/livestore/models/WordModels;

    .line 84
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0}, Lcom/flextv/livestore/models/AppInfoModel;->getResult()Ljava/util/List;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->urlModelList:Ljava/util/List;

    .line 86
    invoke-virtual {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 87
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 88
    const-string v1, "is_home"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/iboupdate/StandalonePlaylistActivity;->isHome:Z

    .line 91
    :cond_1
    invoke-direct {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->initViews()V

    .line 92
    invoke-direct {p0}, Lcom/iboupdate/StandalonePlaylistActivity;->setupRecycler()V

    .line 95
    invoke-static {p0, v0}, Lcom/iboupdate/GithubUpdater;->checkForUpdate(Landroidx/fragment/app/FragmentActivity;Z)V

    .line 96
    return-void
.end method
