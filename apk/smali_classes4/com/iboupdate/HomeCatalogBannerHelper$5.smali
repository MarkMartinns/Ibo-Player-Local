.class Lcom/iboupdate/HomeCatalogBannerHelper$5;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->buildHeroUi(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 597
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 600
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    if-ltz p1, :cond_0

    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 601
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget v1, v1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-static {p1, v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$500(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;)V

    .line 603
    :cond_0
    return-void
.end method
