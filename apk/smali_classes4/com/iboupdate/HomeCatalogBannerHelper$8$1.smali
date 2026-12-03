.class Lcom/iboupdate/HomeCatalogBannerHelper$8$1;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

.field final synthetic val$finalList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$8;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 643
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->val$finalList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 646
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 649
    :cond_0
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->val$finalList:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->val$finalList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 650
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->val$finalList:Ljava/util/List;

    iput-object v1, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    .line 651
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->showSlide(IZ)V

    goto :goto_0

    .line 652
    :cond_1
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 653
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$8;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvTitle:Landroid/widget/TextView;

    const-string v1, "Adicione sua lista para ver os destaques"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 655
    :cond_2
    :goto_0
    return-void

    .line 647
    :cond_3
    :goto_1
    return-void
.end method
