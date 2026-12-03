.class Lcom/iboupdate/GithubUpdater$1$1;
.super Ljava/lang/Object;
.source "GithubUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/GithubUpdater$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/GithubUpdater$1;

.field final synthetic val$finalApkUrl:Ljava/lang/String;

.field final synthetic val$finalNotes:Ljava/lang/String;

.field final synthetic val$finalVersionName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/iboupdate/GithubUpdater$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/iboupdate/GithubUpdater$1$1;->this$0:Lcom/iboupdate/GithubUpdater$1;

    iput-object p2, p0, Lcom/iboupdate/GithubUpdater$1$1;->val$finalVersionName:Ljava/lang/String;

    iput-object p3, p0, Lcom/iboupdate/GithubUpdater$1$1;->val$finalNotes:Ljava/lang/String;

    iput-object p4, p0, Lcom/iboupdate/GithubUpdater$1$1;->val$finalApkUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 227
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$1$1;->this$0:Lcom/iboupdate/GithubUpdater$1;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-static {v0}, Lcom/iboupdate/GithubUpdater;->access$300(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 228
    return-void

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$1$1;->this$0:Lcom/iboupdate/GithubUpdater$1;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lcom/iboupdate/GithubUpdater$1$1;->val$finalVersionName:Ljava/lang/String;

    iget-object v2, p0, Lcom/iboupdate/GithubUpdater$1$1;->val$finalNotes:Ljava/lang/String;

    iget-object v3, p0, Lcom/iboupdate/GithubUpdater$1$1;->val$finalApkUrl:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/iboupdate/GithubUpdater;->access$400(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    return-void
.end method
