.class Lcom/iboupdate/GithubUpdater$4$3;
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

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/iboupdate/GithubUpdater$4;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 432
    iput-object p1, p0, Lcom/iboupdate/GithubUpdater$4$3;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iput-object p2, p0, Lcom/iboupdate/GithubUpdater$4$3;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 435
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$3;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$progressDialog:Landroid/app/ProgressDialog;

    invoke-static {v0}, Lcom/iboupdate/GithubUpdater;->access$700(Landroid/app/ProgressDialog;)V

    .line 436
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$3;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/iboupdate/GithubUpdater;->access$300(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 437
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$4$3;->this$0:Lcom/iboupdate/GithubUpdater$4;

    iget-object v0, v0, Lcom/iboupdate/GithubUpdater$4;->val$activity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Erro ao baixar atualiza\u00e7\u00e3o: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/iboupdate/GithubUpdater$4$3;->val$e:Ljava/lang/Exception;

    .line 439
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 437
    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 441
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 443
    :cond_0
    return-void
.end method
