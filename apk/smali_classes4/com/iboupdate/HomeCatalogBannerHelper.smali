.class public Lcom/iboupdate/HomeCatalogBannerHelper;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;,
        Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;,
        Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;,
        Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;
    }
.end annotation


# static fields
.field private static final AUTO_SLIDE_MS:J = 0x1964L

.field private static final PLACEHOLDER_VOD:I = 0x7f0800a9

.field private static final TAG_BANNER_BOX:Ljava/lang/String; = "ibo_top10_hero_banner"

.field private static final TMDB_CACHE_TTL_MS:J = 0x1b7740L

.field private static volatile sCachedLang:Ljava/lang/String;

.field private static volatile sCachedTmdb:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sCachedTmdbTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 59
    const/4 v0, 0x0

    sput-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    .line 60
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdbTime:J

    .line 61
    const-string v0, ""

    sput-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedLang:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)F
    .locals 0

    .line 52
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->getDensity(Landroid/content/Context;)F

    move-result p0

    return p0
.end method

.method static synthetic access$100(FF)I
    .locals 0

    .line 52
    invoke-static {p0, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0

    .line 52
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->buildHeroUi(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;)I
    .locals 0

    .line 52
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->computeRealmSignature(Landroid/app/Activity;)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0

    .line 52
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->loadAndBindTop10(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;)V
    .locals 0

    .line 52
    invoke-static {p0, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->openBannerItem(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 52
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->getOrFetchWeeklyTrending(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 52
    invoke-static/range {p0 .. p5}, Lcom/iboupdate/HomeCatalogBannerHelper;->mergeTop10(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static attachOrRefresh(Landroid/app/Activity;)V
    .locals 7

    .line 282
    const-string v0, "ibo_top10_hero_banner"

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 286
    :cond_0
    const v1, 0x1020002

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 287
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_9

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_1

    .line 290
    :cond_1
    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 291
    if-nez v1, :cond_2

    .line 292
    return-void

    .line 295
    :cond_2
    invoke-virtual {v1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 296
    instance-of v4, v3, Landroid/widget/FrameLayout;

    if-eqz v4, :cond_5

    .line 297
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 299
    check-cast v3, Landroid/widget/FrameLayout;

    .line 300
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v4

    if-lez v4, :cond_5

    .line 301
    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    .line 302
    instance-of v4, v3, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    if-eqz v4, :cond_5

    .line 303
    check-cast v3, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    .line 304
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->computeRealmSignature(Landroid/app/Activity;)I

    move-result p0

    .line 305
    iget-boolean v0, v3, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->loadedOnce:Z

    if-eqz v0, :cond_3

    iget v0, v3, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->lastRealmSignature:I

    if-eq p0, v0, :cond_4

    .line 306
    :cond_3
    iput p0, v3, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->lastRealmSignature:I

    .line 307
    invoke-static {v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->loadAndBindTop10(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    .line 309
    :cond_4
    return-void

    .line 314
    :cond_5
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->findMaxViewAds(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 315
    if-nez v1, :cond_6

    .line 316
    return-void

    .line 319
    :cond_6
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    .line 320
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_7

    .line 321
    return-void

    .line 323
    :cond_7
    check-cast v3, Landroid/view/ViewGroup;

    .line 324
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 325
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 326
    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 327
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 329
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 330
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 331
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 332
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 334
    if-eqz v5, :cond_8

    .line 335
    add-int/2addr v4, v0

    invoke-virtual {v3, v1, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 337
    :cond_8
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    :goto_0
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-direct {v0, p0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    .line 342
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$1;

    invoke-direct {v2, p0, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$1;-><init>(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 353
    goto :goto_2

    .line 288
    :cond_9
    :goto_1
    return-void

    .line 352
    :catchall_0
    move-exception p0

    .line 354
    :goto_2
    return-void

    .line 283
    :cond_a
    :goto_3
    return-void
.end method

.method private static buildHeroUi(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 18

    .line 357
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    .line 358
    iget-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->container:Landroid/widget/FrameLayout;

    .line 359
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 361
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->getDensity(Landroid/content/Context;)F

    move-result v3

    .line 362
    invoke-static {v1}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v4

    .line 364
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    .line 365
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v6

    .line 366
    if-lez v5, :cond_0

    if-gtz v6, :cond_3

    .line 367
    :cond_0
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    .line 368
    if-eqz v5, :cond_1

    iget v6, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v6, v6

    const v7, 0x3f266666    # 0.65f

    mul-float v6, v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    goto :goto_0

    :cond_1
    const/high16 v6, 0x43f00000    # 480.0f

    invoke-static {v3, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v6

    .line 369
    :goto_0
    if-eqz v5, :cond_2

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v5, v5

    const v7, 0x3ee66666    # 0.45f

    mul-float v5, v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    goto :goto_1

    :cond_2
    const/high16 v5, 0x435c0000    # 220.0f

    invoke-static {v3, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    :goto_1
    move/from16 v17, v6

    move v6, v5

    move/from16 v5, v17

    .line 371
    :cond_3
    const/high16 v7, 0x43a00000    # 320.0f

    invoke-static {v3, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v7

    const/4 v9, 0x1

    if-lt v5, v7, :cond_5

    const/high16 v7, 0x431b0000    # 155.0f

    invoke-static {v3, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v7

    if-ge v6, v7, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v6, 0x1

    .line 373
    :goto_3
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 374
    invoke-virtual {v7, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 375
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 376
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 377
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    iget v10, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgTop:I

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v13

    const/high16 v14, 0x3fc00000    # 1.5f

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    iget v8, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v10, v13, v15, v8}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 380
    nop

    .line 381
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 383
    iput-object v7, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->heroTapTarget:Landroid/widget/FrameLayout;

    .line 386
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 387
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    sget-object v10, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 390
    iget v10, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgTop:I

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 391
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 392
    iput-object v8, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->ivBackdrop:Landroid/widget/ImageView;

    .line 395
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 396
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v15, -0x47f9f5ea

    const v9, 0x26060a16

    const v14, -0x14faf7ee

    filled-new-array {v14, v15, v9}, [I

    move-result-object v9

    invoke-direct {v10, v13, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 401
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 404
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 405
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v13, 0x10050812

    const v14, -0x19fbf8f0

    const v15, 0x20050812

    filled-new-array {v15, v13, v14}, [I

    move-result-object v13

    invoke-direct {v9, v10, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 410
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 413
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 414
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 416
    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v9

    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    iget v13, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    const/4 v14, 0x0

    invoke-static {v14, v9, v10, v13}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 417
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 420
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 421
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 422
    if-eqz v6, :cond_6

    const/high16 v13, 0x41200000    # 10.0f

    goto :goto_4

    :cond_6
    const/high16 v13, 0x41900000    # 18.0f

    :goto_4
    invoke-static {v3, v13}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v13

    .line 423
    if-eqz v6, :cond_7

    const/high16 v15, 0x41000000    # 8.0f

    goto :goto_5

    :cond_7
    const/high16 v15, 0x41600000    # 14.0f

    :goto_5
    invoke-static {v3, v15}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    .line 424
    invoke-virtual {v9, v13, v15, v13, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 425
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v13, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 430
    const/4 v15, 0x0

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 431
    const/16 v15, 0x10

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 432
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 436
    const-string v14, "\ud83d\udd25 TOP 10 DA SEMANA"

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 438
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v15, 0x1

    invoke-virtual {v10, v14, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 439
    if-eqz v6, :cond_8

    const/high16 v15, 0x41080000    # 8.5f

    goto :goto_6

    :cond_8
    const/high16 v15, 0x41280000    # 10.5f

    :goto_6
    const/4 v14, 0x2

    invoke-virtual {v10, v14, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 440
    if-eqz v6, :cond_9

    const/high16 v12, 0x40c00000    # 6.0f

    goto :goto_7

    :cond_9
    const/high16 v12, 0x41100000    # 9.0f

    :goto_7
    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    if-eqz v6, :cond_a

    const/high16 v15, 0x40c00000    # 6.0f

    goto :goto_8

    :cond_a
    const/high16 v15, 0x41100000    # 9.0f

    :goto_8
    invoke-static {v3, v15}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    move-object/from16 v16, v2

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    invoke-virtual {v10, v12, v11, v15, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 441
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v3, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    const v15, -0x1900d2ab

    const v2, -0x7f000001

    invoke-static {v15, v11, v12, v2}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 442
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 443
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvRank:Landroid/widget/TextView;

    .line 445
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 446
    const-string v11, "FILME"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 447
    const/4 v11, -0x1

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 448
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v12, 0x1

    invoke-virtual {v10, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 449
    if-eqz v6, :cond_b

    const/high16 v12, 0x41000000    # 8.0f

    goto :goto_9

    :cond_b
    const/high16 v12, 0x41180000    # 9.5f

    :goto_9
    const/4 v15, 0x2

    invoke-virtual {v10, v15, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 450
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    invoke-virtual {v10, v15, v11, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 451
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v2, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 453
    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v3, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    iput v12, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 454
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 455
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 456
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvType:Landroid/widget/TextView;

    .line 458
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 459
    const v10, -0x21fb9

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 460
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v11, 0x1

    invoke-virtual {v2, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 461
    if-eqz v6, :cond_c

    const/high16 v10, 0x41080000    # 8.5f

    goto :goto_a

    :cond_c
    const/high16 v10, 0x41200000    # 10.0f

    :goto_a
    const/4 v11, 0x2

    invoke-virtual {v2, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 462
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    const/high16 v12, 0x40200000    # 2.5f

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    invoke-virtual {v2, v11, v15, v14, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 463
    const v11, -0x4cf9f5ea

    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    const/4 v14, 0x0

    invoke-static {v11, v12, v14, v14}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 464
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 466
    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    iput v12, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 467
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    const/16 v10, 0x8

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 469
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 470
    iput-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvMeta:Landroid/widget/TextView;

    .line 472
    if-nez v6, :cond_d

    .line 473
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 474
    const-string v11, "\u2713 NA SUA LISTA"

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
    const/4 v11, -0x1

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 476
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v12, 0x1

    invoke-virtual {v2, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 477
    const/high16 v11, 0x41100000    # 9.0f

    const/4 v12, 0x2

    invoke-virtual {v2, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 478
    const/high16 v11, 0x40e00000    # 7.0f

    invoke-static {v3, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    invoke-static {v3, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    invoke-virtual {v2, v12, v15, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 479
    const v11, -0x22ef467f

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    const/4 v15, 0x0

    invoke-static {v11, v14, v15, v15}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 480
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v11, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 482
    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    iput v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 483
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 485
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    iput-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvInList:Landroid/widget/TextView;

    goto :goto_b

    .line 472
    :cond_d
    const/high16 v12, 0x40c00000    # 6.0f

    .line 488
    :goto_b
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 491
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 492
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-direct {v11, v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 496
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 497
    const-string v11, "Carregando Top 10 da Semana..."

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 498
    const/4 v11, -0x1

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 499
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v13, 0x1

    invoke-virtual {v2, v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 500
    if-eqz v6, :cond_e

    const/high16 v11, 0x41580000    # 13.5f

    goto :goto_c

    :cond_e
    const/high16 v11, 0x41980000    # 19.0f

    :goto_c
    const/4 v13, 0x2

    invoke-virtual {v2, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 501
    if-eqz v6, :cond_f

    const/4 v11, 0x2

    goto :goto_d

    :cond_f
    const/4 v11, 0x1

    :goto_d
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 502
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 503
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 504
    iput-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvTitle:Landroid/widget/TextView;

    .line 507
    const/high16 v2, 0x40800000    # 4.0f

    if-nez v6, :cond_10

    .line 508
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 509
    const v13, -0x271e10

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 510
    const/high16 v13, 0x41300000    # 11.0f

    const/4 v14, 0x2

    invoke-virtual {v11, v14, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 511
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 512
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 513
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v5, v5

    const v14, 0x3f3851ec    # 0.72f

    mul-float v5, v5, v14

    .line 514
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v14, -0x2

    invoke-direct {v13, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 515
    invoke-static {v3, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    iput v5, v13, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 516
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 518
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 519
    iput-object v11, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvOverview:Landroid/widget/TextView;

    .line 523
    :cond_10
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 524
    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 525
    const/16 v10, 0x10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 526
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v13, -0x1

    invoke-direct {v10, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 528
    if-eqz v6, :cond_11

    const/high16 v11, 0x40c00000    # 6.0f

    goto :goto_e

    :cond_11
    const/high16 v11, 0x41200000    # 10.0f

    :goto_e
    invoke-static {v3, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    iput v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 529
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 532
    const-string v11, "\u25b6  Assistir agora"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    const/4 v11, -0x1

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 534
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v13, 0x1

    invoke-virtual {v10, v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 535
    if-eqz v6, :cond_12

    const/high16 v11, 0x41180000    # 9.5f

    goto :goto_f

    :cond_12
    const/high16 v11, 0x41380000    # 11.5f

    :goto_f
    const/4 v13, 0x2

    invoke-virtual {v10, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 536
    if-eqz v6, :cond_13

    const/high16 v11, 0x41200000    # 10.0f

    goto :goto_10

    :cond_13
    const/high16 v11, 0x41600000    # 14.0f

    :goto_10
    invoke-static {v3, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    if-eqz v6, :cond_14

    const/high16 v13, 0x40800000    # 4.0f

    goto :goto_11

    :cond_14
    const/high16 v13, 0x40c00000    # 6.0f

    :goto_11
    invoke-static {v3, v13}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v13

    .line 537
    if-eqz v6, :cond_15

    const/high16 v14, 0x41200000    # 10.0f

    goto :goto_12

    :cond_15
    const/high16 v14, 0x41600000    # 14.0f

    :goto_12
    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    if-eqz v6, :cond_16

    const/high16 v15, 0x40800000    # 4.0f

    goto :goto_13

    :cond_16
    const/high16 v15, 0x40c00000    # 6.0f

    :goto_13
    invoke-static {v3, v15}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    .line 536
    invoke-virtual {v10, v11, v13, v14, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 538
    iget v11, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v13

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    const v14, -0x7f000001

    invoke-static {v11, v13, v15, v14}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 539
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 540
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvAction:Landroid/widget/TextView;

    .line 542
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 543
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-direct {v11, v14, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 547
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 548
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 549
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 550
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v11, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 552
    if-eqz v6, :cond_17

    const/high16 v14, 0x40800000    # 4.0f

    goto :goto_14

    :cond_17
    const/high16 v14, 0x41000000    # 8.0f

    :goto_14
    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    iput v2, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 553
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 554
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 555
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->dotsRow:Landroid/widget/LinearLayout;

    .line 558
    const-string v2, "\u2039"

    invoke-static {v1, v2, v4, v3, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->makeNavArrow(Landroid/app/Activity;Ljava/lang/String;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FZ)Landroid/widget/TextView;

    move-result-object v2

    .line 559
    new-instance v10, Lcom/iboupdate/HomeCatalogBannerHelper$2;

    invoke-direct {v10, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$2;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 565
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 567
    const-string v2, "\u203a"

    invoke-static {v1, v2, v4, v3, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->makeNavArrow(Landroid/app/Activity;Ljava/lang/String;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FZ)Landroid/widget/TextView;

    move-result-object v2

    .line 568
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 569
    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    iput v10, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 570
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    new-instance v6, Lcom/iboupdate/HomeCatalogBannerHelper$3;

    invoke-direct {v6, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$3;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 577
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 579
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 580
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 583
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$4;

    invoke-direct {v2, v0, v8, v3, v4}, Lcom/iboupdate/HomeCatalogBannerHelper$4;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/view/View;FLcom/iboupdate/GlobalThemeManager$ThemeSpec;)V

    invoke-virtual {v7, v2}, Landroid/widget/FrameLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 597
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$5;

    invoke-direct {v2, v0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$5;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/app/Activity;)V

    invoke-virtual {v7, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 606
    move-object/from16 v0, v16

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 607
    return-void
.end method

.method private static computeRealmSignature(Landroid/app/Activity;)I
    .locals 3

    .line 978
    const-string v0, ""

    .line 979
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v2, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceISM3U()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    .line 980
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v2

    .line 981
    if-nez v2, :cond_0

    return v1

    .line 982
    :cond_0
    invoke-virtual {v2, v0, p0}, Lcom/flextv/livestore/helper/RealmController;->getMoviesByKey(Ljava/lang/String;Z)Lio/realm/RealmResults;

    move-result-object p0

    .line 983
    invoke-virtual {v2, v0}, Lcom/flextv/livestore/helper/RealmController;->getSeriesByKey(Ljava/lang/String;)Lio/realm/RealmResults;

    move-result-object v0

    .line 984
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    mul-int/lit8 p0, p0, 0x1f

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_2
    add-int/2addr p0, v1

    return p0

    .line 985
    :catchall_1
    move-exception p0

    .line 986
    return v1
.end method

.method private static dp(FF)I
    .locals 0

    .line 1059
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

    .line 1035
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1036
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MaxViewAds"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1037
    return-object p0

    .line 1039
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 1040
    check-cast p0, Landroid/view/ViewGroup;

    .line 1041
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1042
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->findMaxViewAds(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 1043
    if-eqz v2, :cond_2

    return-object v2

    .line 1041
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1046
    :cond_3
    return-object v0
.end method

.method private static formatFloatRating(F)Ljava/lang/String;
    .locals 2

    .line 1030
    const/high16 v0, 0x41200000    # 10.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1031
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

    .line 1017
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 1018
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1019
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

    .line 1021
    :cond_1
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 1022
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_2

    return-object v0

    .line 1023
    :cond_2
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1024
    :catchall_0
    move-exception v1

    .line 1025
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_3

    move-object v0, p0

    :cond_3
    return-object v0

    .line 1019
    :cond_4
    :goto_0
    return-object v0
.end method

.method private static getDensity(Landroid/content/Context;)F
    .locals 2

    .line 1051
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 1052
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1054
    :cond_0
    goto :goto_0

    .line 1053
    :catchall_0
    move-exception p0

    .line 1055
    :goto_0
    const/high16 p0, 0x40000000    # 2.0f

    return p0
.end method

.method private static getOrFetchWeeklyTrending(Ljava/lang/String;)Ljava/util/List;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;",
            ">;"
        }
    .end annotation

    .line 745
    move-object/from16 v1, p0

    const-string v2, "null"

    const-string v3, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 746
    sget-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedLang:Ljava/lang/String;

    .line 747
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-wide v6, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdbTime:J

    sub-long v6, v4, v6

    const-wide/32 v8, 0x1b7740

    cmp-long v0, v6, v8

    if-gez v0, :cond_0

    .line 749
    sget-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    return-object v0

    .line 752
    :cond_0
    sget-object v0, Lcom/flextv/livestore/apps/Constants;->IMDB_KEY:Ljava/lang/String;

    .line 753
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x8

    if-ge v6, v7, :cond_1

    goto :goto_0

    :cond_1
    move-object v6, v0

    goto :goto_1

    .line 754
    :cond_2
    :goto_0
    const-string v0, "d96abf17668601f56b3d7b8336a61933"

    move-object v6, v0

    .line 757
    :goto_1
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 758
    const/4 v9, 0x1

    :goto_2
    const/4 v0, 0x2

    if-gt v9, v0, :cond_19

    .line 759
    nop

    .line 760
    nop

    .line 762
    const/4 v10, 0x0

    :try_start_0
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "https://api.themoviedb.org/3/trending/all/week?api_key="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "&language="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "&page="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 764
    new-instance v12, Ljava/net/URL;

    invoke-direct {v12, v11}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 765
    invoke-virtual {v12}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v11

    check-cast v11, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 766
    :try_start_1
    const-string v12, "GET"

    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 767
    const/16 v12, 0x1b58

    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 768
    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 769
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    const/16 v13, 0xc8

    if-eq v12, v13, :cond_4

    .line 820
    nop

    .line 821
    if-eqz v11, :cond_3

    :try_start_2
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 770
    move-object/from16 v27, v2

    move-object/from16 v26, v6

    goto/16 :goto_15

    .line 821
    :cond_3
    :goto_3
    move-object/from16 v27, v2

    move-object/from16 v26, v6

    goto/16 :goto_15

    .line 772
    :cond_4
    :try_start_3
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    .line 773
    new-instance v13, Ljava/io/BufferedReader;

    new-instance v14, Ljava/io/InputStreamReader;

    const-string v15, "UTF-8"

    invoke-direct {v14, v12, v15}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v13, v14}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    .line 774
    :try_start_4
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 776
    :goto_4
    invoke-virtual {v13}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_5

    .line 777
    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 779
    :cond_5
    new-instance v12, Lorg/json/JSONObject;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v12, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 780
    const-string v10, "results"

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 781
    if-nez v10, :cond_6

    .line 820
    :try_start_5
    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    .line 821
    :goto_5
    if-eqz v11, :cond_3

    :try_start_6
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 781
    move-object/from16 v27, v2

    move-object/from16 v26, v6

    goto/16 :goto_15

    .line 783
    :cond_6
    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_6
    :try_start_7
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_16

    .line 784
    invoke-virtual {v10, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 785
    if-nez v15, :cond_7

    move-object/from16 v27, v2

    move-object/from16 v26, v6

    move-object/from16 v28, v10

    move-object v12, v11

    const/4 v6, 0x0

    goto/16 :goto_f

    .line 786
    :cond_7
    const-string v8, "media_type"

    invoke-virtual {v15, v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 788
    const-string v0, "movie"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 789
    const/16 v17, 0x0

    goto :goto_7

    .line 790
    :cond_8
    const-string v0, "tv"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 791
    const/16 v17, 0x1

    .line 795
    :goto_7
    const-string v0, "id"

    invoke-virtual {v15, v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v18

    .line 796
    if-eqz v17, :cond_9

    const-string v0, "name"

    goto :goto_8

    :cond_9
    const-string v0, "title"

    :goto_8
    invoke-virtual {v15, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 797
    if-eqz v17, :cond_a

    const-string v8, "original_name"

    goto :goto_9

    :cond_a
    const-string v8, "original_title"

    :goto_9
    invoke-virtual {v15, v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 798
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_b

    move-object v0, v8

    .line 799
    :cond_b
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_c

    move-object/from16 v27, v2

    move-object/from16 v26, v6

    move-object/from16 v28, v10

    move-object v12, v11

    const/4 v6, 0x0

    goto/16 :goto_f

    .line 801
    :cond_c
    const-string v12, "backdrop_path"

    invoke-virtual {v15, v12, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 802
    move-object/from16 v26, v6

    :try_start_8
    const-string v6, "poster_path"

    invoke-virtual {v15, v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 803
    invoke-virtual {v2, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_d

    move-object v12, v3

    .line 804
    :cond_d
    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v16, :cond_e

    move-object v6, v3

    .line 805
    :cond_e
    move-object/from16 v27, v2

    :try_start_9
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    move-object/from16 v28, v10

    const/4 v10, 0x2

    if-le v2, v10, :cond_f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://image.tmdb.org/t/p/w1280"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v24, v2

    goto :goto_a

    :cond_f
    move-object/from16 v24, v3

    .line 806
    :goto_a
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v10, 0x2

    if-le v2, v10, :cond_10

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "https://image.tmdb.org/t/p/w780"

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v25, v2

    goto :goto_b

    :cond_10
    move-object/from16 v25, v3

    .line 807
    :goto_b
    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_11

    move-object v12, v11

    const/4 v6, 0x0

    goto/16 :goto_f

    .line 809
    :cond_11
    const-string v2, "overview"

    invoke-virtual {v15, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v21

    .line 810
    if-eqz v17, :cond_12

    const-string v2, "first_air_date"

    goto :goto_c

    :cond_12
    const-string v2, "release_date"

    :goto_c
    invoke-virtual {v15, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 811
    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v12, 0x4

    if-lt v6, v12, :cond_13

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v22, v2

    goto :goto_d

    :cond_13
    const/4 v6, 0x0

    move-object/from16 v22, v3

    .line 812
    :goto_d
    const-string v2, "vote_average"
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    move-object v12, v11

    const-wide/16 v10, 0x0

    :try_start_a
    invoke-virtual {v15, v2, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    .line 813
    const-wide v19, 0x3fb999999999999aL    # 0.1

    cmpl-double v2, v10, v19

    if-lez v2, :cond_14

    double-to-float v2, v10

    invoke-static {v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v2

    goto :goto_e

    :cond_14
    move-object/from16 v23, v3

    .line 815
    :goto_e
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v16, v2

    invoke-direct/range {v16 .. v25}, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_f

    .line 818
    :catchall_3
    move-exception v0

    goto :goto_12

    :catchall_4
    move-exception v0

    goto :goto_11

    :catchall_5
    move-exception v0

    move-object/from16 v27, v2

    goto :goto_11

    .line 790
    :cond_15
    move-object/from16 v27, v2

    move-object/from16 v26, v6

    move-object/from16 v28, v10

    move-object v12, v11

    const/4 v6, 0x0

    .line 783
    :goto_f
    add-int/lit8 v14, v14, 0x1

    move-object v11, v12

    move-object/from16 v6, v26

    move-object/from16 v2, v27

    move-object/from16 v10, v28

    const/4 v0, 0x2

    const/4 v12, 0x0

    goto/16 :goto_6

    .line 820
    :cond_16
    move-object/from16 v27, v2

    move-object/from16 v26, v6

    move-object v12, v11

    :try_start_b
    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto :goto_10

    :catchall_6
    move-exception v0

    .line 821
    :goto_10
    if-eqz v12, :cond_18

    :try_start_c
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    goto :goto_15

    .line 818
    :catchall_7
    move-exception v0

    move-object/from16 v27, v2

    move-object/from16 v26, v6

    :goto_11
    move-object v12, v11

    :goto_12
    move-object v10, v13

    goto :goto_13

    :catchall_8
    move-exception v0

    move-object/from16 v27, v2

    move-object/from16 v26, v6

    move-object v12, v11

    goto :goto_13

    :catchall_9
    move-exception v0

    move-object/from16 v27, v2

    move-object/from16 v26, v6

    move-object v12, v10

    .line 820
    :goto_13
    if-eqz v10, :cond_17

    :try_start_d
    invoke-virtual {v10}, Ljava/io/BufferedReader;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    goto :goto_14

    :catchall_a
    move-exception v0

    .line 821
    :cond_17
    :goto_14
    if-eqz v12, :cond_18

    :try_start_e
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    goto :goto_15

    :catchall_b
    move-exception v0

    .line 822
    nop

    .line 758
    :cond_18
    :goto_15
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v6, v26

    move-object/from16 v2, v27

    goto/16 :goto_2

    .line 825
    :cond_19
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1a

    .line 826
    sput-object v7, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    .line 827
    sput-wide v4, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdbTime:J

    .line 828
    sput-object v1, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedLang:Ljava/lang/String;

    .line 830
    :cond_1a
    return-object v7
.end method

.method private static loadAndBindTop10(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 15

    .line 636
    iget-object v8, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    .line 637
    const/4 v6, 0x1

    iput-boolean v6, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->loadedOnce:Z

    .line 640
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 641
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 642
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 643
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 644
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 646
    move-object v0, v8

    move-object v1, v7

    move-object v2, v9

    move-object v3, v10

    move-object v4, v11

    move-object v5, v12

    invoke-static/range {v0 .. v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->snapshotLocalRealm(Landroid/app/Activity;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)V

    .line 649
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 650
    iput-object v12, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    .line 651
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v6}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->showSlide(IZ)V

    .line 654
    :cond_0
    invoke-static {v8}, Lcom/iboupdate/HomeCatalogBannerHelper;->resolveTmdbLang(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 655
    new-instance v13, Ljava/lang/Thread;

    new-instance v14, Lcom/iboupdate/HomeCatalogBannerHelper$7;

    move-object v0, v14

    move-object v2, v7

    move-object v3, v9

    move-object v4, v10

    move-object v5, v11

    move-object v6, v12

    move-object v7, p0

    invoke-direct/range {v0 .. v8}, Lcom/iboupdate/HomeCatalogBannerHelper$7;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/app/Activity;)V

    invoke-direct {v13, v14}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 675
    invoke-virtual {v13}, Ljava/lang/Thread;->start()V

    .line 676
    return-void
.end method

.method private static makeNavArrow(Landroid/app/Activity;Ljava/lang/String;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FZ)Landroid/widget/TextView;
    .locals 3

    .line 612
    if-eqz p4, :cond_0

    const/high16 v0, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41e00000    # 28.0f

    :goto_0
    invoke-static {p3, v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v0

    .line 613
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 614
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 615
    const/4 p0, -0x1

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 616
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v1, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 617
    if-eqz p4, :cond_1

    const/high16 p0, 0x41500000    # 13.0f

    goto :goto_1

    :cond_1
    const/high16 p0, 0x41800000    # 16.0f

    :goto_1
    const/4 p4, 0x2

    invoke-virtual {v1, p4, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 618
    const/16 p0, 0x11

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 619
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 620
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 621
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 622
    div-int/lit8 p0, v0, 0x2

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p3, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result p1

    const p4, 0x70ffffff

    const v2, -0x47f1e9d8

    invoke-static {v2, p0, p1, p4}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 623
    new-instance p0, Lcom/iboupdate/HomeCatalogBannerHelper$6;

    invoke-direct {p0, p2, v0, p3}, Lcom/iboupdate/HomeCatalogBannerHelper$6;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;IF)V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 632
    return-object v1
.end method

.method private static mergeTop10(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;",
            ">;"
        }
    .end annotation

    .line 685
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 686
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 688
    if-eqz v0, :cond_d

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_d

    .line 689
    const/4 v8, 0x0

    :goto_0
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_d

    .line 690
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;

    .line 691
    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->backdropUrl:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x4

    if-le v10, v11, :cond_0

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->backdropUrl:Ljava/lang/String;

    goto :goto_1

    :cond_0
    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->posterUrl:Ljava/lang/String;

    :goto_1
    move-object/from16 v19, v10

    .line 692
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v10

    if-gt v10, v11, :cond_1

    move-object/from16 v7, p3

    goto/16 :goto_5

    .line 694
    :cond_1
    iget-boolean v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->isSeries:Z

    const/4 v11, 0x0

    if-nez v10, :cond_7

    .line 695
    nop

    .line 696
    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_2

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    move-object/from16 v15, p1

    invoke-interface {v15, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    goto :goto_2

    :cond_2
    move-object/from16 v15, p1

    .line 697
    :goto_2
    if-nez v11, :cond_3

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    invoke-static {v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->normalizeTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    .line 698
    :cond_3
    if-nez v11, :cond_4

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->origTitle:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_4

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->origTitle:Ljava/lang/String;

    invoke-static {v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->normalizeTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    .line 700
    :cond_4
    if-eqz v11, :cond_5

    .line 701
    new-instance v10, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    iget-object v14, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    iget-object v13, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    iget-object v12, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    iget-object v9, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    iget-object v7, v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->id:Ljava/lang/String;

    iget-object v6, v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->name:Ljava/lang/String;

    iget-object v11, v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->extra:Ljava/lang/String;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x1

    move-object/from16 v18, v12

    move-object v12, v10

    move-object/from16 v21, v13

    move/from16 v13, v16

    move-object/from16 v16, v14

    move/from16 v14, v17

    move-object/from16 v15, v16

    move-object/from16 v16, v21

    move-object/from16 v17, v18

    move-object/from16 v18, v9

    move-object/from16 v21, v7

    move-object/from16 v22, v6

    move-object/from16 v23, v11

    invoke-direct/range {v12 .. v23}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 703
    :cond_5
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0xa

    if-ge v6, v7, :cond_6

    .line 704
    new-instance v6, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    iget-object v15, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    iget-object v7, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    iget-object v11, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    iget-object v9, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    const-string v23, ""

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v20, 0x0

    const-string v21, ""

    move-object v12, v6

    move-object/from16 v16, v7

    move-object/from16 v17, v10

    move-object/from16 v18, v11

    move-object/from16 v22, v9

    invoke-direct/range {v12 .. v23}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 707
    :cond_6
    :goto_3
    move-object/from16 v7, p3

    goto/16 :goto_5

    .line 708
    :cond_7
    nop

    .line 709
    iget-object v6, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_8

    iget-object v6, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    move-object/from16 v7, p3

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    goto :goto_4

    :cond_8
    move-object/from16 v7, p3

    .line 710
    :goto_4
    if-nez v11, :cond_9

    iget-object v6, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    invoke-static {v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->normalizeTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    .line 711
    :cond_9
    if-nez v11, :cond_a

    iget-object v6, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->origTitle:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_a

    iget-object v6, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->origTitle:Ljava/lang/String;

    invoke-static {v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->normalizeTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    .line 713
    :cond_a
    if-eqz v11, :cond_b

    .line 714
    new-instance v6, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    iget-object v15, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    iget-object v14, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    iget-object v9, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    iget-object v13, v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->id:Ljava/lang/String;

    iget-object v12, v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->name:Ljava/lang/String;

    iget-object v11, v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;->extra:Ljava/lang/String;

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v20, 0x1

    move-object/from16 v22, v12

    move-object v12, v6

    move-object/from16 v21, v13

    move/from16 v13, v16

    move-object/from16 v18, v14

    move/from16 v14, v17

    move-object/from16 v16, v10

    move-object/from16 v17, v18

    move-object/from16 v18, v9

    move-object/from16 v23, v11

    invoke-direct/range {v12 .. v23}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 716
    :cond_b
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    const/16 v10, 0xa

    if-ge v6, v10, :cond_c

    .line 717
    new-instance v6, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    iget-object v15, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    iget-object v10, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    iget-object v11, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    iget-object v14, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    iget-object v9, v9, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    const-string v23, ""

    const/4 v13, 0x0

    const/16 v16, 0x1

    const/16 v20, 0x0

    const-string v21, ""

    move-object v12, v6

    move-object/from16 v18, v14

    move/from16 v14, v16

    move-object/from16 v16, v10

    move-object/from16 v17, v11

    move-object/from16 v22, v9

    invoke-direct/range {v12 .. v23}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 689
    :cond_c
    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 724
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 725
    const/4 v1, 0x0

    :goto_6
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_e

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v6, 0xa

    if-ge v2, v6, :cond_e

    .line 726
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 725
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 728
    :cond_e
    const/4 v1, 0x0

    :goto_7
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_f

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v4, 0xa

    if-ge v2, v4, :cond_f

    .line 729
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 728
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 731
    :cond_f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_10

    if-eqz v3, :cond_10

    .line 732
    const/4 v1, 0x0

    :goto_8
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_10

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v4, 0xa

    if-ge v2, v4, :cond_10

    .line 733
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 732
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 738
    :cond_10
    const/4 v7, 0x0

    :goto_9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_11

    .line 739
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    add-int/lit8 v7, v7, 0x1

    iput v7, v1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rank:I

    .line 738
    goto :goto_9

    .line 741
    :cond_11
    return-object v0
.end method

.method private static normalizeTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 991
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 992
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 994
    const-string v1, "\\([^)]*\\)"

    const-string v2, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 995
    const-string v1, "\\[[^\\]]*\\]"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 996
    const-string v1, "(?i)\\b(4k|uhd|fhd|hd|sd|dub|dublado|leg|legendado|dual|cam|ts)\\b"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 998
    :try_start_0
    sget-object v1, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\\p{InCombiningDiacriticalMarks}+"

    invoke-virtual {v1, v3, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1000
    goto :goto_0

    .line 999
    :catchall_0
    move-exception v0

    .line 1001
    :goto_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]+"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1002
    return-object p0
.end method

.method private static openBannerItem(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;)V
    .locals 10

    .line 915
    :try_start_0
    iget-boolean v0, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v1, "category_id"

    const-string v2, "category_name"

    const-string v3, "series_id"

    const-string v4, "stream_id"

    const-string v5, "name"

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v0, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 916
    iget-boolean v0, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->isSeries:Z

    if-eqz v0, :cond_0

    .line 917
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/flextv/livestore/activities/SeriesInfoActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 918
    iget-object v2, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localId:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 919
    iget-object v2, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    invoke-virtual {v0, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 920
    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localExtra:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 921
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 922
    goto :goto_0

    .line 923
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/flextv/livestore/activities/MovieInfoActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 924
    iget-object v1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localId:Ljava/lang/String;

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 925
    iget-object v1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 926
    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localExtra:Ljava/lang/String;

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 927
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 929
    :goto_0
    return-void

    .line 933
    :cond_1
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v0

    .line 934
    const/4 v6, 0x0

    if-eqz v0, :cond_b

    iget-object v7, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->title:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x3

    if-lt v7, v8, :cond_b

    .line 935
    iget-object v7, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->title:Ljava/lang/String;

    .line 936
    const/16 v8, 0x3a

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 937
    const/4 v9, 0x4

    if-lt v8, v9, :cond_2

    .line 938
    invoke-virtual {v7, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 940
    :cond_2
    iget-boolean v8, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->isSeries:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v9, ""

    if-eqz v8, :cond_7

    .line 941
    :try_start_2
    invoke-virtual {v0, v7}, Lcom/flextv/livestore/helper/RealmController;->getSeriesByKey(Ljava/lang/String;)Lio/realm/RealmResults;

    move-result-object v0

    .line 942
    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_6

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 943
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/flextv/livestore/models/SeriesModel;

    .line 944
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/flextv/livestore/activities/SeriesInfoActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 945
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v9

    :goto_1
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 946
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_4
    move-object v2, v9

    :goto_2
    invoke-virtual {v0, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 947
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v9

    :cond_5
    invoke-virtual {v0, v1, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 948
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 949
    return-void

    .line 951
    :cond_6
    goto :goto_6

    .line 952
    :cond_7
    nop

    .line 953
    :try_start_3
    new-instance v1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceISM3U()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    const/4 v1, 0x0

    .line 954
    :goto_3
    :try_start_4
    invoke-virtual {v0, v7, v1}, Lcom/flextv/livestore/helper/RealmController;->getMoviesByKey(Ljava/lang/String;Z)Lio/realm/RealmResults;

    move-result-object v0

    .line 955
    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_b

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 956
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/flextv/livestore/models/MovieModel;

    .line 957
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/flextv/livestore/activities/MovieInfoActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 958
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_8
    move-object v1, v9

    :goto_4
    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 959
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_9
    move-object v1, v9

    :goto_5
    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 960
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v9

    :cond_a
    invoke-virtual {v0, v2, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 961
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 962
    return-void

    .line 968
    :cond_b
    :goto_6
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/flextv/livestore/activities/SearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 969
    const-string v1, "is_live"

    invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 970
    const-string v1, "search_key"

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 971
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 973
    goto :goto_7

    .line 972
    :catchall_1
    move-exception p0

    .line 974
    :goto_7
    return-void
.end method

.method private static resolveTmdbLang(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 1007
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 1008
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "en-US"

    return-object p0

    .line 1009
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "es-ES"

    return-object p0

    .line 1010
    :cond_1
    const-string v0, "fr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "fr-FR"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1012
    :cond_2
    goto :goto_0

    .line 1011
    :catchall_0
    move-exception p0

    .line 1013
    :goto_0
    const-string p0, "pt-BR"

    return-object p0
.end method

.method private static snapshotLocalRealm(Landroid/app/Activity;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)V
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;",
            ">;",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;",
            ">;)V"
        }
    .end annotation

    .line 841
    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const-string v4, ""

    .line 843
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    move-object/from16 v6, p0

    invoke-direct {v0, v6}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceISM3U()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 845
    goto :goto_0

    .line 844
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 846
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v6

    .line 847
    if-nez v6, :cond_0

    return-void

    .line 849
    :cond_0
    invoke-virtual {v6, v4, v0}, Lcom/flextv/livestore/helper/RealmController;->getMoviesByKey(Ljava/lang/String;Z)Lio/realm/RealmResults;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 850
    const-string v7, "0"

    const-string v8, "http"

    const/4 v9, 0x1

    if-eqz v0, :cond_9

    .line 851
    :try_start_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v10

    .line 852
    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_6

    .line 853
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/flextv/livestore/models/MovieModel;

    .line 854
    if-nez v12, :cond_1

    move-object/from16 v12, p1

    goto :goto_3

    .line 855
    :cond_1
    invoke-virtual {v12}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v13

    .line 856
    if-eqz v13, :cond_4

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_2

    move-object/from16 v12, p1

    goto :goto_3

    .line 857
    :cond_2
    new-instance v14, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    invoke-virtual {v12}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v14, v15, v13, v5}, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 858
    invoke-virtual {v12}, Lcom/flextv/livestore/models/MovieModel;->getTmdb_id()Ljava/lang/String;

    move-result-object v5

    .line 859
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    .line 860
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v12, p1

    invoke-interface {v12, v5, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 859
    :cond_3
    move-object/from16 v12, p1

    .line 862
    :goto_2
    invoke-static {v13}, Lcom/iboupdate/HomeCatalogBannerHelper;->normalizeTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 863
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v13

    if-le v13, v9, :cond_5

    invoke-interface {v1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    .line 864
    invoke-interface {v1, v5, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 856
    :cond_4
    move-object/from16 v12, p1

    .line 852
    :cond_5
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 867
    :cond_6
    sub-int/2addr v10, v9

    :goto_4
    if-ltz v10, :cond_9

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v1

    const/4 v5, 0x5

    if-ge v1, v5, :cond_9

    .line 868
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flextv/livestore/models/MovieModel;

    .line 869
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_7

    goto :goto_5

    .line 870
    :cond_7
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v5

    .line 871
    if-eqz v5, :cond_8

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 872
    new-instance v11, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v12

    add-int/lit8 v18, v12, 0x1

    .line 873
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v20

    const-string v21, ""

    const-string v22, ""

    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getRating()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatRating(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v24

    .line 874
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v28

    const/16 v19, 0x0

    const/16 v25, 0x1

    move-object/from16 v17, v11

    invoke-direct/range {v17 .. v28}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 872
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 867
    :cond_8
    :goto_5
    add-int/lit8 v10, v10, -0x1

    goto :goto_4

    .line 879
    :cond_9
    invoke-virtual {v6, v4}, Lcom/flextv/livestore/helper/RealmController;->getSeriesByKey(Ljava/lang/String;)Lio/realm/RealmResults;

    move-result-object v0

    .line 880
    if-eqz v0, :cond_13

    .line 881
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 882
    const/4 v5, 0x0

    :goto_6
    if-ge v5, v1, :cond_f

    .line 883
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/flextv/livestore/models/SeriesModel;

    .line 884
    if-nez v6, :cond_a

    move-object/from16 v12, p3

    goto :goto_8

    .line 885
    :cond_a
    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v10

    .line 886
    if-eqz v10, :cond_d

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_b

    move-object/from16 v12, p3

    goto :goto_8

    .line 887
    :cond_b
    new-instance v11, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v10, v13}, Lcom/iboupdate/HomeCatalogBannerHelper$LocalMatch;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 888
    invoke-virtual {v6}, Lcom/flextv/livestore/models/SeriesModel;->getTmdb()Ljava/lang/String;

    move-result-object v6

    .line 889
    if-eqz v6, :cond_c

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_c

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_c

    .line 890
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v12, p3

    invoke-interface {v12, v6, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 889
    :cond_c
    move-object/from16 v12, p3

    .line 892
    :goto_7
    invoke-static {v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->normalizeTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 893
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v9, :cond_e

    invoke-interface {v2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    .line 894
    invoke-interface {v2, v6, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 886
    :cond_d
    move-object/from16 v12, p3

    .line 882
    :cond_e
    :goto_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 897
    :cond_f
    sub-int/2addr v1, v9

    :goto_9
    if-ltz v1, :cond_13

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v2

    const/16 v5, 0xa

    if-ge v2, v5, :cond_13

    .line 898
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flextv/livestore/models/SeriesModel;

    .line 899
    if-eqz v2, :cond_12

    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_10

    goto :goto_b

    .line 900
    :cond_10
    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getStream_icon()Ljava/lang/String;

    move-result-object v5

    .line 901
    if-eqz v5, :cond_12

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_12

    .line 902
    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_11

    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v6

    invoke-static {v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v16, v6

    goto :goto_a

    :cond_11
    move-object/from16 v16, v4

    .line 903
    :goto_a
    new-instance v6, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v11, v7, 0x1

    .line 904
    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    const-string v14, ""

    const-string v15, ""

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v17

    .line 905
    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v2}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v21

    const/4 v12, 0x1

    const/16 v18, 0x1

    move-object v10, v6

    invoke-direct/range {v10 .. v21}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 897
    :cond_12
    :goto_b
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    .line 910
    :cond_13
    goto :goto_c

    .line 909
    :catchall_1
    move-exception v0

    .line 911
    :goto_c
    return-void
.end method
