.class Lcom/iboupdate/HomeCatalogBannerHelper$1;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->attachOrRefresh(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 324
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 327
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 331
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->autoTicker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 332
    return-void
.end method
