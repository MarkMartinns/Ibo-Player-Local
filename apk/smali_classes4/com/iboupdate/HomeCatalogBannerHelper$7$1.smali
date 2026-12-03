.class Lcom/iboupdate/HomeCatalogBannerHelper$7$1;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/HomeCatalogBannerHelper$7;

.field final synthetic val$built:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$7;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 662
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$7;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->val$built:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 665
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$7;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$7;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 668
    :cond_0
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->val$built:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 669
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$7;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->val$built:Ljava/util/List;

    iput-object v1, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    .line 670
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$7;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->showSlide(IZ)V

    .line 672
    :cond_1
    return-void

    .line 666
    :cond_2
    :goto_0
    return-void
.end method
