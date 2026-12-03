.class Lcom/iboupdate/GithubUpdater$4;
.super Ljava/lang/Object;
.source "GithubUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/GithubUpdater;->downloadAndInstall(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$apkUrl:Ljava/lang/String;

.field final synthetic val$mainHandler:Landroid/os/Handler;

.field final synthetic val$progressDialog:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Landroid/os/Handler;Landroid/app/ProgressDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 343
    iput-object p1, p0, Lcom/iboupdate/GithubUpdater$4;->val$apkUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/iboupdate/GithubUpdater$4;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/iboupdate/GithubUpdater$4;->val$mainHandler:Landroid/os/Handler;

    iput-object p4, p0, Lcom/iboupdate/GithubUpdater$4;->val$progressDialog:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 20

    .line 346
    move-object/from16 v1, p0

    .line 347
    nop

    .line 348
    nop

    .line 350
    const/4 v2, 0x0

    :try_start_0
    iget-object v0, v1, Lcom/iboupdate/GithubUpdater$4;->val$apkUrl:Ljava/lang/String;

    const-string v3, "IBOPlayer-Updater"

    const/4 v4, 0x6

    const/16 v5, 0x4e20

    const v6, 0xea60

    invoke-static {v0, v4, v5, v6, v3}, Lcom/iboupdate/GithubUpdater;->access$600(Ljava/lang/String;IIILjava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 351
    :try_start_1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 352
    const/16 v4, 0xc8

    if-ne v0, v4, :cond_c

    .line 356
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    int-to-long v4, v0

    .line 357
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 359
    :try_start_2
    iget-object v0, v1, Lcom/iboupdate/GithubUpdater$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 360
    if-nez v0, :cond_0

    .line 361
    :try_start_3
    iget-object v0, v1, Lcom/iboupdate/GithubUpdater$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_0

    .line 430
    :catch_0
    move-exception v0

    goto/16 :goto_6

    .line 363
    :cond_0
    :goto_0
    :try_start_4
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v7
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-nez v7, :cond_1

    .line 364
    :try_start_5
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 366
    :cond_1
    :try_start_6
    new-instance v7, Ljava/io/File;

    const-string v8, "ibo_update.apk.part"

    invoke-direct {v7, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 367
    new-instance v8, Ljava/io/File;

    const-string v9, "ibo_update.apk"

    invoke-direct {v8, v0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 368
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-eqz v0, :cond_2

    .line 369
    :try_start_7
    invoke-virtual {v7}, Ljava/io/File;->delete()Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 371
    :cond_2
    :try_start_8
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-eqz v0, :cond_3

    .line 372
    :try_start_9
    invoke-virtual {v8}, Ljava/io/File;->delete()Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 375
    :cond_3
    :try_start_a
    new-instance v9, Ljava/io/FileOutputStream;

    const/4 v0, 0x0

    invoke-direct {v9, v7, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 376
    const/16 v10, 0x4000

    :try_start_b
    new-array v10, v10, [B

    .line 377
    nop

    .line 378
    nop

    .line 379
    nop

    .line 380
    const-wide/16 v11, 0x0

    const/4 v13, -0x1

    move-wide v14, v11

    const/4 v2, -0x1

    const/16 v16, -0x1

    const/16 v17, -0x1

    .line 382
    :goto_1
    invoke-virtual {v6, v10}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-eq v0, v13, :cond_9

    .line 383
    const/4 v13, 0x1

    cmp-long v18, v14, v11

    if-nez v18, :cond_4

    const/4 v11, 0x2

    if-lt v0, v11, :cond_4

    .line 384
    const/4 v2, 0x0

    aget-byte v11, v10, v2

    and-int/lit16 v2, v11, 0xff

    .line 385
    aget-byte v11, v10, v13

    and-int/lit16 v11, v11, 0xff

    move/from16 v16, v11

    goto :goto_2

    .line 386
    :cond_4
    if-nez v18, :cond_5

    if-ne v0, v13, :cond_5

    .line 387
    const/4 v2, 0x0

    aget-byte v11, v10, v2

    and-int/lit16 v2, v11, 0xff

    goto :goto_2

    .line 388
    :cond_5
    const-wide/16 v11, 0x1

    cmp-long v18, v14, v11

    if-nez v18, :cond_6

    if-lt v0, v13, :cond_6

    .line 389
    const/4 v11, 0x0

    aget-byte v12, v10, v11

    and-int/lit16 v11, v12, 0xff

    move/from16 v16, v11

    .line 391
    :cond_6
    :goto_2
    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11, v0}, Ljava/io/FileOutputStream;->write([BII)V

    .line 392
    int-to-long v12, v0

    add-long/2addr v14, v12

    .line 393
    const-wide/16 v12, 0x0

    cmp-long v0, v4, v12

    if-lez v0, :cond_8

    .line 394
    const-wide/16 v18, 0x64

    mul-long v18, v18, v14

    div-long v11, v18, v4

    long-to-int v0, v11

    .line 395
    move/from16 v13, v17

    if-eq v0, v13, :cond_7

    .line 396
    nop

    .line 397
    iget-object v11, v1, Lcom/iboupdate/GithubUpdater$4;->val$mainHandler:Landroid/os/Handler;

    new-instance v12, Lcom/iboupdate/GithubUpdater$4$1;

    invoke-direct {v12, v1, v0}, Lcom/iboupdate/GithubUpdater$4$1;-><init>(Lcom/iboupdate/GithubUpdater$4;I)V

    invoke-virtual {v11, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move/from16 v17, v0

    goto :goto_3

    .line 395
    :cond_7
    move/from16 v17, v13

    .line 407
    :goto_3
    const/4 v0, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, -0x1

    goto :goto_1

    .line 393
    :cond_8
    move/from16 v13, v17

    const/4 v0, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, -0x1

    goto :goto_1

    .line 409
    :cond_9
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->flush()V

    .line 410
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 411
    nop

    .line 412
    :try_start_c
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 413
    nop

    .line 415
    const-wide/32 v4, 0x186a0

    cmp-long v0, v14, v4

    if-ltz v0, :cond_b

    const/16 v0, 0x50

    if-ne v2, v0, :cond_b

    const/16 v0, 0x4b

    move/from16 v13, v16

    if-ne v13, v0, :cond_b

    .line 419
    :try_start_d
    invoke-virtual {v7, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 423
    iget-object v0, v1, Lcom/iboupdate/GithubUpdater$4;->val$mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/iboupdate/GithubUpdater$4$2;

    invoke-direct {v2, v1, v8}, Lcom/iboupdate/GithubUpdater$4$2;-><init>(Lcom/iboupdate/GithubUpdater$4;Ljava/io/File;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 447
    nop

    .line 449
    nop

    .line 451
    nop

    .line 453
    nop

    .line 454
    if-eqz v3, :cond_f

    .line 455
    goto/16 :goto_b

    .line 420
    :cond_a
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "Falha ao salvar APK baixado"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 416
    :cond_b
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 417
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "Arquivo baixado n\u00e3o \u00e9 um APK v\u00e1lido"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 446
    :catchall_0
    move-exception v0

    move-object v4, v0

    move-object v2, v9

    goto :goto_c

    .line 430
    :catch_1
    move-exception v0

    move-object v2, v9

    goto :goto_6

    .line 446
    :catchall_1
    move-exception v0

    move-object v4, v0

    const/4 v2, 0x0

    goto :goto_c

    .line 430
    :catch_2
    move-exception v0

    const/4 v2, 0x0

    goto :goto_6

    .line 353
    :cond_c
    new-instance v2, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HTTP "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 446
    :catchall_2
    move-exception v0

    move-object v4, v0

    const/4 v2, 0x0

    goto :goto_4

    .line 430
    :catch_3
    move-exception v0

    const/4 v2, 0x0

    goto :goto_5

    .line 446
    :catchall_3
    move-exception v0

    move-object v4, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    const/4 v6, 0x0

    goto :goto_c

    .line 430
    :catch_4
    move-exception v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const/4 v6, 0x0

    .line 431
    :goto_6
    :try_start_e
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 432
    iget-object v4, v1, Lcom/iboupdate/GithubUpdater$4;->val$mainHandler:Landroid/os/Handler;

    new-instance v5, Lcom/iboupdate/GithubUpdater$4$3;

    invoke-direct {v5, v1, v0}, Lcom/iboupdate/GithubUpdater$4$3;-><init>(Lcom/iboupdate/GithubUpdater$4;Ljava/lang/Exception;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 447
    if-eqz v2, :cond_d

    :try_start_f
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_5

    goto :goto_7

    .line 448
    :catch_5
    move-exception v0

    goto :goto_8

    .line 449
    :cond_d
    :goto_7
    nop

    .line 451
    :goto_8
    if-eqz v6, :cond_e

    :try_start_10
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_6

    goto :goto_9

    .line 452
    :catch_6
    move-exception v0

    goto :goto_a

    .line 453
    :cond_e
    :goto_9
    nop

    .line 454
    :goto_a
    if-eqz v3, :cond_f

    .line 455
    :goto_b
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 458
    :cond_f
    return-void

    .line 446
    :catchall_4
    move-exception v0

    move-object v4, v0

    .line 447
    :goto_c
    if-eqz v2, :cond_10

    :try_start_11
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_7

    goto :goto_d

    .line 448
    :catch_7
    move-exception v0

    goto :goto_e

    .line 449
    :cond_10
    :goto_d
    nop

    .line 451
    :goto_e
    if-eqz v6, :cond_11

    :try_start_12
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_8

    goto :goto_f

    .line 452
    :catch_8
    move-exception v0

    goto :goto_10

    .line 453
    :cond_11
    :goto_f
    nop

    .line 454
    :goto_10
    if-eqz v3, :cond_12

    .line 455
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 457
    :cond_12
    throw v4
.end method
