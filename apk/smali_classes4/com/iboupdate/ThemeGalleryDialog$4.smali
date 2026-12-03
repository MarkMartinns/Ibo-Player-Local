.class Lcom/iboupdate/ThemeGalleryDialog$4;
.super Ljava/lang/Object;
.source "ThemeGalleryDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/ThemeGalleryDialog;->show(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;

.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$themeNum:I


# direct methods
.method constructor <init>(Landroidx/fragment/app/FragmentActivity;Landroid/app/Dialog;Lcom/flextv/livestore/models/AppInfoModel;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 348
    iput-object p1, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iput-object p2, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$dialog:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;

    iput p4, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$themeNum:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 351
    iget-object p1, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$dialog:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$appInfo:Lcom/flextv/livestore/models/AppInfoModel;

    iget v2, p0, Lcom/iboupdate/ThemeGalleryDialog$4;->val$themeNum:I

    invoke-static {p1, v0, v1, v2}, Lcom/iboupdate/ThemeGalleryDialog;->access$300(Landroidx/fragment/app/FragmentActivity;Landroid/app/Dialog;Lcom/flextv/livestore/models/AppInfoModel;I)V

    .line 352
    return-void
.end method
