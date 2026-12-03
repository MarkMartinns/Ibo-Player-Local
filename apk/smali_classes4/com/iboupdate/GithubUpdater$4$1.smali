.class Lcom/iboupdate/GithubUpdater$4$1;
.super Ljava/lang/Object;
.source "GithubUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/GithubUpdater$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/GithubUpdater$4;

.field final synthetic val$pct:I


# direct methods
.method constructor <init>(Lcom/iboupdate/GithubUpdater$4;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 397
    iput-object p1, p0, Lcom/iboupdate/GithubUpdater$4$1;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iput p2, p0, Lcom/iboupdate/GithubUpdater$4$1;->val$pct:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 400
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$1;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$progressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 401
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$1;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$progressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 402
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$1;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$progressDialog:Landroid/app/ProgressDialog;

    iget v1, p0, Lcom/iboupdate/GithubUpdater$4$1;->val$pct:I

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 404
    :cond_0
    return-void
.end method
