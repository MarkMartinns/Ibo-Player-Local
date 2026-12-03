.class Lcom/iboupdate/StandalonePlaylistActivity$3;
.super Ljava/lang/Object;
.source "StandalonePlaylistActivity.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment$SelectList;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandalonePlaylistActivity;->openConnectMenuDialog(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/StandalonePlaylistActivity;

.field final synthetic val$model:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

.field final synthetic val$pos:I


# direct methods
.method constructor <init>(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 244
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iput-object p2, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->val$model:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    iput p3, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->val$pos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelect(I)V
    .locals 2

    .line 247
    if-nez p1, :cond_0

    .line 249
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->val$model:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    iget v1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->val$pos:I

    invoke-static {p1, v0, v1}, Lcom/iboupdate/StandalonePlaylistActivity;->access$400(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    goto :goto_0

    .line 250
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 252
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->val$pos:I

    invoke-static {p1, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->access$000(Lcom/iboupdate/StandalonePlaylistActivity;I)V

    goto :goto_0

    .line 253
    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 255
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->val$model:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    iget v1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->val$pos:I

    invoke-static {p1, v0, v1}, Lcom/iboupdate/StandalonePlaylistActivity;->access$500(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    .line 257
    :cond_2
    :goto_0
    return-void
.end method
