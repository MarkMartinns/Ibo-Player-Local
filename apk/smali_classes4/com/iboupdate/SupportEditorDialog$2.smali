.class Lcom/iboupdate/SupportEditorDialog$2;
.super Ljava/lang/Object;
.source "SupportEditorDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/SupportEditorDialog;->showGentlePrompt(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cbNever:Landroid/widget/CheckBox;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Landroid/widget/CheckBox;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lcom/iboupdate/SupportEditorDialog$2;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/iboupdate/SupportEditorDialog$2;->val$cbNever:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/iboupdate/SupportEditorDialog$2;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 188
    iget-object p1, p0, Lcom/iboupdate/SupportEditorDialog$2;->val$prefs:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$2;->val$cbNever:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    invoke-static {p1, v0}, Lcom/iboupdate/SupportEditorDialog;->access$100(Landroid/content/SharedPreferences;Z)V

    .line 189
    iget-object p1, p0, Lcom/iboupdate/SupportEditorDialog$2;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 190
    return-void
.end method
