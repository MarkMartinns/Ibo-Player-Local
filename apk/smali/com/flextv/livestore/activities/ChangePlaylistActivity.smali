.class public Lcom/flextv/livestore/activities/ChangePlaylistActivity;
.super Lcom/flextv/livestore/apps/BaseActivity;
.source "ChangePlaylistActivity.java"

# interfaces
.implements Lcom/flextv/livestore/remote/GetDataRequest$OnGetResponseListener;


# instance fields
.field public addPlaylistDlgFragment:Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;

.field public appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

.field public btn_pay:Landroid/widget/Button;

.field public btn_web_site:Landroid/widget/Button;

.field public connectDlgFragment:Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;

.field public exitDlgFragment:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

.field public expire_format:Ljava/text/SimpleDateFormat;

.field public expired_mils:J

.field public focused_position:I

.field public image_qr:Landroid/webkit/WebView;

.field public is_home:Z

.field public noConnectionDlgFragment:Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment;

.field public notiContent:Landroid/widget/TextView;

.field public notiTitle:Landroid/widget/TextView;

.field public playlist_position:I

.field public portalAdapter:Lcom/flextv/livestore/adapter/PortalRecyclerAdapter;

.field public preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

.field public progress_bar:Lpl/droidsonroids/gif/GifImageView;

.field public recycler_playlist:Lcom/flextv/livestore/view/LiveVerticalGridView;

.field public selectedModel:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

.field public str_device_key:Landroid/widget/TextView;

.field public str_link:Landroid/widget/TextView;

.field public str_mac_address:Landroid/widget/TextView;

.field public str_mac_trial:Landroid/widget/TextView;

.field public str_scan_code:Landroid/widget/TextView;

.field public str_trial:Landroid/widget/TextView;

.field public str_upload:Landroid/widget/TextView;

.field public txt_description:Landroid/widget/TextView;

.field public txt_device_key:Landroid/widget/TextView;

.field public txt_mac_address:Landroid/widget/TextView;

.field public txt_version:Landroid/widget/TextView;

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
.method public static synthetic $r8$lambda$1q4iYGnGxDZRvCW6TPdJq45qclo(Lcom/flextv/livestore/activities/ChangePlaylistActivity;ILcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flextv/livestore/activities/ChangePlaylistActivity;->lambda$showConnectDlgFragment$1(ILcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    return-void
.end method

.method public static native synthetic $r8$lambda$JOtS7caYizPzHKKFai-aAosdBbc(Lcom/flextv/livestore/activities/ChangePlaylistActivity;Landroid/view/View;)V
.end method

.method public static synthetic $r8$lambda$XC-dUZZKq-s_m-7s7472HM40lW8(Lcom/flextv/livestore/activities/ChangePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flextv/livestore/activities/ChangePlaylistActivity;->lambda$onCreate$0(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static native synthetic $r8$lambda$kduY8luUhxx8n5Av10Ea7A3mmEE(Lcom/flextv/livestore/activities/ChangePlaylistActivity;)V
.end method

.method public native constructor <init>()V
.end method

.method public static native synthetic access$000(Lcom/flextv/livestore/activities/ChangePlaylistActivity;)V
.end method

.method private native changePlaylistView()V
.end method

.method private native checkDescription()V
.end method

.method private native deletePlaylist(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;)V
.end method

.method private native initView()V
.end method

.method private native synthetic lambda$initView$3(Landroid/view/View;)V
.end method

.method private native synthetic lambda$onCreate$0(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;
.end method

.method private native synthetic lambda$showConnectDlgFragment$1(ILcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
.end method

.method private native synthetic lambda$showNoConnectionDlgFragment$2()V
.end method

.method private native loadingData(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;)V
.end method

.method private native showAddPlaylistDlgFragment(I)V
.end method

.method private native showConnectDlgFragment(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
.end method

.method private native showExitDlgFragment()V
.end method

.method private native showNoConnectionDlgFragment()V
.end method


# virtual methods
.method public native OnGetResponseResult(Lorg/json/JSONObject;I)V
.end method

.method public native dispatchKeyEvent(Landroid/view/KeyEvent;)Z
.end method

.method public final native doNextTask(Z)V
.end method

.method public final native onCreate(Landroid/os/Bundle;)V
.end method
