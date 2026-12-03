.class Lcom/iboupdate/ThemeGalleryDialog$3;
.super Ljava/lang/Object;
.source "ThemeGalleryDialog.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/ThemeGalleryDialog;->show(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeSpec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

.field final synthetic val$d:F

.field final synthetic val$isCurrent:Z

.field final synthetic val$isCustomNew:Z

.field final synthetic val$isNeon24:Z


# direct methods
.method constructor <init>(FZZZLcom/iboupdate/GlobalThemeManager$ThemeSpec;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 343
    iput p1, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$d:F

    iput-boolean p2, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCurrent:Z

    iput-boolean p3, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isNeon24:Z

    iput-boolean p4, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCustomNew:Z

    iput-object p5, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$activeSpec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 4

    .line 346
    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$d:F

    iget-boolean v1, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCurrent:Z

    iget-boolean v2, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isNeon24:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCustomNew:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    iget-object v3, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$activeSpec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v3, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    invoke-static {v0, p2, v1, v2, v3}, Lcom/iboupdate/ThemeGalleryDialog;->access$200(FZZZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 347
    const v0, 0x3f847ae1    # 1.035f

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_2

    const v2, 0x3f847ae1    # 1.035f

    goto :goto_2

    :cond_2
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_2
    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 348
    if-eqz p2, :cond_3

    goto :goto_3

    :cond_3
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_3
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 349
    nop

    .line 350
    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$d:F

    if-eqz p2, :cond_4

    const/high16 v1, 0x41400000    # 12.0f

    goto :goto_5

    :cond_4
    iget-boolean v1, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCurrent:Z

    if-eqz v1, :cond_5

    const/4 v1, 0x6

    goto :goto_4

    :cond_5
    const/4 v1, 0x2

    :goto_4
    int-to-float v1, v1

    :goto_5
    invoke-static {v0, v1}, Lcom/iboupdate/ThemeGalleryDialog;->access$000(FF)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 352
    if-eqz p2, :cond_6

    .line 353
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 355
    :cond_6
    return-void
.end method
