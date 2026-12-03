.class Lcom/iboupdate/StandaloneHelper$1;
.super Ljava/lang/Object;
.source "StandaloneHelper.java"

# interfaces
.implements Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment$ItemPositionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandaloneHelper;->showThemePicker(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;


# direct methods
.method constructor <init>(Lcom/flextv/livestore/models/AppInfoModel;Landroidx/fragment/app/FragmentActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 239
    iput-object p1, p0, Lcom/iboupdate/StandaloneHelper$1;->val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;

    iput-object p2, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemPosition(I)V
    .locals 3

    .line 242
    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 243
    iget-object v0, p0, Lcom/iboupdate/StandaloneHelper$1;->val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0, p1}, Lcom/flextv/livestore/models/AppInfoModel;->setTheme(Ljava/lang/String;)V

    .line 244
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    iget-object v1, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 245
    iget-object v1, p0, Lcom/iboupdate/StandaloneHelper$1;->val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V

    .line 247
    :try_start_0
    iget-object v0, p0, Lcom/iboupdate/StandaloneHelper$1;->val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-static {v0}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 249
    goto :goto_0

    .line 248
    :catch_0
    move-exception v0

    .line 250
    :goto_0
    iget-object v0, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tema "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " aplicado!"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 251
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    const-class v1, Lcom/flextv/livestore/activities/HomeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 252
    const/high16 v0, 0x14000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 253
    iget-object v0, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    .line 254
    iget-object p1, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 255
    return-void
.end method
