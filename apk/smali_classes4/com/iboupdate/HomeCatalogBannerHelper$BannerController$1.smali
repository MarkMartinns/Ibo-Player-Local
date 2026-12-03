.class Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 155
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-boolean v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->paused:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 159
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget v2, v2, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    add-int/2addr v2, v1

    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v3, v3, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v2, v3

    invoke-virtual {v0, v2, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->showSlide(IZ)V

    .line 161
    :cond_1
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v0, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x1964

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 162
    return-void

    .line 156
    :cond_2
    :goto_0
    return-void
.end method
