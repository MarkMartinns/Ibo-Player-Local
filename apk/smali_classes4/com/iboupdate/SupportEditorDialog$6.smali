.class Lcom/iboupdate/SupportEditorDialog$6;
.super Ljava/lang/Object;
.source "SupportEditorDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/SupportEditorDialog;->buildWalletCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$address:Ljava/lang/String;

.field final synthetic val$d:F

.field final synthetic val$en:Z

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

.field final synthetic val$tvCopy:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/TextView;FLcom/iboupdate/GlobalThemeManager$ThemeSpec;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 459
    iput-object p1, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$address:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$en:Z

    iput-object p5, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$tvCopy:Landroid/widget/TextView;

    iput p6, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$d:F

    iput-object p7, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 462
    iget-object p1, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$name:Ljava/lang/String;

    iget-object v1, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$address:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$en:Z

    invoke-static {p1, v0, v1, v2}, Lcom/iboupdate/SupportEditorDialog;->access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 463
    iget-object p1, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$tvCopy:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$en:Z

    if-eqz v0, :cond_0

    const-string v0, "\u2713 Copied"

    goto :goto_0

    :cond_0
    const-string v0, "\u2713 Copiado"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 464
    iget-object p1, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$tvCopy:Landroid/widget/TextView;

    iget v0, p0, Lcom/iboupdate/SupportEditorDialog$6;->val$d:F

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/iboupdate/SupportEditorDialog;->access$200(FF)I

    move-result v0

    const v1, -0xef467f

    const/4 v2, 0x0

    invoke-static {v1, v0, v2, v2}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 465
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/iboupdate/SupportEditorDialog$6$1;

    invoke-direct {v0, p0}, Lcom/iboupdate/SupportEditorDialog$6$1;-><init>(Lcom/iboupdate/SupportEditorDialog$6;)V

    const-wide/16 v1, 0x898

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 475
    return-void
.end method
