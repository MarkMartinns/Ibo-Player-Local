.class Lcom/iboupdate/StandalonePlaylistActivity$4;
.super Ljava/lang/Object;
.source "StandalonePlaylistActivity.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment$SuccessAddedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandalonePlaylistActivity;->openAddPlaylistDialog(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/StandalonePlaylistActivity;

.field final synthetic val$editPosition:I


# direct methods
.method constructor <init>(Lcom/iboupdate/StandalonePlaylistActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 231
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$4;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iput p2, p0, Lcom/iboupdate/StandalonePlaylistActivity$4;->val$editPosition:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReload(I)V
    .locals 1

    .line 234
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$4;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$4;->val$editPosition:I

    invoke-static {p1, v0}, Lcom/iboupdate/StandalonePlaylistActivity;->access$200(Lcom/iboupdate/StandalonePlaylistActivity;I)V

    .line 235
    return-void
.end method

.method public onSkip()V
    .locals 2

    .line 239
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$4;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iget v1, p0, Lcom/iboupdate/StandalonePlaylistActivity$4;->val$editPosition:I

    invoke-static {v0, v1}, Lcom/iboupdate/StandalonePlaylistActivity;->access$200(Lcom/iboupdate/StandalonePlaylistActivity;I)V

    .line 240
    return-void
.end method
