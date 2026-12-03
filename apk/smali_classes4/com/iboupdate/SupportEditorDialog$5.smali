.class Lcom/iboupdate/SupportEditorDialog$5;
.super Ljava/lang/Object;
.source "SupportEditorDialog.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/SupportEditorDialog;->buildWalletCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/LinearLayout;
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

    .line 443
    iput-object p1, p0, Lcom/iboupdate/SupportEditorDialog$5;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iput p2, p0, Lcom/iboupdate/SupportEditorDialog$5;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 5

    .line 446
    nop

    .line 447
    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$5;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    if-eqz p2, :cond_0

    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardFocus:I

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    :goto_0
    iget v1, p0, Lcom/iboupdate/SupportEditorDialog$5;->val$d:F

    .line 448
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lcom/iboupdate/SupportEditorDialog;->access$200(FF)I

    move-result v1

    iget v2, p0, Lcom/iboupdate/SupportEditorDialog$5;->val$d:F

    .line 449
    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    const/high16 v4, 0x40200000    # 2.5f

    goto :goto_1

    :cond_1
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v2, v4}, Lcom/iboupdate/SupportEditorDialog;->access$200(FF)I

    move-result v2

    .line 450
    iget-object v4, p0, Lcom/iboupdate/SupportEditorDialog$5;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    if-eqz p2, :cond_2

    iget v4, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    goto :goto_2

    :cond_2
    iget v4, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 446
    :goto_2
    invoke-static {v0, v1, v2, v4}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 451
    const v0, 0x3f828f5c    # 1.02f

    if-eqz p2, :cond_3

    const v1, 0x3f828f5c    # 1.02f

    goto :goto_3

    :cond_3
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_3
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 452
    if-eqz p2, :cond_4

    goto :goto_4

    :cond_4
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_4
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 453
    nop

    .line 454
    iget v0, p0, Lcom/iboupdate/SupportEditorDialog$5;->val$d:F

    if-eqz p2, :cond_5

    const/high16 v3, 0x41000000    # 8.0f

    :cond_5
    invoke-static {v0, v3}, Lcom/iboupdate/SupportEditorDialog;->access$200(FF)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setElevation(F)V

    .line 456
    return-void
.end method
