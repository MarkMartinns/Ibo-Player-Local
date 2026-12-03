.class Lcom/iboupdate/SupportEditorDialog$7;
.super Ljava/lang/Object;
.source "SupportEditorDialog.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/SupportEditorDialog;->makeDialogBtn(Landroid/app/Activity;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:F

.field final synthetic val$primary:Z

.field final synthetic val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;


# direct methods
.method constructor <init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;ZF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 511
    iput-object p1, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iput-boolean p2, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$primary:Z

    iput p3, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 4

    .line 514
    nop

    .line 515
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surfaceFocus:I

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$primary:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    :goto_0
    iget v1, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$d:F

    .line 516
    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {v1, v2}, Lcom/iboupdate/SupportEditorDialog;->access$200(FF)I

    move-result v1

    iget v2, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$d:F

    if-eqz p2, :cond_2

    const/high16 v3, 0x40000000    # 2.0f

    goto :goto_1

    :cond_2
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v2, v3}, Lcom/iboupdate/SupportEditorDialog;->access$200(FF)I

    move-result v2

    .line 517
    const/4 v3, -0x1

    if-eqz p2, :cond_3

    :goto_2
    goto :goto_3

    :cond_3
    iget-boolean p2, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$primary:Z

    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    iget-object p2, p0, Lcom/iboupdate/SupportEditorDialog$7;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v3, p2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 514
    :goto_3
    invoke-static {v0, v1, v2, v3}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 518
    return-void
.end method
