.class Lcom/iboupdate/StandalonePlaylistActivity$6;
.super Ljava/lang/Object;
.source "StandalonePlaylistActivity.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/ExitDlgFragment$OkButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandalonePlaylistActivity;->showExitDialog()V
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

    .line 421
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelClick()V
    .locals 0

    .line 430
    return-void
.end method

.method public onOkClick()V
    .locals 1

    .line 424
    iget-object v0, p0, Lcom/iboupdate/StandalonePlaylistActivity$6;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-virtual {v0}, Lcom/iboupdate/StandalonePlaylistActivity;->finishAffinity()V

    .line 425
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 426
    return-void
.end method
