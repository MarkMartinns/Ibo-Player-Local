.class Lcom/iboupdate/StandalonePlaylistActivity$6;
.super Ljava/lang/Object;
.source "StandalonePlaylistActivity.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/ExitDlgFragment$OkButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandalonePlaylistActivity;->confirmDeletePlaylist(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/StandalonePlaylistActivity;

.field final synthetic val$dlg:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

.field final synthetic val$pos:I


# direct methods
.method constructor <init>(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 338
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iput-object p2, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->val$dlg:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

    iput p3, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->val$pos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelClick()V
    .locals 0

    .line 350
    return-void
.end method

.method public onOkClick()V
    .locals 2

    .line 342
    :try_start_0
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->val$dlg:Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;

    invoke-virtual {v0}, Lcom/flextv/livestore/dlgfragment/ExitDlgFragment;->dismissAllowingStateLoss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 344
    goto :goto_0

    .line 343
    :catch_0
    move-exception v0

    .line 345
    :goto_0
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget v1, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->val$pos:I

    invoke-static {v0, v1}, Lcom/iboupdate/StandalonePlaylistActivity;->access$500(Lcom/iboupdate/StandalonePlaylistActivity;I)V

    .line 346
    return-void
.end method
