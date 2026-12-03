.class Lcom/iboupdate/GithubUpdater$4$2;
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

.field final synthetic val$apkFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/iboupdate/GithubUpdater$4;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 423
    iput-object p1, p0, Lcom/iboupdate/GithubUpdater$4$2;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iput-object p2, p0, Lcom/iboupdate/GithubUpdater$4$2;->val$apkFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 426
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$2;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$progressDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/iboupdate/GithubUpdater;->access$700(Landroid/app/ProgressDialog;)V

    .line 427
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$2;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/iboupdate/GithubUpdater$4$2;->val$apkFile:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/iboupdate/GithubUpdater;->installApk(Landroid/app/Activity;Ljava/io/File;)V

    .line 428
    return-void
.end method
