.class Lcom/iboupdate/ThemeGalleryDialog$1;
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


# direct methods
.method constructor <init>(F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 188
    iput p1, p0, Lcom/iboupdate/ThemeGalleryDialog$1;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 4

    .line 191
    nop

    .line 192
    if-eqz p2, :cond_0

    const v0, -0x23ebdc

    goto :goto_0

    :cond_0
    const v0, -0xe1d6c5

    :goto_0
    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$1;->val$d:F

    .line 193
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/iboupdate/ThemeGalleryDialog;->access$000(FF)I

    move-result v1

    iget v2, p0, Lcom/iboupdate/ThemeGalleryDialog$1;->val$d:F

    .line 194
    if-eqz p2, :cond_1

    const/high16 v3, 0x40000000    # 2.0f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v2, v3}, Lcom/iboupdate/ThemeGalleryDialog;->access$000(FF)I

    move-result v2

    .line 195
    if-eqz p2, :cond_2

    const/4 p2, -0x1

    goto :goto_2

    :cond_2
    const p2, -0xc4b290

    .line 191
    :goto_2
    invoke-static {v0, v1, v2, p2}, Lcom/iboupdate/ThemeGalleryDialog;->access$100(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 196
    return-void
.end method
