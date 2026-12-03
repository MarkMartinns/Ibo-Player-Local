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
.field final synthetic val$d:F

.field final synthetic val$isCurrent:Z

.field final synthetic val$isNeon24:Z


# direct methods
.method constructor <init>(FZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 333
    iput p1, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$d:F

    iput-boolean p2, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCurrent:Z

    iput-boolean p3, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isNeon24:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 3

    .line 336
    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$d:F

    iget-boolean v1, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCurrent:Z

    iget-boolean v2, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isNeon24:Z

    invoke-static {v0, p2, v1, v2}, Lcom/iboupdate/ThemeGalleryDialog;->access$200(FZZZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 337
    const v0, 0x3f847ae1    # 1.035f

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_0

    const v2, 0x3f847ae1    # 1.035f

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 338
    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 339
    nop

    .line 340
    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$d:F

    if-eqz p2, :cond_2

    const/high16 v1, 0x41400000    # 12.0f

    goto :goto_3

    :cond_2
    iget-boolean v1, p0, Lcom/iboupdate/ThemeGalleryDialog$3;->val$isCurrent:Z

    if-eqz v1, :cond_3

    const/4 v1, 0x6

    goto :goto_2

    :cond_3
    const/4 v1, 0x2

    :goto_2
    int-to-float v1, v1

    :goto_3
    invoke-static {v0, v1}, Lcom/iboupdate/ThemeGalleryDialog;->access$000(FF)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 342
    if-eqz p2, :cond_4

    .line 343
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 345
    :cond_4
    return-void
.end method
