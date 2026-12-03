.class final Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BannerItem"
.end annotation


# instance fields
.field final imageUrl:Ljava/lang/String;

.field final inPlaylist:Z

.field final isSeries:Z

.field final localExtra:Ljava/lang/String;

.field final localId:Ljava/lang/String;

.field final localName:Ljava/lang/String;

.field final overview:Ljava/lang/String;

.field rank:I

.field final rating:Ljava/lang/String;

.field final title:Ljava/lang/String;

.field final year:Ljava/lang/String;


# direct methods
.method constructor <init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rank:I

    .line 101
    iput-boolean p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->isSeries:Z

    .line 102
    iput-object p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->title:Ljava/lang/String;

    .line 103
    iput-object p4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->overview:Ljava/lang/String;

    .line 104
    iput-object p5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->year:Ljava/lang/String;

    .line 105
    iput-object p6, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rating:Ljava/lang/String;

    .line 106
    iput-object p7, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->imageUrl:Ljava/lang/String;

    .line 107
    iput-boolean p8, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z

    .line 108
    const-string p1, ""

    if-eqz p9, :cond_0

    goto :goto_0

    :cond_0
    move-object p9, p1

    :goto_0
    iput-object p9, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localId:Ljava/lang/String;

    .line 109
    if-eqz p10, :cond_1

    goto :goto_1

    :cond_1
    move-object p10, p1

    :goto_1
    iput-object p10, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    .line 110
    if-eqz p11, :cond_2

    goto :goto_2

    :cond_2
    move-object p11, p1

    :goto_2
    iput-object p11, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localExtra:Ljava/lang/String;

    .line 111
    return-void
.end method
