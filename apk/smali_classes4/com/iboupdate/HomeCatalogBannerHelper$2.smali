.class Lcom/iboupdate/HomeCatalogBannerHelper$2;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->populateCatalog(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V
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

    .line 237
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$2;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iput p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$2;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 4

    .line 240
    nop

    .line 241
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$2;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    if-eqz p2, :cond_0

    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surfaceFocus:I

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    :goto_0
    iget v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$2;->val$d:F

    .line 242
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v1

    iget v2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$2;->val$d:F

    if-eqz p2, :cond_1

    const/high16 v3, 0x40200000    # 2.5f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v2, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v2

    .line 243
    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$2;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget p2, p2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    goto :goto_2

    :cond_2
    iget-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$2;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget p2, p2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 240
    :goto_2
    invoke-static {v0, v1, v2, p2}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    return-void
.end method
