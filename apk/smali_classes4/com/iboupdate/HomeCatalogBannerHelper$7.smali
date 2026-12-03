.class Lcom/iboupdate/HomeCatalogBannerHelper$7;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->loadAndBindTop10(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

.field final synthetic val$localFallback:Ljava/util/List;

.field final synthetic val$movieByNorm:Ljava/util/Map;

.field final synthetic val$movieByTmdb:Ljava/util/Map;

.field final synthetic val$seriesByNorm:Ljava/util/Map;

.field final synthetic val$seriesByTmdb:Ljava/util/Map;

.field final synthetic val$tmdbLang:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 655
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$tmdbLang:Ljava/lang/String;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$movieByTmdb:Ljava/util/Map;

    iput-object p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$movieByNorm:Ljava/util/Map;

    iput-object p4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$seriesByTmdb:Ljava/util/Map;

    iput-object p5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$seriesByNorm:Ljava/util/Map;

    iput-object p6, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$localFallback:Ljava/util/List;

    iput-object p7, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iput-object p8, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 658
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$tmdbLang:Ljava/lang/String;

    invoke-static {v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$600(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 659
    iget-object v2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$movieByTmdb:Ljava/util/Map;

    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$movieByNorm:Ljava/util/Map;

    iget-object v4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$seriesByTmdb:Ljava/util/Map;

    iget-object v5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$seriesByNorm:Ljava/util/Map;

    iget-object v6, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$localFallback:Ljava/util/List;

    invoke-static/range {v1 .. v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$700(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 662
    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v1, v1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;

    invoke-direct {v2, p0, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$7$1;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$7;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 674
    return-void
.end method
