.class Lcom/iboupdate/HomeCatalogBannerHelper$6;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->buildPosterCard(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FIIZ)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:F

.field final synthetic val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;


# direct methods
.method constructor <init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 426
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iput p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 6

    .line 429
    nop

    .line 430
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    if-eqz p2, :cond_0

    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardFocus:I

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardNormal:I

    :goto_0
    iget v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$d:F

    .line 431
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v1

    iget v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$d:F

    .line 432
    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    const/high16 v5, 0x40200000    # 2.5f

    goto :goto_1

    :cond_1
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v3, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v3

    .line 433
    iget-object v5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    if-eqz p2, :cond_2

    iget v5, v5, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    goto :goto_2

    :cond_2
    iget v5, v5, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 429
    :goto_2
    invoke-static {v0, v1, v3, v5}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 434
    const v0, 0x3f866666    # 1.05f

    if-eqz p2, :cond_3

    const v1, 0x3f866666    # 1.05f

    goto :goto_3

    :cond_3
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_3
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 435
    if-eqz p2, :cond_4

    goto :goto_4

    :cond_4
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_4
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 436
    nop

    .line 437
    iget v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$d:F

    if-eqz p2, :cond_5

    goto :goto_5

    :cond_5
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_5
    invoke-static {v0, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 439
    if-eqz p2, :cond_6

    .line 440
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 442
    :cond_6
    return-void
.end method
