.class final Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TmdbHit"
.end annotation


# instance fields
.field final backdropUrl:Ljava/lang/String;

.field final isSeries:Z

.field final origTitle:Ljava/lang/String;

.field final overview:Ljava/lang/String;

.field final posterUrl:Ljava/lang/String;

.field final rating:Ljava/lang/String;

.field final title:Ljava/lang/String;

.field final tmdbId:Ljava/lang/String;

.field final year:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-boolean p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->isSeries:Z

    .line 78
    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    .line 79
    iput-object p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    .line 80
    iput-object p4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->origTitle:Ljava/lang/String;

    .line 81
    iput-object p5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    .line 82
    iput-object p6, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    .line 83
    iput-object p7, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    .line 84
    iput-object p8, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->backdropUrl:Ljava/lang/String;

    .line 85
    iput-object p9, p0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->posterUrl:Ljava/lang/String;

    .line 86
    return-void
.end method
