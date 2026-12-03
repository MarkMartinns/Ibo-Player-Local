.class Lcom/iboupdate/SupportEditorDialog$1;
.super Ljava/lang/Object;
.source "SupportEditorDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/SupportEditorDialog;->maybeShowPeriodicPrompt(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/iboupdate/SupportEditorDialog$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/SupportEditorDialog$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/iboupdate/SupportEditorDialog$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/iboupdate/SupportEditorDialog$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v1}, Lcom/iboupdate/SupportEditorDialog;->access$000(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    .line 91
    :cond_0
    return-void
.end method
