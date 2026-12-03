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

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rank:I

    .line 118
    iput-boolean p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->isSeries:Z

    .line 119
    iput-object p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->title:Ljava/lang/String;

    .line 120
    iput-object p4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->overview:Ljava/lang/String;

    .line 121
    iput-object p5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->year:Ljava/lang/String;

    .line 122
    iput-object p6, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rating:Ljava/lang/String;

    .line 123
    iput-object p7, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->imageUrl:Ljava/lang/String;

    .line 124
    iput-boolean p8, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z

    .line 125
    const-string p1, ""

    if-eqz p9, :cond_0

    goto :goto_0

    :cond_0
    move-object p9, p1

    :goto_0
    iput-object p9, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localId:Ljava/lang/String;

    .line 126
    if-eqz p10, :cond_1

    goto :goto_1

    :cond_1
    move-object p10, p1

    :goto_1
    iput-object p10, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    .line 127
    if-eqz p11, :cond_2

    goto :goto_2

    :cond_2
    move-object p11, p1

    :goto_2
    iput-object p11, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localExtra:Ljava/lang/String;

    .line 128
    return-void
.end method
