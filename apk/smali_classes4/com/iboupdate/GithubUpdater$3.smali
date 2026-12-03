.class Lcom/iboupdate/GithubUpdater$3;
.super Ljava/lang/Object;
.source "GithubUpdater.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/UpdateDlgFragment$UpdateAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/GithubUpdater;->showUpdateDialog(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$apkUrl:Ljava/lang/String;

.field final synthetic val$dlg:Lcom/flextv/livestore/dlgfragment/UpdateDlgFragment;


# direct methods
.method constructor <init>(Landroidx/fragment/app/FragmentActivity;Lcom/flextv/livestore/dlgfragment/UpdateDlgFragment;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 293
    iput-object p1, p0, Lcom/iboupdate/GithubUpdater$3;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iput-object p2, p0, Lcom/iboupdate/GithubUpdater$3;->val$dlg:Lcom/flextv/livestore/dlgfragment/UpdateDlgFragment;

    iput-object p3, p0, Lcom/iboupdate/GithubUpdater$3;->val$apkUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUpdateAvailable()V
    .locals 4

    .line 296
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$3;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0

    if-nez v0, :cond_0

    .line 297
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$3;->val$activity:Landroidx/fragment/app/FragmentActivity;

    const-string v1, "Ative \'Permitir desta fonte\' e clique em Atualizar novamente."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 301
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 303
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/iboupdate/GithubUpdater$3;->val$activity:Landroidx/fragment/app/FragmentActivity;

    .line 305
    invoke-virtual {v3}, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 307
    iget-object v1, p0, Lcom/iboupdate/GithubUpdater$3;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 308
    return-void

    .line 309
    :catch_0
    move-exception v0

    .line 313
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$3;->val$dlg:Lcom/flextv/livestore/dlgfragment/UpdateDlgFragment;

    invoke-virtual {v0}, Lcom/flextv/livestore/dlgfragment/UpdateDlgFragment;->dismissAllowingStateLoss()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 315
    goto :goto_0

    .line 314
    :catch_1
    move-exception v0

    .line 316
    :goto_0
    iget-object v0, p0, Lcom/iboupdate/GithubUpdater$3;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lcom/iboupdate/GithubUpdater$3;->val$apkUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/iboupdate/GithubUpdater;->downloadAndInstall(Landroid/app/Activity;Ljava/lang/String;)V

    .line 317
    return-void
.end method
