.class Lcom/iboupdate/HomeCatalogBannerHelper$5;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->buildHeroUi(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

.field final synthetic val$d:F

.field final synthetic val$focusRing:Landroid/view/View;

.field final synthetic val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;


# direct methods
.method constructor <init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/view/View;FLcom/iboupdate/GlobalThemeManager$ThemeSpec;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 566
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$focusRing:Landroid/view/View;

    iput p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$d:F

    iput-object p4, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 5

    .line 569
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$ctrl:Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    iput-boolean p2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->paused:Z

    .line 570
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$focusRing:Landroid/view/View;

    iget v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$d:F

    .line 571
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v1

    iget v2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$d:F

    .line 572
    if-eqz p2, :cond_0

    const/high16 v3, 0x40400000    # 3.0f

    goto :goto_0

    :cond_0
    const/high16 v3, 0x3fc00000    # 1.5f

    :goto_0
    invoke-static {v2, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v2

    .line 573
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    if-eqz p2, :cond_1

    iget v3, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    goto :goto_1

    :cond_1
    iget v3, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 570
    :goto_1
    const/4 v4, 0x0

    invoke-static {v4, v1, v2, v3}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 574
    nop

    .line 575
    iget v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$d:F

    if-eqz p2, :cond_2

    const/high16 p2, 0x41200000    # 10.0f

    goto :goto_2

    :cond_2
    const/high16 p2, 0x40000000    # 2.0f

    :goto_2
    invoke-static {v0, p2}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setElevation(F)V

    .line 577
    return-void
.end method
