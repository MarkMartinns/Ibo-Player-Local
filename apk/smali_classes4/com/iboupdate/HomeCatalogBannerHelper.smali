.class public Lcom/iboupdate/HomeCatalogBannerHelper;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;,
        Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;,
        Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;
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

    .line 57
    const/4 v0, 0x0

    sput-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    .line 58
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdbTime:J

    .line 59
    const-string v0, ""

    sput-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedLang:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)F
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->getDensity(Landroid/content/Context;)F

    move-result p0

    return p0
.end method

.method static synthetic access$100(FF)I
    .locals 0

    .line 50
    invoke-static {p0, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->buildHeroUi(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    return-void
.end method

.method static synthetic access$300(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->loadTop10Async(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;)V
    .locals 0

    .line 50
    invoke-static {p0, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->openBannerItem(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;)V

    return-void
.end method

.method static synthetic access$500(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->getOrFetchWeeklyTrending(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/util/List;Lio/realm/RealmConfiguration;)Ljava/util/List;
    .locals 0

    .line 50
    invoke-static {p0, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->buildTop10InBackground(Ljava/util/List;Lio/realm/RealmConfiguration;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static attachOrRefresh(Landroid/app/Activity;)V
    .locals 7

    .line 265
    const-string v0, "ibo_top10_hero_banner"

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 269
    :cond_0
    const v1, 0x1020002

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 270
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_8

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_1

    .line 273
    :cond_1
    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 274
    if-nez v1, :cond_2

    .line 275
    return-void

    .line 279
    :cond_2
    invoke-virtual {v1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 280
    return-void

    .line 283
    :cond_3
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->findMaxViewAds(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 284
    if-nez v1, :cond_4

    .line 285
    return-void

    .line 288
    :cond_4
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    .line 289
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_5

    .line 290
    return-void

    .line 292
    :cond_5
    check-cast v3, Landroid/view/ViewGroup;

    .line 294
    instance-of v4, v1, Landroid/widget/FrameLayout;

    const/4 v5, 0x1

    if-eqz v4, :cond_6

    .line 296
    check-cast v1, Landroid/widget/FrameLayout;

    .line 297
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 298
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 299
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 300
    invoke-virtual {v1, v5}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 301
    invoke-virtual {v1, v5}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 302
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 303
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->bringToFront()V

    goto :goto_0

    .line 305
    :cond_6
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 306
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 307
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 308
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 310
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 311
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 312
    invoke-virtual {v1, v5}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 313
    invoke-virtual {v1, v5}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 315
    if-eqz v6, :cond_7

    .line 316
    invoke-virtual {v3, v1, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 318
    :cond_7
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 323
    :goto_0
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;

    invoke-direct {v0, p0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    .line 324
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$1;

    invoke-direct {v2, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$1;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 334
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$2;

    invoke-direct {v2, p0, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$2;-><init>(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    goto :goto_2

    .line 271
    :cond_8
    :goto_1
    return-void

    .line 344
    :catchall_0
    move-exception p0

    .line 346
    :goto_2
    return-void

    .line 266
    :cond_9
    :goto_3
    return-void
.end method

.method private static buildHeroUi(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 18

    .line 349
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    .line 350
    iget-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->container:Landroid/widget/FrameLayout;

    .line 351
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 353
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->getDensity(Landroid/content/Context;)F

    move-result v3

    .line 354
    invoke-static {v1}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v4

    .line 356
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    .line 357
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v6

    .line 358
    if-lez v5, :cond_0

    if-gtz v6, :cond_3

    .line 359
    :cond_0
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    .line 360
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

    .line 361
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

    .line 363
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

    .line 365
    :goto_3
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 366
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 367
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 368
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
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

    .line 371
    nop

    .line 372
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 376
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 377
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    sget-object v10, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 380
    iget v10, v4, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgTop:I

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 381
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 382
    iput-object v8, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->ivBackdrop:Landroid/widget/ImageView;

    .line 385
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 386
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v15, -0x4ff9f5ea

    const v9, 0x22060a16

    const v14, -0x14faf7ee

    filled-new-array {v14, v15, v9}, [I

    move-result-object v9

    invoke-direct {v10, v13, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 391
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 394
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 395
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v13, 0xc050812

    const v14, -0x19fbf8f0

    const v15, 0x18050812

    filled-new-array {v15, v13, v14}, [I

    move-result-object v13

    invoke-direct {v9, v10, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 400
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 403
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 404
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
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

    .line 407
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 410
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 411
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 412
    if-eqz v6, :cond_6

    const/high16 v13, 0x41200000    # 10.0f

    goto :goto_4

    :cond_6
    const/high16 v13, 0x41900000    # 18.0f

    :goto_4
    invoke-static {v3, v13}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v13

    .line 413
    if-eqz v6, :cond_7

    const/high16 v15, 0x41000000    # 8.0f

    goto :goto_5

    :cond_7
    const/high16 v15, 0x41600000    # 14.0f

    :goto_5
    invoke-static {v3, v15}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v15

    .line 414
    invoke-virtual {v9, v13, v15, v13, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 415
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v13, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 419
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 420
    const/4 v15, 0x0

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 421
    const/16 v15, 0x10

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 422
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 426
    const-string v14, "\ud83d\udd25 TOP 10 DA SEMANA"

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 427
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 428
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v15, 0x1

    invoke-virtual {v10, v14, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 429
    if-eqz v6, :cond_8

    const/high16 v15, 0x41080000    # 8.5f

    goto :goto_6

    :cond_8
    const/high16 v15, 0x41280000    # 10.5f

    :goto_6
    const/4 v14, 0x2

    invoke-virtual {v10, v14, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 430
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

    .line 431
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

    .line 432
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 433
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvRank:Landroid/widget/TextView;

    .line 435
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 436
    const-string v11, "FILME"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    const/4 v11, -0x1

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 438
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v12, 0x1

    invoke-virtual {v10, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 439
    if-eqz v6, :cond_b

    const/high16 v12, 0x41000000    # 8.0f

    goto :goto_9

    :cond_b
    const/high16 v12, 0x41180000    # 9.5f

    :goto_9
    const/4 v15, 0x2

    invoke-virtual {v10, v15, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 440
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

    .line 441
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v2, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 443
    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v3, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    iput v12, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 444
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 445
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 446
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvType:Landroid/widget/TextView;

    .line 448
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 449
    const v10, -0x21fb9

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 450
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v11, 0x1

    invoke-virtual {v2, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 451
    if-eqz v6, :cond_c

    const/high16 v10, 0x41080000    # 8.5f

    goto :goto_a

    :cond_c
    const/high16 v10, 0x41200000    # 10.0f

    :goto_a
    const/4 v11, 0x2

    invoke-virtual {v2, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 452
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

    .line 453
    const v11, -0x4cf9f5ea

    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    const/4 v14, 0x0

    invoke-static {v11, v12, v14, v14}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 454
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 456
    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v12

    iput v12, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 457
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    const/16 v10, 0x8

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 459
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 460
    iput-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvMeta:Landroid/widget/TextView;

    .line 462
    if-nez v6, :cond_d

    .line 463
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 464
    const-string v11, "\u2713 NA SUA LISTA"

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 465
    const/4 v11, -0x1

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 466
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v12, 0x1

    invoke-virtual {v2, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 467
    const/high16 v11, 0x41100000    # 9.0f

    const/4 v12, 0x2

    invoke-virtual {v2, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 468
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

    .line 469
    const v11, -0x22ef467f

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    const/4 v15, 0x0

    invoke-static {v11, v14, v15, v15}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 470
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v11, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 472
    invoke-static {v3, v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v14

    iput v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 473
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 475
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 476
    iput-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvInList:Landroid/widget/TextView;

    goto :goto_b

    .line 462
    :cond_d
    const/high16 v12, 0x40c00000    # 6.0f

    .line 478
    :goto_b
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 480
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 481
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-direct {v11, v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 482
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 484
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 485
    const-string v11, "Carregando Top 10 da Semana..."

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 486
    const/4 v11, -0x1

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 487
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v13, 0x1

    invoke-virtual {v2, v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 488
    if-eqz v6, :cond_e

    const/high16 v11, 0x41580000    # 13.5f

    goto :goto_c

    :cond_e
    const/high16 v11, 0x41980000    # 19.0f

    :goto_c
    const/4 v13, 0x2

    invoke-virtual {v2, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 489
    if-eqz v6, :cond_f

    const/4 v11, 0x2

    goto :goto_d

    :cond_f
    const/4 v11, 0x1

    :goto_d
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 490
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 491
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 492
    iput-object v2, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvTitle:Landroid/widget/TextView;

    .line 494
    const/high16 v2, 0x40800000    # 4.0f

    if-nez v6, :cond_10

    .line 495
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 496
    const v13, -0x271e10

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 497
    const/high16 v13, 0x41300000    # 11.0f

    const/4 v14, 0x2

    invoke-virtual {v11, v14, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 498
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 499
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 500
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v5, v5

    const v14, 0x3f3851ec    # 0.72f

    mul-float v5, v5, v14

    .line 501
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v14, -0x2

    invoke-direct {v13, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 502
    invoke-static {v3, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v5

    iput v5, v13, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 503
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 505
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 506
    iput-object v11, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvOverview:Landroid/widget/TextView;

    .line 509
    :cond_10
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 510
    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 511
    const/16 v10, 0x10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 512
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v13, -0x1

    invoke-direct {v10, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 514
    if-eqz v6, :cond_11

    const/high16 v11, 0x40c00000    # 6.0f

    goto :goto_e

    :cond_11
    const/high16 v11, 0x41200000    # 10.0f

    :goto_e
    invoke-static {v3, v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v11

    iput v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 515
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 518
    const-string v11, "\u25b6  Assistir agora"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 519
    const/4 v11, -0x1

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 520
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v13, 0x1

    invoke-virtual {v10, v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 521
    if-eqz v6, :cond_12

    const/high16 v11, 0x41180000    # 9.5f

    goto :goto_f

    :cond_12
    const/high16 v11, 0x41380000    # 11.5f

    :goto_f
    const/4 v13, 0x2

    invoke-virtual {v10, v13, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 522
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

    .line 523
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

    .line 522
    invoke-virtual {v10, v11, v13, v14, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 524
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

    .line 525
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvAction:Landroid/widget/TextView;

    .line 528
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 529
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-direct {v11, v14, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 532
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 533
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 534
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 535
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v11, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 537
    if-eqz v6, :cond_17

    const/high16 v14, 0x40800000    # 4.0f

    goto :goto_14

    :cond_17
    const/high16 v14, 0x41000000    # 8.0f

    :goto_14
    invoke-static {v3, v14}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v2

    iput v2, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 538
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 540
    iput-object v10, v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->dotsRow:Landroid/widget/LinearLayout;

    .line 542
    const-string v2, "\u2039"

    invoke-static {v1, v2, v4, v3, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->makeNavArrow(Landroid/app/Activity;Ljava/lang/String;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FZ)Landroid/widget/TextView;

    move-result-object v2

    .line 543
    new-instance v10, Lcom/iboupdate/HomeCatalogBannerHelper$3;

    invoke-direct {v10, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$3;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 549
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 551
    const-string v2, "\u203a"

    invoke-static {v1, v2, v4, v3, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->makeNavArrow(Landroid/app/Activity;Ljava/lang/String;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FZ)Landroid/widget/TextView;

    move-result-object v2

    .line 552
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 553
    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v3, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v10

    iput v10, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 554
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 555
    new-instance v6, Lcom/iboupdate/HomeCatalogBannerHelper$4;

    invoke-direct {v6, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$4;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 561
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 563
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 564
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 566
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$5;

    invoke-direct {v2, v0, v8, v3, v4}, Lcom/iboupdate/HomeCatalogBannerHelper$5;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/view/View;FLcom/iboupdate/GlobalThemeManager$ThemeSpec;)V

    invoke-virtual {v7, v2}, Landroid/widget/FrameLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 580
    new-instance v2, Lcom/iboupdate/HomeCatalogBannerHelper$6;

    invoke-direct {v2, v0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper$6;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/app/Activity;)V

    invoke-virtual {v7, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 589
    move-object/from16 v0, v16

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 590
    return-void
.end method

.method private static buildTop10InBackground(Ljava/util/List;Lio/realm/RealmConfiguration;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;",
            ">;",
            "Lio/realm/RealmConfiguration;",
            ")",
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;",
            ">;"
        }
    .end annotation

    .line 663
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 664
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 665
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 667
    nop

    .line 669
    const/16 v4, 0xa

    const/4 v5, 0x0

    if-eqz p1, :cond_0

    .line 670
    :try_start_0
    invoke-static/range {p1 .. p1}, Lio/realm/Realm;->getInstance(Lio/realm/RealmConfiguration;)Lio/realm/Realm;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 724
    :catchall_0
    move-exception v0

    const/4 v6, 0x0

    goto/16 :goto_9

    .line 669
    :cond_0
    const/4 v7, 0x0

    .line 673
    :goto_0
    if-eqz v0, :cond_5

    :try_start_1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_5

    .line 674
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v8

    const/16 v9, 0x14

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 675
    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_c

    .line 676
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;

    .line 677
    if-eqz v10, :cond_4

    iget-object v11, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->imageUrl:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x4

    if-gt v11, v12, :cond_1

    goto :goto_3

    .line 679
    :cond_1
    nop

    .line 680
    if-eqz v7, :cond_2

    .line 681
    invoke-static {v7, v10}, Lcom/iboupdate/HomeCatalogBannerHelper;->findInBgRealm(Lio/realm/Realm;Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;)Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    move-result-object v11

    goto :goto_2

    .line 680
    :cond_2
    const/4 v11, 0x0

    .line 683
    :goto_2
    if-eqz v11, :cond_3

    .line 684
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 685
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    if-ge v11, v4, :cond_4

    .line 686
    new-instance v11, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    iget-boolean v14, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->isSeries:Z

    iget-object v15, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    iget-object v13, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    iget-object v12, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    iget-object v6, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    iget-object v4, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->imageUrl:Ljava/lang/String;

    const-string v21, ""

    iget-object v10, v10, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    const-string v23, ""

    const/16 v16, 0x0

    const/16 v20, 0x0

    move-object/from16 v17, v12

    move-object v12, v11

    move-object/from16 v18, v13

    move/from16 v13, v16

    move-object/from16 v16, v18

    move-object/from16 v18, v6

    move-object/from16 v19, v4

    move-object/from16 v22, v10

    invoke-direct/range {v12 .. v23}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 675
    :cond_4
    :goto_3
    add-int/lit8 v9, v9, 0x1

    const/16 v4, 0xa

    goto :goto_1

    .line 724
    :catchall_1
    move-exception v0

    move-object v6, v7

    goto/16 :goto_9

    .line 690
    :cond_5
    if-eqz v7, :cond_c

    .line 692
    const-class v0, Lcom/flextv/livestore/models/MovieModel;

    invoke-virtual {v7, v0}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v0

    invoke-virtual {v0}, Lio/realm/RealmQuery;->findAll()Lio/realm/RealmResults;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 693
    const-string v4, "http"

    if-eqz v0, :cond_8

    :try_start_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_8

    .line 694
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    .line 695
    add-int/lit8 v8, v6, -0x1e

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 696
    add-int/lit8 v6, v6, -0x1

    :goto_4
    if-lt v6, v8, :cond_8

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x5

    if-ge v9, v10, :cond_8

    .line 697
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/flextv/livestore/models/MovieModel;

    .line 698
    if-eqz v9, :cond_7

    invoke-virtual {v9}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_6

    goto :goto_5

    .line 699
    :cond_6
    invoke-virtual {v9}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v10

    .line 700
    if-eqz v10, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 701
    new-instance v11, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-virtual {v9}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    const-string v16, ""

    const-string v17, ""

    .line 702
    invoke-virtual {v9}, Lcom/flextv/livestore/models/MovieModel;->getRating()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatRating(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v19

    .line 703
    invoke-virtual {v9}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v21

    invoke-virtual {v9}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v9}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v23

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v20, 0x1

    move-object v12, v11

    invoke-direct/range {v12 .. v23}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 701
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 696
    :cond_7
    :goto_5
    add-int/lit8 v6, v6, -0x1

    goto :goto_4

    .line 707
    :cond_8
    const-class v0, Lcom/flextv/livestore/models/SeriesModel;

    invoke-virtual {v7, v0}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v0

    invoke-virtual {v0}, Lio/realm/RealmQuery;->findAll()Lio/realm/RealmResults;

    move-result-object v0

    .line 708
    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_d

    .line 709
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    .line 710
    add-int/lit8 v8, v6, -0x1e

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 711
    add-int/lit8 v6, v6, -0x1

    :goto_6
    if-lt v6, v8, :cond_d

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    const/16 v10, 0xa

    if-ge v9, v10, :cond_d

    .line 712
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/flextv/livestore/models/SeriesModel;

    .line 713
    if-eqz v9, :cond_b

    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_9

    goto :goto_8

    .line 714
    :cond_9
    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getStream_icon()Ljava/lang/String;

    move-result-object v10

    .line 715
    if-eqz v10, :cond_b

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_b

    .line 716
    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v11

    const/4 v12, 0x0

    cmpl-float v11, v11, v12

    if-lez v11, :cond_a

    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getRating()F

    move-result v11

    invoke-static {v11}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object v11

    goto :goto_7

    :cond_a
    const-string v11, ""

    :goto_7
    move-object/from16 v18, v11

    .line 717
    new-instance v11, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    const-string v16, ""

    const-string v17, ""

    .line 718
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v19

    .line 719
    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v21

    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v9}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v23

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v20, 0x1

    move-object v12, v11

    invoke-direct/range {v12 .. v23}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 717
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 711
    :cond_b
    :goto_8
    add-int/lit8 v6, v6, -0x1

    goto :goto_6

    .line 727
    :goto_9
    if-eqz v6, :cond_e

    :try_start_3
    invoke-virtual {v6}, Lio/realm/Realm;->close()V

    goto :goto_a

    .line 690
    :cond_c
    nop

    .line 727
    :cond_d
    if-eqz v7, :cond_e

    invoke-virtual {v7}, Lio/realm/Realm;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_a

    .line 728
    :catchall_2
    move-exception v0

    .line 730
    goto :goto_b

    .line 729
    :cond_e
    :goto_a
    nop

    .line 732
    :goto_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 733
    const/4 v4, 0x0

    :goto_c
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_f

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0xa

    if-ge v6, v7, :cond_f

    .line 734
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 733
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 736
    :cond_f
    const/4 v1, 0x0

    :goto_d
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_10

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/16 v6, 0xa

    if-ge v4, v6, :cond_10

    .line 737
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 736
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 739
    :cond_10
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_11

    .line 740
    const/4 v1, 0x0

    :goto_e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_11

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v4, 0xa

    if-ge v2, v4, :cond_11

    .line 741
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 740
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 744
    :cond_11
    :goto_f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v5, v1, :cond_12

    .line 745
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    add-int/lit8 v5, v5, 0x1

    iput v5, v1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rank:I

    goto :goto_f

    .line 747
    :cond_12
    return-object v0
.end method

.method private static dp(FF)I
    .locals 0

    .line 970
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static findInBgRealm(Lio/realm/Realm;Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;)Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;
    .locals 18

    .line 752
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    invoke-static {v3}, Lcom/iboupdate/HomeCatalogBannerHelper;->shortenQuery(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 753
    iget-object v4, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->origTitle:Ljava/lang/String;

    invoke-static {v4}, Lcom/iboupdate/HomeCatalogBannerHelper;->shortenQuery(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 755
    iget-boolean v5, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->isSeries:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "0"

    const-string v7, "name"

    const/4 v8, 0x3

    if-nez v5, :cond_4

    .line 756
    nop

    .line 757
    :try_start_1
    iget-object v5, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_0

    iget-object v5, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 758
    const-class v5, Lcom/flextv/livestore/models/MovieModel;

    invoke-virtual {v0, v5}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v5

    const-string v6, "tmdb_id"

    iget-object v9, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v5, v6, v9}, Lio/realm/RealmQuery;->equalTo(Ljava/lang/String;Ljava/lang/String;)Lio/realm/RealmQuery;

    move-result-object v5

    invoke-virtual {v5}, Lio/realm/RealmQuery;->findFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/MovieModel;

    goto :goto_0

    .line 760
    :cond_0
    move-object v5, v2

    :goto_0
    if-nez v5, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v6, v8, :cond_1

    .line 761
    const-class v5, Lcom/flextv/livestore/models/MovieModel;

    invoke-virtual {v0, v5}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v5

    sget-object v6, Lio/realm/Case;->INSENSITIVE:Lio/realm/Case;

    invoke-virtual {v5, v7, v3, v6}, Lio/realm/RealmQuery;->contains(Ljava/lang/String;Ljava/lang/String;Lio/realm/Case;)Lio/realm/RealmQuery;

    move-result-object v5

    invoke-virtual {v5}, Lio/realm/RealmQuery;->findFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/MovieModel;

    .line 763
    :cond_1
    if-nez v5, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v6, v8, :cond_2

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 764
    const-class v3, Lcom/flextv/livestore/models/MovieModel;

    invoke-virtual {v0, v3}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v0

    sget-object v3, Lio/realm/Case;->INSENSITIVE:Lio/realm/Case;

    invoke-virtual {v0, v7, v4, v3}, Lio/realm/RealmQuery;->contains(Ljava/lang/String;Ljava/lang/String;Lio/realm/Case;)Lio/realm/RealmQuery;

    move-result-object v0

    invoke-virtual {v0}, Lio/realm/RealmQuery;->findFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/flextv/livestore/models/MovieModel;

    .line 766
    :cond_2
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 767
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    iget-object v9, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    iget-object v10, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    iget-object v11, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    iget-object v12, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    iget-object v13, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->imageUrl:Ljava/lang/String;

    .line 768
    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v5}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v17

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v14, 0x1

    move-object v6, v0

    invoke-direct/range {v6 .. v17}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 767
    return-object v0

    .line 770
    :cond_3
    goto/16 :goto_2

    .line 771
    :cond_4
    nop

    .line 772
    iget-object v5, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_5

    iget-object v5, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 773
    const-class v5, Lcom/flextv/livestore/models/SeriesModel;

    invoke-virtual {v0, v5}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v5

    const-string v6, "tmdb"

    iget-object v9, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->tmdbId:Ljava/lang/String;

    invoke-virtual {v5, v6, v9}, Lio/realm/RealmQuery;->equalTo(Ljava/lang/String;Ljava/lang/String;)Lio/realm/RealmQuery;

    move-result-object v5

    invoke-virtual {v5}, Lio/realm/RealmQuery;->findFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/SeriesModel;

    goto :goto_1

    .line 775
    :cond_5
    move-object v5, v2

    :goto_1
    if-nez v5, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v6, v8, :cond_6

    .line 776
    const-class v5, Lcom/flextv/livestore/models/SeriesModel;

    invoke-virtual {v0, v5}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v5

    sget-object v6, Lio/realm/Case;->INSENSITIVE:Lio/realm/Case;

    invoke-virtual {v5, v7, v3, v6}, Lio/realm/RealmQuery;->contains(Ljava/lang/String;Ljava/lang/String;Lio/realm/Case;)Lio/realm/RealmQuery;

    move-result-object v5

    invoke-virtual {v5}, Lio/realm/RealmQuery;->findFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/SeriesModel;

    .line 778
    :cond_6
    if-nez v5, :cond_7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v6, v8, :cond_7

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 779
    const-class v3, Lcom/flextv/livestore/models/SeriesModel;

    invoke-virtual {v0, v3}, Lio/realm/Realm;->where(Ljava/lang/Class;)Lio/realm/RealmQuery;

    move-result-object v0

    sget-object v3, Lio/realm/Case;->INSENSITIVE:Lio/realm/Case;

    invoke-virtual {v0, v7, v4, v3}, Lio/realm/RealmQuery;->contains(Ljava/lang/String;Ljava/lang/String;Lio/realm/Case;)Lio/realm/RealmQuery;

    move-result-object v0

    invoke-virtual {v0}, Lio/realm/RealmQuery;->findFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/flextv/livestore/models/SeriesModel;

    .line 781
    :cond_7
    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 782
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    iget-object v9, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->title:Ljava/lang/String;

    iget-object v10, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->overview:Ljava/lang/String;

    iget-object v11, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->year:Ljava/lang/String;

    iget-object v12, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->rating:Ljava/lang/String;

    iget-object v13, v1, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;->imageUrl:Ljava/lang/String;

    .line 783
    invoke-virtual {v5}, Lcom/flextv/livestore/models/SeriesModel;->getSeries_id()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v5}, Lcom/flextv/livestore/models/SeriesModel;->getCategory_id()Ljava/lang/String;

    move-result-object v17

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v14, 0x1

    move-object v6, v0

    invoke-direct/range {v6 .. v17}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 782
    return-object v0

    .line 787
    :cond_8
    :goto_2
    goto :goto_3

    .line 786
    :catchall_0
    move-exception v0

    .line 788
    :goto_3
    return-object v2
.end method

.method private static findMaxViewAds(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 946
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 947
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MaxViewAds"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 948
    return-object p0

    .line 950
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 951
    check-cast p0, Landroid/view/ViewGroup;

    .line 952
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 953
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->findMaxViewAds(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 954
    if-eqz v2, :cond_2

    return-object v2

    .line 952
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 957
    :cond_3
    return-object v0
.end method

.method private static formatFloatRating(F)Ljava/lang/String;
    .locals 2

    .line 941
    const/high16 v0, 0x41200000    # 10.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 942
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

    .line 928
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 929
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 930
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

    .line 932
    :cond_1
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 933
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_2

    return-object v0

    .line 934
    :cond_2
    invoke-static {v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 935
    :catchall_0
    move-exception v1

    .line 936
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_3

    move-object v0, p0

    :cond_3
    return-object v0

    .line 930
    :cond_4
    :goto_0
    return-object v0
.end method

.method private static getDensity(Landroid/content/Context;)F
    .locals 2

    .line 962
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 963
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 965
    :cond_0
    goto :goto_0

    .line 964
    :catchall_0
    move-exception p0

    .line 966
    :goto_0
    const/high16 p0, 0x40000000    # 2.0f

    return p0
.end method

.method private static getOrFetchWeeklyTrending(Ljava/lang/String;)Ljava/util/List;
    .locals 25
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

    .line 802
    move-object/from16 v1, p0

    const-string v0, "null"

    const-string v2, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 803
    sget-object v5, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    if-eqz v5, :cond_0

    sget-object v5, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_0

    sget-object v5, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedLang:Ljava/lang/String;

    .line 804
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    sget-wide v5, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdbTime:J

    sub-long v5, v3, v5

    const-wide/32 v7, 0x1b7740

    cmp-long v9, v5, v7

    if-gez v9, :cond_0

    .line 806
    sget-object v0, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    return-object v0

    .line 809
    :cond_0
    sget-object v5, Lcom/flextv/livestore/apps/Constants;->IMDB_KEY:Ljava/lang/String;

    .line 810
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x8

    if-ge v6, v7, :cond_2

    .line 811
    :cond_1
    const-string v5, "d96abf17668601f56b3d7b8336a61933"

    .line 814
    :cond_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 815
    nop

    .line 816
    nop

    .line 818
    const/4 v7, 0x0

    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "https://api.themoviedb.org/3/trending/all/week?api_key="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "&language="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "&page=1"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 820
    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 821
    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 822
    :try_start_1
    const-string v8, "GET"

    invoke-virtual {v5, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 823
    const/16 v8, 0x157c

    invoke-virtual {v5, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 824
    invoke-virtual {v5, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 825
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    const/16 v9, 0xc8

    if-ne v8, v9, :cond_15

    .line 826
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 827
    new-instance v9, Ljava/io/BufferedReader;

    new-instance v10, Ljava/io/InputStreamReader;

    const-string v11, "UTF-8"

    invoke-direct {v10, v8, v11}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 828
    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 830
    :goto_0
    invoke-virtual {v9}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v8, :cond_3

    .line 831
    :try_start_3
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 875
    :catchall_0
    move-exception v0

    move-object v7, v9

    goto/16 :goto_e

    .line 833
    :cond_3
    :try_start_4
    new-instance v8, Lorg/json/JSONObject;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 834
    const-string v7, "results"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 835
    if-eqz v7, :cond_14

    .line 836
    const/4 v8, 0x0

    const/4 v10, 0x0

    :goto_1
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_13

    .line 837
    invoke-virtual {v7, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 838
    if-nez v11, :cond_4

    move-object/from16 v23, v0

    move-object/from16 v22, v7

    move-object/from16 v24, v9

    const/4 v7, 0x0

    goto/16 :goto_9

    .line 839
    :cond_4
    const-string v12, "media_type"

    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 841
    const-string v13, "movie"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 842
    const/4 v14, 0x0

    goto :goto_2

    .line 843
    :cond_5
    const-string v13, "tv"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_12

    .line 844
    const/4 v12, 0x1

    const/4 v14, 0x1

    .line 848
    :goto_2
    const-string v12, "id"

    invoke-virtual {v11, v12, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 849
    if-eqz v14, :cond_6

    :try_start_5
    const-string v12, "name"

    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3

    :cond_6
    :try_start_6
    const-string v12, "title"

    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 850
    :goto_3
    if-eqz v14, :cond_7

    :try_start_7
    const-string v13, "original_name"

    invoke-virtual {v11, v13, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_4

    :cond_7
    :try_start_8
    const-string v13, "original_title"

    invoke-virtual {v11, v13, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 851
    :goto_4
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_8

    move-object v12, v13

    .line 852
    :cond_8
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_9

    move-object/from16 v23, v0

    move-object/from16 v22, v7

    move-object/from16 v24, v9

    const/4 v7, 0x0

    goto/16 :goto_9

    .line 854
    :cond_9
    const-string v8, "backdrop_path"

    invoke-virtual {v11, v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 855
    move-object/from16 v22, v7

    const-string v7, "poster_path"

    invoke-virtual {v11, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 856
    invoke-virtual {v0, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_a

    move-object v8, v2

    .line 857
    :cond_a
    invoke-virtual {v0, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_b

    move-object v7, v2

    .line 859
    :cond_b
    move-object/from16 v23, v0

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    move-object/from16 v24, v9

    const/4 v9, 0x2

    if-le v0, v9, :cond_c

    .line 860
    :try_start_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "https://image.tmdb.org/t/p/w780"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    goto :goto_5

    .line 861
    :cond_c
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v9, :cond_d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "https://image.tmdb.org/t/p/w500"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    goto :goto_5

    :cond_d
    move-object/from16 v21, v2

    .line 862
    :goto_5
    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    const/4 v7, 0x0

    goto :goto_9

    .line 864
    :cond_e
    const-string v0, "overview"

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v18

    .line 865
    if-eqz v14, :cond_f

    const-string v0, "first_air_date"

    goto :goto_6

    :cond_f
    const-string v0, "release_date"

    :goto_6
    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 866
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x4

    if-lt v7, v8, :cond_10

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    goto :goto_7

    :cond_10
    const/4 v7, 0x0

    move-object/from16 v19, v2

    .line 867
    :goto_7
    const-string v0, "vote_average"

    const-wide/16 v8, 0x0

    invoke-virtual {v11, v0, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 868
    const-wide v16, 0x3fb999999999999aL    # 0.1

    cmpl-double v0, v8, v16

    if-lez v0, :cond_11

    double-to-float v0, v8

    invoke-static {v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->formatFloatRating(F)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v20, v0

    goto :goto_8

    :cond_11
    move-object/from16 v20, v2

    .line 870
    :goto_8
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v17

    move-object v13, v0

    invoke-direct/range {v13 .. v21}, Lcom/iboupdate/HomeCatalogBannerHelper$TmdbHit;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_9

    .line 875
    :catchall_1
    move-exception v0

    goto :goto_b

    .line 843
    :cond_12
    move-object/from16 v23, v0

    move-object/from16 v22, v7

    move-object/from16 v24, v9

    const/4 v7, 0x0

    .line 836
    :goto_9
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v7, v22

    move-object/from16 v0, v23

    move-object/from16 v9, v24

    const/4 v8, 0x0

    goto/16 :goto_1

    :cond_13
    move-object/from16 v24, v9

    goto :goto_a

    .line 835
    :cond_14
    move-object/from16 v24, v9

    .line 877
    :goto_a
    move-object/from16 v7, v24

    goto :goto_c

    .line 875
    :catchall_2
    move-exception v0

    move-object/from16 v24, v9

    :goto_b
    move-object/from16 v7, v24

    goto :goto_e

    .line 877
    :cond_15
    :goto_c
    if-eqz v7, :cond_16

    :try_start_a
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_d

    :catchall_3
    move-exception v0

    .line 878
    :cond_16
    :goto_d
    if-eqz v5, :cond_18

    :try_start_b
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_10

    .line 875
    :catchall_4
    move-exception v0

    goto :goto_e

    :catchall_5
    move-exception v0

    move-object v5, v7

    .line 877
    :goto_e
    if-eqz v7, :cond_17

    :try_start_c
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_f

    :catchall_6
    move-exception v0

    .line 878
    :cond_17
    :goto_f
    if-eqz v5, :cond_18

    :try_start_d
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    goto :goto_10

    :catchall_7
    move-exception v0

    .line 879
    nop

    .line 881
    :cond_18
    :goto_10
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_19

    .line 882
    sput-object v6, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdb:Ljava/util/List;

    .line 883
    sput-wide v3, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedTmdbTime:J

    .line 884
    sput-object v1, Lcom/iboupdate/HomeCatalogBannerHelper;->sCachedLang:Ljava/lang/String;

    .line 886
    :cond_19
    return-object v6
.end method

.method private static loadTop10Async(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V
    .locals 5

    .line 623
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    .line 624
    invoke-static {v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->resolveTmdbLang(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 626
    nop

    .line 628
    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v3

    .line 629
    if-eqz v3, :cond_0

    iget-object v4, v3, Lcom/flextv/livestore/helper/RealmController;->realm:Lio/realm/Realm;

    if-eqz v4, :cond_0

    .line 630
    iget-object v3, v3, Lcom/flextv/livestore/helper/RealmController;->realm:Lio/realm/Realm;

    invoke-virtual {v3}, Lio/realm/Realm;->getConfiguration()Lio/realm/RealmConfiguration;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 633
    :cond_0
    goto :goto_0

    .line 632
    :catchall_0
    move-exception v3

    .line 634
    :goto_0
    nop

    .line 636
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/iboupdate/HomeCatalogBannerHelper$8;

    invoke-direct {v4, v1, v2, p0, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$8;-><init>(Ljava/lang/String;Lio/realm/RealmConfiguration;Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;Landroid/app/Activity;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 658
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 659
    return-void
.end method

.method private static makeNavArrow(Landroid/app/Activity;Ljava/lang/String;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FZ)Landroid/widget/TextView;
    .locals 3

    .line 595
    if-eqz p4, :cond_0

    const/high16 v0, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41e00000    # 28.0f

    :goto_0
    invoke-static {p3, v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result v0

    .line 596
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 597
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    const/4 p0, -0x1

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 599
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v1, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 600
    if-eqz p4, :cond_1

    const/high16 p0, 0x41500000    # 13.0f

    goto :goto_1

    :cond_1
    const/high16 p0, 0x41800000    # 16.0f

    :goto_1
    const/4 p4, 0x2

    invoke-virtual {v1, p4, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 601
    const/16 p0, 0x11

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 602
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 603
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 604
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    div-int/lit8 p0, v0, 0x2

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p3, p1}, Lcom/iboupdate/HomeCatalogBannerHelper;->dp(FF)I

    move-result p1

    const p4, 0x70ffffff

    const v2, -0x47f1e9d8

    invoke-static {v2, p0, p1, p4}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 606
    new-instance p0, Lcom/iboupdate/HomeCatalogBannerHelper$7;

    invoke-direct {p0, p2, v0, p3}, Lcom/iboupdate/HomeCatalogBannerHelper$7;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;IF)V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 615
    return-object v1
.end method

.method private static openBannerItem(Landroid/app/Activity;Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;)V
    .locals 4

    .line 891
    :try_start_0
    iget-boolean v0, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 892
    iget-boolean v0, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->isSeries:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "name"

    if-eqz v0, :cond_0

    .line 893
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/flextv/livestore/activities/SeriesInfoActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 894
    const-string v2, "series_id"

    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localId:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 895
    iget-object v2, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 896
    const-string v1, "category_id"

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localExtra:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 897
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 898
    goto :goto_0

    .line 899
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/flextv/livestore/activities/MovieInfoActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 900
    const-string v2, "stream_id"

    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localId:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 901
    iget-object v2, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 902
    const-string v1, "category_name"

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->localExtra:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 903
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 905
    :goto_0
    return-void

    .line 908
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/flextv/livestore/activities/SearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 909
    const-string v1, "is_live"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 910
    const-string v1, "search_key"

    iget-object p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 911
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 913
    goto :goto_1

    .line 912
    :catchall_0
    move-exception p0

    .line 914
    :goto_1
    return-void
.end method

.method private static resolveTmdbLang(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 918
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 919
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "en-US"

    return-object p0

    .line 920
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "es-ES"

    return-object p0

    .line 921
    :cond_1
    const-string v0, "fr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "fr-FR"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 923
    :cond_2
    goto :goto_0

    .line 922
    :catchall_0
    move-exception p0

    .line 924
    :goto_0
    const-string p0, "pt-BR"

    return-object p0
.end method

.method private static shortenQuery(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 792
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 793
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 794
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 795
    const/4 v1, 0x4

    if-lt v0, v1, :cond_1

    .line 796
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 798
    :cond_1
    return-object p0
.end method
