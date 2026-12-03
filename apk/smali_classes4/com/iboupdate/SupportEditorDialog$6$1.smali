.class Lcom/iboupdate/SupportEditorDialog$6$1;
.super Ljava/lang/Object;
.source "SupportEditorDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/SupportEditorDialog$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/SupportEditorDialog$6;


# direct methods
.method constructor <init>(Lcom/iboupdate/SupportEditorDialog$6;)V
    .locals 0

    .line 465
    iput-object p1, p0, Lcom/iboupdate/SupportEditorDialog$6$1;->this$0:Lcom/iboupdate/SupportEditorDialog$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 469
    :try_start_0
    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$6$1;->this$0:Lcom/iboupdate/SupportEditorDialog$6;

    iget-object v0, v0, Lcom/iboupdate/SupportEditorDialog$6;->val$tvCopy:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/iboupdate/SupportEditorDialog$6$1;->this$0:Lcom/iboupdate/SupportEditorDialog$6;

    iget-boolean v1, v1, Lcom/iboupdate/SupportEditorDialog$6;->val$en:Z

    if-eqz v1, :cond_0

    const-string v1, "Copy"

    goto :goto_0

    :cond_0
    const-string v1, "Copiar"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$6$1;->this$0:Lcom/iboupdate/SupportEditorDialog$6;

    iget-object v0, v0, Lcom/iboupdate/SupportEditorDialog$6;->val$tvCopy:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/iboupdate/SupportEditorDialog$6$1;->this$0:Lcom/iboupdate/SupportEditorDialog$6;

    iget-object v1, v1, Lcom/iboupdate/SupportEditorDialog$6;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v1, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    iget-object v2, p0, Lcom/iboupdate/SupportEditorDialog$6$1;->this$0:Lcom/iboupdate/SupportEditorDialog$6;

    iget v2, v2, Lcom/iboupdate/SupportEditorDialog$6;->val$d:F

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/iboupdate/SupportEditorDialog;->access$200(FF)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v3}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 472
    goto :goto_1

    .line 471
    :catchall_0
    move-exception v0

    .line 473
    :goto_1
    return-void
.end method
