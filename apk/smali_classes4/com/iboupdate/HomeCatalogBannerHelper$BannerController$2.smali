.class Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$2;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->updateDots(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

.field final synthetic val$targetIdx:I


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 270
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$2;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iput p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$2;->val$targetIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 273
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$2;->this$0:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iget v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$2;->val$targetIdx:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->showSlide(IZ)V

    .line 274
    return-void
.end method
