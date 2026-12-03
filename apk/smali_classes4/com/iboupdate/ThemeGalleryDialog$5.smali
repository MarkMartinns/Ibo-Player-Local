.class Lcom/iboupdate/ThemeGalleryDialog$5;
.super Ljava/lang/Object;
.source "ThemeGalleryDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/ThemeGalleryDialog;->show(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dismissed:[Z

.field final synthetic val$loadedBitmaps:Ljava/util/List;

.field final synthetic val$thumbViews:[Landroid/widget/ImageView;


# direct methods
.method constructor <init>([Z[Landroid/widget/ImageView;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 373
    iput-object p1, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$dismissed:[Z

    iput-object p2, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$thumbViews:[Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$loadedBitmaps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 3

    .line 376
    iget-object p1, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$dismissed:[Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput-boolean v0, p1, v1

    .line 377
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$thumbViews:[Landroid/widget/ImageView;

    array-length v0, v0

    if-ge p1, v0, :cond_1

    .line 378
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$thumbViews:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    .line 379
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$thumbViews:[Landroid/widget/ImageView;

    aget-object v0, v0, p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 377
    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 382
    :cond_1
    iget-object p1, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$loadedBitmaps:Ljava/util/List;

    monitor-enter p1

    .line 383
    nop

    :goto_1
    :try_start_0
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$loadedBitmaps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 384
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$loadedBitmaps:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 385
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2

    .line 386
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 383
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 389
    :cond_3
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$5;->val$loadedBitmaps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 390
    monitor-exit p1

    .line 391
    return-void

    .line 390
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
