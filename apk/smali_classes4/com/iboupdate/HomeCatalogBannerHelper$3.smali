.class Lcom/iboupdate/HomeCatalogBannerHelper$3;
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
.field final synthetic val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 571
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$3;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 574
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$3;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$3;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->showSlide(IZ)V

    .line 575
    return-void
.end method
