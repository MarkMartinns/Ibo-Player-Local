.class final Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LocalMatch"
.end annotation


# instance fields
.field final extra:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    const-string v0, ""

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->id:Ljava/lang/String;

    .line 96
    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move-object p2, v0

    :goto_1
    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->name:Ljava/lang/String;

    .line 97
    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    move-object p3, v0

    :goto_2
    iput-object p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->extra:Ljava/lang/String;

    .line 98
    return-void
.end method
