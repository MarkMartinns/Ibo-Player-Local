.class Lcom/iboupdate/StandalonePlaylistActivity$5;
.super Ljava/lang/Object;
.source "StandalonePlaylistActivity.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/NoConnectionDlgFragment$OnRetryClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandalonePlaylistActivity;->showConnectionError()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/StandalonePlaylistActivity;


# direct methods
.method constructor <init>(Lcom/iboupdate/StandalonePlaylistActivity;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$5;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRetryClick()V
    .locals 3

    .line 374
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$5;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget-object v0, v0, Lcom/iboupdate/StandalonePlaylistActivity;->selectedModel:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    if-eqz v0, :cond_0

    .line 375
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$5;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget-object v1, p0, Lcom/iboupdate/StandalonePlaylistActivity$5;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget-object v1, v1, Lcom/iboupdate/StandalonePlaylistActivity;->selectedModel:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    iget-object v2, p0, Lcom/iboupdate/StandalonePlaylistActivity$5;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget v2, v2, Lcom/iboupdate/StandalonePlaylistActivity;->playlistPosition:I

    invoke-static {v0, v1, v2}, Lcom/iboupdate/StandalonePlaylistActivity;->access$400(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    .line 377
    :cond_0
    return-void
.end method
