.class Lcom/iboupdate/HomeCatalogBannerHelper$8;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->loadTop10Async(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

.field final synthetic val$realmConfig:Lio/realm/RealmConfiguration;

.field final synthetic val$tmdbLang:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lio/realm/RealmConfiguration;Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 636
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$tmdbLang:Ljava/lang/String;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$realmConfig:Lio/realm/RealmConfiguration;

    iput-object p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iput-object p4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 639
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$tmdbLang:Ljava/lang/String;

    invoke-static {v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$500(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 640
    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$realmConfig:Lio/realm/RealmConfiguration;

    invoke-static {v0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$600(Ljava/util/List;Lio/realm/RealmConfiguration;)Ljava/util/List;

    move-result-object v0

    .line 642
    nop

    .line 643
    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$8;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget-object v1, v1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;

    invoke-direct {v2, p0, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$8$1;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$8;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 657
    return-void
.end method
