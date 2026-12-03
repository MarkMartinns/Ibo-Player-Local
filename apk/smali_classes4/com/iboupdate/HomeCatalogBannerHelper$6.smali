.class Lcom/iboupdate/HomeCatalogBannerHelper$6;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->makeNavArrow(Landroid/app/Activity;Ljava/lang/String;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FZ)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:F

.field final synthetic val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

.field final synthetic val$sz:I


# direct methods
.method constructor <init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;IF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 623
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iput p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$sz:I

    iput p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 4

    .line 626
    nop

    .line 627
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    goto :goto_0

    :cond_0
    const v0, -0x47f1e9d8

    :goto_0
    iget v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$sz:I

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;->val$d:F

    .line 628
    if-eqz p2, :cond_1

    const/high16 v3, 0x40000000    # 2.0f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v2, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v2

    .line 629
    if-eqz p2, :cond_2

    const/4 p2, -0x1

    goto :goto_2

    :cond_2
    const p2, 0x70ffffff

    .line 626
    :goto_2
    invoke-static {v0, v1, v2, p2}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 630
    return-void
.end method
