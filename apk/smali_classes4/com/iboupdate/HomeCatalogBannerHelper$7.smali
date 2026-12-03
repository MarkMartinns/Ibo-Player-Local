.class Lcom/iboupdate/HomeCatalogBannerHelper$7;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->buildPosterCard(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FIIZ)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$entry:Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 446
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$entry:Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 449
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;->val$entry:Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-static {p1, v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$200(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;)V

    .line 450
    return-void
.end method
