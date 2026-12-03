.class Lcom/iboupdate/Theme24Helper$3;
.super Ljava/lang/Object;
.source "Theme24Helper.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/Theme24Helper;->attachFocusZoom(Landroid/view/View;FFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$focusedElev:F

.field final synthetic val$focusedScale:F

.field final synthetic val$normalElev:F


# direct methods
.method constructor <init>(FFF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 154
    iput p1, p0, Lcom/iboupdate/Theme24Helper$3;->val$focusedScale:F

    iput p2, p0, Lcom/iboupdate/Theme24Helper$3;->val$focusedElev:F

    iput p3, p0, Lcom/iboupdate/Theme24Helper$3;->val$normalElev:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2

    .line 157
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_0

    iget v1, p0, Lcom/iboupdate/Theme24Helper$3;->val$focusedScale:F

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 158
    if-eqz p2, :cond_1

    iget v0, p0, Lcom/iboupdate/Theme24Helper$3;->val$focusedScale:F

    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 159
    nop

    .line 160
    if-eqz p2, :cond_2

    iget v0, p0, Lcom/iboupdate/Theme24Helper$3;->val$focusedElev:F

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/iboupdate/Theme24Helper$3;->val$normalElev:F

    :goto_1
    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 162
    if-eqz p2, :cond_3

    .line 163
    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    .line 165
    :cond_3
    return-void
.end method
