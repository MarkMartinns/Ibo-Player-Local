.class public Lcom/iboupdate/HomeCatalogBannerHelper;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;
    }
.end annotation


# static fields
.field private static final FILTER_ALL:I = 0x0

.field private static final FILTER_MOVIES:I = 0x1

.field private static final FILTER_SERIES:I = 0x2

.field private static final MAX_ITEMS_PER_TYPE:I = 0xe

.field private static final PLACEHOLDER_VOD:I = 0x7f0800a9

.field private static final TAG_CATALOG_BOX:Ljava/lang/String; = "ibo_home_catalog_box"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V
    .locals 0

    .line 36
    invoke-static {p0, p1, p2}, Lcom/iboupdate/HomeCatalogBannerHelper;->populateCatalog(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V

    return-void
.end method

.method static synthetic access$100(FF)I
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->openEntry(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;)V

    return-void
.end method

.method public static attachOrRefresh(Landroid/app/Activity;)V
    .locals 7

    .line 65
    const-string v0, "ibo_home_catalog_box"

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 69
    :cond_0
    const v1, 0x1020002

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 70
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_7

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 73
    :cond_1
    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 74
    if-nez v1, :cond_2

    .line 75
    return-void

    .line 78
    :cond_2
    invoke-virtual {v1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 79
    instance-of v4, v3, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_3

    .line 80
    check-cast v3, Landroid/widget/LinearLayout;

    invoke-static {p0, v3, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->populateCatalog(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V

    .line 81
    return-void

    .line 84
    :cond_3
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->findMaxViewAds(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 85
    if-nez v1, :cond_4

    .line 86
    return-void

    .line 89
    :cond_4
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    .line 90
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_5

    .line 91
    return-void

    .line 93
    :cond_5
    check-cast v3, Landroid/view/ViewGroup;

    .line 94
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 95
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 96
    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 99
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 101
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 103
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 104
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 105
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 107
    if-eqz v5, :cond_6

    .line 108
    add-int/2addr v4, v0

    invoke-virtual {v3, v1, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 110
    :cond_6
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    :goto_0
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$1;

    invoke-direct {v0, p0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$1;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    goto :goto_2

    .line 71
    :cond_7
    :goto_1
    return-void

    .line 123
    :catchall_0
    move-exception p0

    .line 125
    :goto_2
    return-void

    .line 66
    :cond_8
    :goto_3
    return-void
.end method

.method private static buildPosterCard(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FIIZ)Landroid/widget/LinearLayout;
    .locals 16

    .line 340
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v0, p4

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 341
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 342
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 343
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 344
    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v8

    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v9

    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    invoke-virtual {v5, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 345
    iget v8, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardNormal:I

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v4, v9}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v4, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    iget v12, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v8, v10, v11, v12}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 347
    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v4, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    add-int/2addr v10, v0

    const/4 v11, -0x2

    invoke-direct {v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 346
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 351
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v12, p5

    invoke-direct {v10, v0, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    const/high16 v0, 0x40e00000    # 7.0f

    invoke-static {v4, v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v0

    const v10, -0xf5f1e6

    const/4 v12, 0x0

    invoke-static {v10, v0, v12, v12}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 353
    nop

    .line 354
    invoke-virtual {v8, v6}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 357
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 358
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v0, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 361
    iget-object v0, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->posterUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v14, 0x4

    const v15, 0x7f0800a9

    if-le v0, v14, :cond_0

    .line 363
    :try_start_0
    iget-object v0, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->posterUrl:Ljava/lang/String;

    invoke-static {v1, v10, v0, v15}, Lcom/flextv/livestore/utils/ImageLoaderJava;->imageLoaderUrlWitPlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 364
    :catchall_0
    move-exception v0

    .line 365
    invoke-virtual {v10, v15}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 366
    :goto_0
    goto :goto_1

    .line 368
    :cond_0
    invoke-virtual {v10, v15}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 370
    :goto_1
    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 373
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 374
    iget-boolean v10, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->isSeries:Z

    if-eqz v10, :cond_1

    const-string v10, "S\u00c9RIE"

    goto :goto_2

    :cond_1
    const-string v10, "FILME"

    :goto_2
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 376
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v10, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 377
    if-eqz p6, :cond_2

    const/high16 v15, 0x40f00000    # 7.5f

    goto :goto_3

    :cond_2
    const/high16 v15, 0x41080000    # 8.5f

    :goto_3
    const/4 v9, 0x2

    invoke-virtual {v0, v9, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 378
    const/high16 v15, 0x40a00000    # 5.0f

    invoke-static {v4, v15}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    const/high16 v14, 0x3fc00000    # 1.5f

    invoke-static {v4, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v13

    invoke-static {v4, v15}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    invoke-static {v4, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v9

    invoke-virtual {v0, v10, v13, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 379
    nop

    .line 380
    iget-boolean v9, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->isSeries:Z

    if-eqz v9, :cond_3

    const v9, -0x2283c513

    goto :goto_4

    :cond_3
    iget v9, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const v10, 0xffffff

    and-int/2addr v9, v10

    const/high16 v10, -0x23000000

    or-int/2addr v9, v10

    .line 381
    :goto_4
    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    .line 379
    invoke-static {v9, v10, v12, v12}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 382
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x33

    invoke-direct {v9, v11, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 385
    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 386
    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 387
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    invoke-virtual {v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 391
    iget-object v0, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->rating:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    const-string v0, "0"

    iget-object v9, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->rating:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "0.0"

    iget-object v9, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->rating:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 392
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 393
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u2605 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->rating:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    const v9, -0x21fb9

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 395
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v9, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 396
    if-eqz p6, :cond_4

    const/high16 v10, 0x40f00000    # 7.5f

    goto :goto_5

    :cond_4
    const/high16 v10, 0x41080000    # 8.5f

    :goto_5
    const/4 v9, 0x2

    invoke-virtual {v0, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 397
    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v9

    invoke-static {v4, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v13

    invoke-static {v4, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    invoke-virtual {v0, v9, v10, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 398
    const v9, -0x33f9f6ec    # -3.5136592E7f

    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    invoke-static {v9, v10, v12, v12}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 399
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x55

    invoke-direct {v9, v11, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 402
    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 403
    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 404
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    invoke-virtual {v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 408
    :cond_5
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 411
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 412
    iget-object v8, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 413
    const/4 v8, -0x1

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 414
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v8, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 415
    if-eqz p6, :cond_6

    const/high16 v9, 0x41100000    # 9.0f

    goto :goto_6

    :cond_6
    const/high16 v9, 0x41200000    # 10.0f

    :goto_6
    const/4 v8, 0x2

    invoke-virtual {v0, v8, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 416
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 417
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 418
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 419
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v6, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 421
    invoke-static {v4, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v7

    iput v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 422
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 426
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$6;

    invoke-direct {v0, v3, v4}, Lcom/iboupdate/HomeCatalogBannerHelper$6;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 446
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$7;

    invoke-direct {v0, v1, v2}, Lcom/iboupdate/HomeCatalogBannerHelper$7;-><init>(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 453
    return-object v5
.end method

.method private static containsName(Ljava/util/List;Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 555
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 556
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 557
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    iget-object v2, v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 558
    const/4 p0, 0x1

    return p0

    .line 556
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 561
    :cond_1
    return v0
.end method

.method private static dp(FF)I
    .locals 0

    .line 607
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static findMaxViewAds(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 583
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 584
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MaxViewAds"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 585
    return-object p0

    .line 587
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 588
    check-cast p0, Landroid/view/ViewGroup;

    .line 589
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 590
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->findMaxViewAds(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 591
    if-eqz v2, :cond_2

    return-object v2

    .line 589
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 594
    :cond_3
    return-object v0
.end method

.method private static formatFloatRating(F)Ljava/lang/String;
    .locals 2

    .line 578
    const/high16 v0, 0x41200000    # 10.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v1, p0, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 p0, p0, 0xa

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formatRating(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 565
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 566
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 567
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "0.0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 569
    :cond_1
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 570
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_2

    return-object v0

    .line 571
    :cond_2
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 572
    :catchall_0
    move-exception v1

    .line 573
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_3

    move-object v0, p0

    :cond_3
    return-object v0

    .line 567
    :cond_4
    :goto_0
    return-object v0
.end method

.method private static getDensity(Landroid/content/Context;)F
    .locals 2

    .line 599
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 600
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 602
    :cond_0
    goto :goto_0

    .line 601
    :catchall_0
    move-exception p0

    .line 603
    :goto_0
    const/high16 p0, 0x40000000    # 2.0f

    return p0
.end method

.method private static loadMovies(Landroid/app/Activity;I)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "I)",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;",
            ">;"
        }
    .end annotation

    .line 476
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 478
    nop

    .line 480
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v2, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceISM3U()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 482
    goto :goto_0

    .line 481
    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    .line 483
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v2

    .line 484
    if-nez v2, :cond_0

    return-object v0

    .line 485
    :cond_0
    const-string v3, ""

    invoke-virtual {v2, v3, p0}, Lcom/flextv/livestore/helper/RealmController;->getMoviesByKey(Ljava/lang/String;Z)Lio/realm/RealmResults;

    move-result-object p0

    .line 486
    if-nez p0, :cond_1

    return-object v0

    .line 487
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    .line 488
    if-gtz v2, :cond_2

    return-object v0

    .line 491
    :cond_2
    const/16 v3, 0xc8

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 492
    add-int/lit8 v4, v2, -0x1

    :goto_1
    sub-int v5, v2, v3

    if-lt v4, v5, :cond_5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v5, p1, :cond_5

    .line 493
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/MovieModel;

    .line 494
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_3

    goto :goto_2

    .line 495
    :cond_3
    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v12

    .line 496
    if-eqz v12, :cond_4

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v7, "http"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 497
    new-instance v6, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v10

    .line 498
    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getRating()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatRating(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/4 v8, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v13}, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 492
    :cond_4
    :goto_2
    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    .line 502
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v3, p1, :cond_8

    .line 503
    nop

    :goto_3
    if-ge v1, v2, :cond_8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v3, p1, :cond_8

    .line 504
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flextv/livestore/models/MovieModel;

    .line 505
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6

    goto :goto_4

    .line 506
    :cond_6
    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/iboupdate/HomeCatalogBannerHelper;->containsName(Ljava/util/List;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 507
    new-instance v4, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v8

    .line 508
    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3}, Lcom/flextv/livestore/models/MovieModel;->getRating()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatRating(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v6, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v11}, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 503
    :cond_7
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 513
    :cond_8
    goto :goto_5

    .line 512
    :catchall_1
    move-exception p0

    .line 514
    :goto_5
    return-object v0
.end method

.method private static loadSeries(I)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;",
            ">;"
        }
    .end annotation

    .line 518
    move/from16 v0, p0

    const-string v1, ""

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 520
    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v3

    .line 521
    if-nez v3, :cond_0

    return-object v2

    .line 522
    :cond_0
    invoke-virtual {v3, v1}, Lcom/flextv/livestore/helper/RealmController;->getSeriesByKey(Ljava/lang/String;)Lio/realm/RealmResults;

    move-result-object v3

    .line 523
    if-nez v3, :cond_1

    return-object v2

    .line 524
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    .line 525
    if-gtz v4, :cond_2

    return-object v2

    .line 527
    :cond_2
    const/16 v5, 0xc8

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 528
    add-int/lit8 v6, v4, -0x1

    :goto_0
    sub-int v7, v4, v5

    const/4 v8, 0x0

    if-lt v6, v7, :cond_6

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v7, v0, :cond_6

    .line 529
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/flextv/livestore/models/SeriesModel;

    .line 530
    if-eqz v7, :cond_5

    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_5

    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_3

    goto :goto_2

    .line 531
    :cond_3
    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getStream_icon()Ljava/lang/String;

    move-result-object v15

    .line 532
    if-eqz v15, :cond_5

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const-string v10, "http"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 533
    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v9

    cmpl-float v8, v9, v8

    if-lez v8, :cond_4

    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v8

    invoke-static {v8}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v16, v8

    goto :goto_1

    :cond_4
    move-object/from16 v16, v1

    .line 534
    :goto_1
    new-instance v8, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v13

    .line 535
    invoke-virtual {v7}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v14

    const/4 v11, 0x1

    move-object v10, v8

    invoke-direct/range {v10 .. v16}, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 534
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 528
    :cond_5
    :goto_2
    add-int/lit8 v6, v6, -0x1

    goto :goto_0

    .line 538
    :cond_6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v5, v0, :cond_a

    .line 539
    const/4 v5, 0x0

    :goto_3
    if-ge v5, v4, :cond_a

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v6, v0, :cond_a

    .line 540
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/flextv/livestore/models/SeriesModel;

    .line 541
    if-eqz v6, :cond_9

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_9

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_7

    goto :goto_5

    .line 542
    :cond_7
    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->containsName(Ljava/util/List;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 543
    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v7

    cmpl-float v7, v7, v8

    if-lez v7, :cond_8

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v7

    invoke-static {v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object v7

    move-object v15, v7

    goto :goto_4

    :cond_8
    move-object v15, v1

    .line 544
    :goto_4
    new-instance v7, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v12

    .line 545
    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getStream_icon()Ljava/lang/String;

    move-result-object v14

    const/4 v10, 0x1

    move-object v9, v7

    invoke-direct/range {v9 .. v15}, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 539
    :cond_9
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 550
    :cond_a
    goto :goto_6

    .line 549
    :catchall_0
    move-exception v0

    .line 551
    :goto_6
    return-object v2
.end method

.method private static makeFilterChip(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FLjava/lang/String;IZ)Landroid/widget/TextView;
    .locals 7

    .line 303
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 304
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    const/4 p4, -0x1

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 306
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 307
    const/4 v1, 0x2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 308
    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {p3, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v4

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {p3, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v6

    invoke-static {p3, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v1

    invoke-static {p3, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    invoke-virtual {v0, v4, v6, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 309
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 310
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 311
    nop

    .line 312
    if-eqz p6, :cond_0

    iget v1, p2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    goto :goto_0

    :cond_0
    iget v1, p2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    .line 313
    :goto_0
    invoke-static {p3, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p3, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v3

    if-eqz p6, :cond_1

    goto :goto_1

    :cond_1
    iget p4, p2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 311
    :goto_1
    invoke-static {v1, v2, v3, p4}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 314
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p4, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 316
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p3, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v1

    iput v1, p4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 317
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    new-instance p4, Lcom/iboupdate/HomeCatalogBannerHelper$4;

    invoke-direct {p4, p2, p6, p3}, Lcom/iboupdate/HomeCatalogBannerHelper$4;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;ZF)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 327
    new-instance p2, Lcom/iboupdate/HomeCatalogBannerHelper$5;

    invoke-direct {p2, p0, p1, p5}, Lcom/iboupdate/HomeCatalogBannerHelper$5;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 333
    return-object v0
.end method

.method private static openEntry(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;)V
    .locals 4

    .line 458
    :try_start_0
    iget-boolean v0, p1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->isSeries:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "name"

    if-eqz v0, :cond_0

    .line 459
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/flextv/livestore/activities/SeriesInfoActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 460
    const-string v2, "series_id"

    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 461
    iget-object v2, p1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 462
    const-string v1, "category_id"

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->extra:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 463
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 464
    goto :goto_0

    .line 465
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/flextv/livestore/activities/MovieInfoActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 466
    const-string v2, "stream_id"

    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 467
    iget-object v2, p1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 468
    const-string v1, "category_name"

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;->extra:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 469
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 472
    :goto_0
    goto :goto_1

    .line 471
    :catchall_0
    move-exception p0

    .line 473
    :goto_1
    return-void
.end method

.method private static populateCatalog(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V
    .locals 26

    .line 130
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 132
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->getDensity(Landroid/content/Context;)F

    move-result v10

    .line 133
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v11

    .line 135
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    .line 136
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    .line 137
    if-lez v1, :cond_1

    if-gtz v2, :cond_0

    goto :goto_0

    :cond_0
    move v12, v2

    goto :goto_3

    .line 138
    :cond_1
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 139
    if-eqz v1, :cond_2

    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f266666    # 0.65f

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    goto :goto_1

    :cond_2
    const/high16 v2, 0x43f00000    # 480.0f

    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    .line 140
    :goto_1
    if-eqz v1, :cond_3

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const v3, 0x3ee66666    # 0.45f

    mul-float v1, v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_2

    :cond_3
    const/high16 v1, 0x435c0000    # 220.0f

    invoke-static {v10, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v1

    :goto_2
    move v12, v1

    move v1, v2

    .line 142
    :goto_3
    const/high16 v2, 0x43aa0000    # 340.0f

    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-lt v1, v2, :cond_5

    const/high16 v1, 0x43250000    # 165.0f

    invoke-static {v10, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v1

    if-ge v12, v1, :cond_4

    goto :goto_4

    :cond_4
    const/4 v15, 0x0

    goto :goto_5

    :cond_5
    :goto_4
    const/4 v15, 0x1

    .line 144
    :goto_5
    const/high16 v7, 0x41400000    # 12.0f

    if-eqz v15, :cond_6

    const/high16 v2, 0x41000000    # 8.0f

    goto :goto_6

    :cond_6
    const/high16 v2, 0x41400000    # 12.0f

    :goto_6
    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    .line 145
    if-eqz v15, :cond_7

    const/high16 v3, 0x40c00000    # 6.0f

    goto :goto_7

    :cond_7
    const/high16 v3, 0x41100000    # 9.0f

    :goto_7
    invoke-static {v10, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    .line 146
    invoke-virtual {v8, v2, v5, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    iget v2, v11, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgMid:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    const/high16 v3, -0x34000000    # -3.3554432E7f

    or-int/2addr v2, v3

    .line 149
    invoke-static {v10, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v3

    const v4, 0x3f99999a    # 1.2f

    invoke-static {v10, v4}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v4

    iget v1, v11, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 147
    invoke-static {v2, v3, v4, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 152
    const/16 v1, 0xe

    invoke-static {v0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->loadMovies(Landroid/app/Activity;I)Ljava/util/List;

    move-result-object v4

    .line 153
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->loadSeries(I)Ljava/util/List;

    move-result-object v3

    .line 155
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 156
    const/4 v1, 0x2

    if-ne v9, v13, :cond_8

    .line 157
    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_9

    .line 158
    :cond_8
    if-ne v9, v1, :cond_9

    .line 159
    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_9

    .line 162
    :cond_9
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 163
    const/4 v7, 0x0

    :goto_8
    if-ge v7, v6, :cond_c

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    const/16 v13, 0x18

    if-ge v1, v13, :cond_c

    .line 164
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_a

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    :cond_a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_b

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, v13, :cond_b

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    :cond_b
    add-int/lit8 v7, v7, 0x1

    const/4 v1, 0x2

    const/4 v13, 0x1

    goto :goto_8

    .line 170
    :cond_c
    :goto_9
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 172
    const/16 v7, 0x10

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 173
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v14, -0x1

    invoke-direct {v1, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 175
    if-eqz v15, :cond_d

    const/high16 v16, 0x40a00000    # 5.0f

    const/high16 v7, 0x40a00000    # 5.0f

    goto :goto_a

    :cond_d
    const/high16 v7, 0x41000000    # 8.0f

    :goto_a
    invoke-static {v10, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v7

    iput v7, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 176
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 179
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v10, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    if-eqz v15, :cond_e

    const/high16 v6, 0x41600000    # 14.0f

    goto :goto_b

    :cond_e
    const/high16 v18, 0x41900000    # 18.0f

    const/high16 v6, 0x41900000    # 18.0f

    :goto_b
    invoke-static {v10, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v6

    invoke-direct {v7, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 180
    const/high16 v14, 0x40e00000    # 7.0f

    invoke-static {v10, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v6

    iput v6, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 181
    invoke-virtual {v1, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    iget v6, v11, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v10, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    const/4 v7, 0x0

    invoke-static {v6, v14, v7, v7}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 186
    if-eqz v15, :cond_f

    const-string v6, "Filmes & S\u00e9ries"

    goto :goto_c

    :cond_f
    const-string v6, "Cat\u00e1logo em Destaque \u2022 Filmes & S\u00e9ries"

    :goto_c
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    const/4 v6, -0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 188
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-virtual {v1, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 189
    const/high16 v19, 0x41300000    # 11.0f

    if-eqz v15, :cond_10

    const/high16 v6, 0x41300000    # 11.0f

    goto :goto_d

    :cond_10
    const/high16 v6, 0x41500000    # 13.0f

    :goto_d
    const/4 v7, 0x2

    invoke-virtual {v1, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 190
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 191
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 192
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    move-object/from16 v16, v2

    const/4 v2, 0x0

    const/4 v7, -0x2

    invoke-direct {v6, v2, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    if-nez v15, :cond_17

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_12

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_11

    goto :goto_e

    :cond_11
    move/from16 v25, v5

    move-object/from16 v20, v16

    const/4 v14, 0x2

    goto/16 :goto_12

    .line 196
    :cond_12
    :goto_e
    const-string v6, "Todos"

    if-nez v9, :cond_13

    const/16 v21, 0x1

    goto :goto_f

    :cond_13
    const/16 v21, 0x0

    :goto_f
    const/16 v22, 0x0

    const/4 v2, 0x2

    move-object/from16 v1, p0

    move-object/from16 v20, v16

    const/4 v14, 0x2

    move-object/from16 v2, p1

    move-object/from16 v23, v3

    move-object v3, v11

    move-object/from16 v24, v4

    move v4, v10

    move/from16 v25, v5

    move-object v5, v6

    const/high16 v7, 0x40c00000    # 6.0f

    move/from16 v6, v22

    move/from16 v7, v21

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->makeFilterChip(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FLjava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 197
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_15

    .line 198
    const-string v5, "Filmes"

    const/4 v1, 0x1

    if-ne v9, v1, :cond_14

    const/4 v7, 0x1

    goto :goto_10

    :cond_14
    const/4 v7, 0x0

    :goto_10
    const/4 v6, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v11

    move v4, v10

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->makeFilterChip(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FLjava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    :cond_15
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_18

    .line 201
    const-string v5, "S\u00e9ries"

    if-ne v9, v14, :cond_16

    const/4 v7, 0x1

    goto :goto_11

    :cond_16
    const/4 v7, 0x0

    :goto_11
    const/4 v6, 0x2

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v11

    move v4, v10

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->makeFilterChip(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FLjava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_12

    .line 195
    :cond_17
    move/from16 v25, v5

    move-object/from16 v20, v16

    const/4 v14, 0x2

    .line 204
    :cond_18
    :goto_12
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v1

    const/high16 v9, 0x41200000    # 10.0f

    if-nez v1, :cond_1b

    .line 208
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 209
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 211
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 212
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 213
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v10, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v6

    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    invoke-static {v10, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    invoke-virtual {v1, v4, v6, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-direct {v2, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    iget v2, v11, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    invoke-static {v10, v9}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v10, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    iget v6, v11, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v2, v4, v5, v6}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 218
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 219
    const-string v4, "Nenhum filme ou s\u00e9rie carregado ainda"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 221
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 222
    if-eqz v15, :cond_19

    const/high16 v4, 0x41300000    # 11.0f

    goto :goto_13

    :cond_19
    const/high16 v4, 0x41500000    # 13.0f

    :goto_13
    invoke-virtual {v2, v14, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 223
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 224
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 227
    const-string v4, "Toque aqui para adicionar ou atualizar sua lista M3U / Xtream"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    const v4, -0x342a1f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    if-eqz v15, :cond_1a

    const/high16 v19, 0x41180000    # 9.5f

    const/high16 v4, 0x41180000    # 9.5f

    goto :goto_14

    :cond_1a
    const/high16 v4, 0x41300000    # 11.0f

    :goto_14
    invoke-virtual {v2, v14, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 230
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 231
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 233
    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v10, v4}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 234
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$2;

    invoke-direct {v2, v11, v10}, Lcom/iboupdate/HomeCatalogBannerHelper$2;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 246
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$3;

    invoke-direct {v2, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    return-void

    .line 262
    :cond_1b
    const/high16 v4, 0x40800000    # 4.0f

    if-eqz v15, :cond_1c

    const/high16 v1, 0x41b00000    # 22.0f

    goto :goto_15

    :cond_1c
    const/high16 v1, 0x41f00000    # 30.0f

    :goto_15
    invoke-static {v10, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v1

    .line 263
    const/high16 v2, 0x42c00000    # 96.0f

    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    mul-int/lit8 v5, v25, 0x2

    sub-int/2addr v12, v5

    sub-int/2addr v12, v1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v10, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v1

    sub-int/2addr v12, v1

    invoke-static {v2, v12}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 264
    if-eqz v15, :cond_1d

    const/high16 v2, 0x41d00000    # 26.0f

    goto :goto_16

    :cond_1d
    const/high16 v2, 0x42000000    # 32.0f

    :goto_16
    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    .line 265
    const/high16 v3, 0x42840000    # 66.0f

    invoke-static {v10, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v3

    const/high16 v5, 0x43430000    # 195.0f

    invoke-static {v10, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    sub-int/2addr v1, v2

    invoke-static {v10, v9}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 266
    const/high16 v1, 0x42500000    # 52.0f

    invoke-static {v10, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v1

    int-to-float v2, v12

    const v3, 0x3f2e147b    # 0.68f

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 268
    new-instance v14, Landroid/widget/HorizontalScrollView;

    invoke-direct {v14, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 269
    const/4 v1, 0x0

    invoke-virtual {v14, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 270
    invoke-virtual {v14, v1}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 271
    invoke-virtual {v14, v1}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 272
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    invoke-direct {v2, v5, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v2}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 276
    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 277
    const/16 v2, 0x10

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 278
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 279
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 280
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v10, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v10, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    invoke-static {v10, v4}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v4

    invoke-static {v10, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v3

    invoke-virtual {v7, v2, v5, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 282
    const/4 v6, 0x0

    :goto_17
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v1

    if-ge v6, v1, :cond_20

    .line 283
    move-object/from16 v5, v20

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;

    .line 284
    move-object/from16 v1, p0

    move-object v3, v11

    move v4, v10

    move-object/from16 v16, v5

    move v5, v13

    move/from16 v17, v6

    move v6, v12

    move-object v9, v7

    move v7, v15

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->buildPosterCard(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$CatalogEntry;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FIIZ)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 285
    if-lez v17, :cond_1f

    .line 286
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 287
    if-eqz v15, :cond_1e

    const/high16 v3, 0x40e00000    # 7.0f

    goto :goto_18

    :cond_1e
    const/high16 v3, 0x41200000    # 10.0f

    :goto_18
    invoke-static {v10, v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 288
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    :cond_1f
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    add-int/lit8 v6, v17, 0x1

    move-object v7, v9

    move-object/from16 v20, v16

    const/high16 v9, 0x41200000    # 10.0f

    goto :goto_17

    .line 293
    :cond_20
    move-object v9, v7

    invoke-virtual {v14, v9}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 294
    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    goto :goto_19

    .line 295
    :catchall_0
    move-exception v0

    .line 297
    :goto_19
    return-void
.end method
