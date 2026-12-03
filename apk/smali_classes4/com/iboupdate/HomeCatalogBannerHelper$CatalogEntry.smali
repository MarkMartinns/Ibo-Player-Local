.class final Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CatalogEntry"
.end annotation


# instance fields
.field final extra:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final isSeries:Z

.field final name:Ljava/lang/String;

.field final posterUrl:Ljava/lang/String;

.field final rating:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-boolean p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->isSeries:Z

    .line 56
    const-string p1, ""

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p1

    :goto_0
    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->id:Ljava/lang/String;

    .line 57
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    move-object p2, p1

    :goto_1
    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->name:Ljava/lang/String;

    .line 58
    if-eqz p4, :cond_2

    goto :goto_2

    :cond_2
    move-object p4, p1

    :goto_2
    iput-object p4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->extra:Ljava/lang/String;

    .line 59
    if-eqz p5, :cond_3

    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_3
    move-object p2, p1

    :goto_3
    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->posterUrl:Ljava/lang/String;

    .line 60
    if-eqz p6, :cond_4

    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :cond_4
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->rating:Ljava/lang/String;

    .line 61
    return-void
.end method
