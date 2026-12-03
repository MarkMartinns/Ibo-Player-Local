.class Lcom/iboupdate/ThemeGalleryDialog$7;
.super Ljava/lang/Object;
.source "ThemeGalleryDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/ThemeGalleryDialog;->show(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$dismissed:[Z

.field final synthetic val$loadedBitmaps:Ljava/util/List;

.field final synthetic val$mainHandler:Landroid/os/Handler;

.field final synthetic val$thumbViews:[Landroid/widget/ImageView;


# direct methods
.method constructor <init>([ZLandroid/content/Context;Ljava/util/List;Landroid/os/Handler;[Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 430
    iput-object p1, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$dismissed:[Z

    iput-object p2, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$loadedBitmaps:Ljava/util/List;

    iput-object p4, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$mainHandler:Landroid/os/Handler;

    iput-object p5, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$thumbViews:[Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 433
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 434
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 435
    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x1a

    if-gt v1, v2, :cond_4

    .line 436
    iget-object v2, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$dismissed:[Z

    const/4 v3, 0x0

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_0

    .line 437
    goto/16 :goto_5

    .line 439
    :cond_0
    add-int/lit8 v2, v1, -0x1

    .line 440
    nop

    .line 441
    nop

    .line 443
    const/4 v4, 0x0

    :try_start_0
    iget-object v5, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "theme_previews/theme_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".jpg"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 444
    :try_start_1
    invoke-static {v5, v4, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 448
    if-eqz v5, :cond_1

    :try_start_2
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    goto :goto_1

    .line 449
    :catchall_0
    move-exception v5

    .line 451
    goto :goto_3

    .line 450
    :cond_1
    :goto_1
    goto :goto_3

    .line 445
    :catchall_1
    move-exception v6

    goto :goto_2

    :catchall_2
    move-exception v5

    move-object v5, v4

    .line 448
    :goto_2
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 452
    :goto_3
    if-eqz v4, :cond_3

    .line 453
    nop

    .line 454
    iget-object v5, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$loadedBitmaps:Ljava/util/List;

    monitor-enter v5

    .line 455
    :try_start_3
    iget-object v6, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$dismissed:[Z

    aget-boolean v3, v6, v3

    if-eqz v3, :cond_2

    .line 456
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 457
    monitor-exit v5

    goto :goto_5

    .line 459
    :cond_2
    iget-object v3, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$loadedBitmaps:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 460
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 461
    iget-object v3, p0, Lcom/iboupdate/ThemeGalleryDialog$7;->val$mainHandler:Landroid/os/Handler;

    new-instance v5, Lcom/iboupdate/ThemeGalleryDialog$7$1;

    invoke-direct {v5, p0, v2, v4}, Lcom/iboupdate/ThemeGalleryDialog$7$1;-><init>(Lcom/iboupdate/ThemeGalleryDialog$7;ILandroid/graphics/Bitmap;)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    .line 460
    :catchall_3
    move-exception v0

    :try_start_4
    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    throw v0

    .line 435
    :cond_3
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 471
    :cond_4
    :goto_5
    return-void
.end method
