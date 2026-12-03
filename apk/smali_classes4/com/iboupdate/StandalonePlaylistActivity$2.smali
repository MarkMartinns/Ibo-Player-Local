.class Lcom/iboupdate/StandalonePlaylistActivity$2;
.super Ljava/lang/Object;
.source "StandalonePlaylistActivity.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment$SuccessAddedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandalonePlaylistActivity;->openAddPlaylistDialog(I)V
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

    .line 207
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$2;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReload(I)V
    .locals 0

    .line 210
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$2;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-static {p1}, Lcom/iboupdate/StandalonePlaylistActivity;->access$200(Lcom/iboupdate/StandalonePlaylistActivity;)V

    .line 211
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$2;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-static {p1}, Lcom/iboupdate/StandalonePlaylistActivity;->access$300(Lcom/iboupdate/StandalonePlaylistActivity;)V

    .line 212
    return-void
.end method

.method public onSkip()V
    .locals 3

    .line 216
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$2;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-static {v0}, Lcom/iboupdate/StandalonePlaylistActivity;->access$200(Lcom/iboupdate/StandalonePlaylistActivity;)V

    .line 217
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$2;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-static {v0}, Lcom/iboupdate/StandalonePlaylistActivity;->access$300(Lcom/iboupdate/StandalonePlaylistActivity;)V

    .line 218
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$2;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    const-string v1, "Lista salva! Selecione-a para conectar."

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 222
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 223
    return-void
.end method
