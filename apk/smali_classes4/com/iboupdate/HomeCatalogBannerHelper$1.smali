.class Lcom/iboupdate/HomeCatalogBannerHelper$1;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->attachOrRefresh(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 342
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 346
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-static {v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$200(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    .line 347
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$300(Landroid/app/Activity;)I

    move-result v1

    iput v1, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->lastRealmSignature:I

    .line 348
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-static {v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$400(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    .line 350
    :cond_0
    return-void
.end method
