.class Lcom/iboupdate/ThemeGalleryDialog$7$1;
.super Ljava/lang/Object;
.source "ThemeGalleryDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/ThemeGalleryDialog$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/ThemeGalleryDialog$7;

.field final synthetic val$bm:Landroid/graphics/Bitmap;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/iboupdate/ThemeGalleryDialog$7;ILandroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 451
    iput-object p1, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->this$0:Lcom/iboupdate/ThemeGalleryDialog$7;

    iput p2, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->val$idx:I

    iput-object p3, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 454
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->this$0:Lcom/iboupdate/ThemeGalleryDialog$7;

    iget-object v0, v0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$dismissed:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->this$0:Lcom/iboupdate/ThemeGalleryDialog$7;

    iget-object v0, v0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$thumbViews:[Landroid/widget/ImageView;

    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->val$idx:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 455
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->this$0:Lcom/iboupdate/ThemeGalleryDialog$7;

    iget-object v0, v0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$thumbViews:[Landroid/widget/ImageView;

    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->val$idx:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/iboupdate/ThemeGalleryDialog$7$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 457
    :cond_0
    return-void
.end method
