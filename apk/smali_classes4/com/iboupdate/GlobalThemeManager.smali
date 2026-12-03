.class public Lcom/iboupdate/GlobalThemeManager;
.super Ljava/lang/Object;
.source "GlobalThemeManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/iboupdate/GlobalThemeManager$ThemeSpec;
    }
.end annotation


# static fields
.field private static final COLOR_BLACK:I = 0x7f060022

.field private static final COLOR_YELLOW:I = 0x7f0602f8

.field private static final ID_BTN_BACK:I = 0x7f0b0088

.field private static final ID_BTN_CATCH_UP:I = 0x7f0b008a

.field private static final ID_BTN_FAV:I = 0x7f0b008d

.field private static final ID_BTN_PAY:I = 0x7f0b0097

.field private static final ID_BTN_PLAY:I = 0x7f0b0098

.field private static final ID_BTN_SEARCH:I = 0x7f0b009f

.field private static final ID_BTN_TRAILER:I = 0x7f0b00a3

.field private static final ID_BTN_TV_PAY:I = 0x7f0b00a4

.field private static final ID_BTN_VIEW:I = 0x7f0b00a5

.field private static final ID_BTN_WEB_SITE:I = 0x7f0b00a6

.field private static final ID_DESCRIPTION_VIEW:I = 0x7f0b00ef

.field private static final ID_DIVIDER_HOME:I = 0x7f0b0109

.field private static final ID_DIVIDER_LIVE:I = 0x7f0b010a

.field private static final ID_DIVIDER_MOVIE:I = 0x7f0b010b

.field private static final ID_DIVIDER_SERIES:I = 0x7f0b010c

.field private static final ID_FULL_CONTAINER:I = 0x7f0b017b

.field private static final ID_HORIZ_DIVIDER:I = 0x7f0b01b3

.field private static final ID_IMAGE_BG:I = 0x7f0b01c7

.field private static final ID_LY_BACK:I = 0x7f0b0233

.field private static final ID_LY_MAIN_SEARCH:I = 0x7f0b0248

.field private static final ID_LY_SEARCH:I = 0x7f0b024e

.field private static final ID_RECYCLER_CATEGORY:I = 0x7f0b02ea

.field private static final ID_RECYCLER_CHANNEL:I = 0x7f0b02eb

.field private static final ID_RECYCLER_PLAYLIST:I = 0x7f0b02f1

.field private static final ID_RECYCLER_SETTING:I = 0x7f0b02f3

.field private static final ID_SORT_SPINNER:I = 0x7f0b033d

.field private static final ID_TXT_HOME:I = 0x7f0b03d9

.field private static final ID_TXT_LIVE:I = 0x7f0b03dc

.field private static final ID_TXT_MOVIE:I = 0x7f0b03e2

.field private static final ID_TXT_SERIES:I = 0x7f0b03f7

.field private static final ID_TXT_SETTING:I = 0x7f0b03f8

.field private static final ID_VERT_DIVIDER1:I = 0x7f0b040b

.field private static final ID_VERT_DIVIDER2:I = 0x7f0b040c

.field private static final RES_GRID_NORMAL:I = 0x7f080156

.field private static final RES_GRID_SELECTED:I = 0x7f080157

.field private static final RES_ROW_FOCUSED:I = 0x7f080193

.field private static final RES_ROW_NORMAL:I = 0x7f060085

.field private static final RES_VOD_NORMAL:I = 0x7f08015b

.field private static final RES_VOD_SELECTED:I = 0x7f08015d

.field private static final STATE_FOCUSED:I = 0x101009c

.field private static final STATE_PRESSED:I = 0x10100a7

.field private static final STATE_SELECTED:I = 0x10100a1

.field private static volatile sCachedTheme:I

.field private static volatile sInstalled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const/4 v0, 0x0

    sput-boolean v0, Lcom/iboupdate/GlobalThemeManager;->sInstalled:Z

    .line 27
    const/4 v0, -0x1

    sput v0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
    .locals 0

    .line 24
    invoke-static {p0, p1, p2}, Lcom/iboupdate/GlobalThemeManager;->styleSettingCard(Landroid/view/View;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    return-void
.end method

.method public static applyBackgroundTo(Landroid/widget/ImageView;)Z
    .locals 7

    .line 331
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 332
    return v0

    .line 335
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 336
    if-nez v1, :cond_1

    .line 337
    return v0

    .line 340
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 341
    const-string v3, "HomeActivity"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 342
    return v0

    .line 345
    :cond_2
    invoke-static {v1}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v2

    .line 346
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 347
    iget-object v3, v2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgDrawableName:Ljava/lang/String;

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    .line 348
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v5, v2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgDrawableName:Ljava/lang/String;

    const-string v6, "drawable"

    .line 349
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 348
    invoke-virtual {v3, v5, v6, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 350
    if-eqz v1, :cond_3

    .line 351
    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 352
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 353
    return v4

    .line 357
    :cond_3
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v5, v2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgTop:I

    iget v6, v2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgMid:I

    iget v2, v2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgBottom:I

    filled-new-array {v5, v6, v2}, [I

    move-result-object v2

    invoke-direct {v1, v3, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 360
    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 361
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    return v4

    .line 363
    :catchall_0
    move-exception p0

    .line 364
    return v0
.end method

.method public static applyItemBg(Landroid/view/View;I)V
    .locals 7

    .line 483
    if-nez p0, :cond_0

    .line 484
    return-void

    .line 487
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 488
    if-nez v0, :cond_1

    .line 489
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 490
    return-void

    .line 492
    :cond_1
    invoke-static {v0}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v1

    .line 493
    invoke-static {v0}, Lcom/iboupdate/GlobalThemeManager;->getDensity(Landroid/content/Context;)F

    move-result v0

    .line 495
    const v2, 0x7f08015d

    const/high16 v3, 0x40200000    # 2.5f

    const/high16 v4, 0x41200000    # 10.0f

    if-ne p1, v2, :cond_2

    .line 496
    iget v2, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardFocus:I

    invoke-static {v0, v4}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v4

    invoke-static {v0, v3}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v0

    iget v1, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    invoke-static {v2, v4, v0, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 497
    return-void

    .line 499
    :cond_2
    const v2, 0x7f08015b

    const/high16 v5, 0x3f800000    # 1.0f

    if-ne p1, v2, :cond_3

    .line 500
    iget v2, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardNormal:I

    invoke-static {v0, v4}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v3

    invoke-static {v0, v5}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v0

    iget v1, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v2, v3, v0, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 501
    return-void

    .line 503
    :cond_3
    const v2, 0x7f080157

    if-ne p1, v2, :cond_4

    .line 504
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v6, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surfaceFocus:I

    iget v1, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardFocus:I

    filled-new-array {v6, v1}, [I

    move-result-object v1

    invoke-direct {v2, v5, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 507
    invoke-static {v0, v4}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 508
    invoke-static {v0, v3}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v0

    const/4 v1, -0x1

    invoke-virtual {v2, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 509
    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 510
    return-void

    .line 512
    :cond_4
    const v2, 0x7f080156

    if-ne p1, v2, :cond_5

    .line 513
    iget v2, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    invoke-static {v0, v4}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v3

    invoke-static {v0, v5}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v0

    iget v1, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v2, v3, v0, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 514
    return-void

    .line 516
    :cond_5
    const v2, 0x7f080193

    if-ne p1, v2, :cond_6

    .line 517
    iget v2, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->rowSelected:I

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v3}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v3

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v0, v4}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v0

    iget v1, v1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-static {v2, v3, v0, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 518
    return-void

    .line 520
    :cond_6
    const v1, 0x7f060085

    if-ne p1, v1, :cond_7

    .line 521
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v0, v1}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x30000000

    invoke-static {v2, v0, v1, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 522
    return-void

    .line 525
    :cond_7
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 531
    goto :goto_0

    .line 526
    :catchall_0
    move-exception v0

    .line 528
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 530
    goto :goto_0

    .line 529
    :catchall_1
    move-exception p0

    .line 532
    :goto_0
    return-void
.end method

.method public static applyThemedTextColor(Landroid/content/Context;ILandroid/widget/TextView;)V
    .locals 1

    .line 539
    if-eqz p0, :cond_3

    if-nez p2, :cond_0

    goto :goto_2

    .line 543
    :cond_0
    const v0, 0x7f0602f8

    if-ne p1, v0, :cond_1

    .line 544
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v0

    .line 545
    iget v0, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 546
    return-void

    .line 554
    :catchall_0
    move-exception v0

    goto :goto_0

    .line 548
    :cond_1
    const v0, 0x7f060022

    if-ne p1, v0, :cond_2

    .line 550
    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 551
    return-void

    .line 553
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 559
    goto :goto_1

    .line 556
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 558
    goto :goto_1

    .line 557
    :catchall_1
    move-exception p0

    .line 560
    :goto_1
    return-void

    .line 540
    :cond_3
    :goto_2
    return-void
.end method

.method public static applyToActivity(Landroid/app/Activity;)V
    .locals 9

    .line 372
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_9

    .line 376
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 377
    const-string v1, "HomeActivity"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "SplashActivity"

    .line 378
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "Player"

    .line 379
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "PlayActivity"

    .line 380
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_7

    .line 384
    :cond_1
    invoke-static {p0}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v0

    .line 385
    invoke-static {p0}, Lcom/iboupdate/GlobalThemeManager;->getDensity(Landroid/content/Context;)F

    move-result v1

    .line 388
    const v2, 0x7f0b01c7

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 389
    instance-of v3, v2, Landroid/widget/ImageView;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 390
    check-cast v2, Landroid/widget/ImageView;

    invoke-static {v2}, Lcom/iboupdate/GlobalThemeManager;->applyBackgroundTo(Landroid/widget/ImageView;)Z

    goto :goto_0

    .line 392
    :cond_2
    const v2, 0x1020002

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 393
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_5

    move-object v3, v2

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_5

    .line 394
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 395
    if-eqz v2, :cond_5

    .line 396
    iget-object v3, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgDrawableName:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 397
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v5, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgDrawableName:Ljava/lang/String;

    const-string v6, "drawable"

    .line 398
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 397
    invoke-virtual {v3, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 399
    if-eqz v3, :cond_3

    .line 400
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 402
    :cond_3
    goto :goto_0

    .line 403
    :cond_4
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v6, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgTop:I

    iget v7, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgMid:I

    iget v8, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgBottom:I

    filled-new-array {v6, v7, v8}, [I

    move-result-object v6

    invoke-direct {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 412
    :cond_5
    :goto_0
    const/4 v2, 0x7

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    .line 416
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_7

    .line 417
    aget v6, v3, v5

    invoke-virtual {p0, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 418
    if-eqz v6, :cond_6

    .line 419
    iget v7, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->divider:I

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 416
    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 424
    :cond_7
    const v2, 0x7f0b03f8

    const v3, 0x7f0b03d9

    const v5, 0x7f0b03dc

    const v6, 0x7f0b03e2

    const v7, 0x7f0b03f7

    filled-new-array {v3, v5, v6, v7, v2}, [I

    move-result-object v2

    .line 425
    const/4 v3, 0x0

    :goto_2
    const/4 v5, 0x5

    if-ge v3, v5, :cond_9

    .line 426
    aget v5, v2, v3

    invoke-virtual {p0, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 427
    instance-of v6, v5, Landroid/widget/TextView;

    if-eqz v6, :cond_8

    .line 428
    check-cast v5, Landroid/widget/TextView;

    .line 429
    invoke-virtual {v5}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v6

    .line 430
    invoke-static {v6}, Lcom/iboupdate/GlobalThemeManager;->isLegacyYellow(I)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 431
    iget v6, v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 425
    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 437
    :cond_9
    const/16 v2, 0xd

    new-array v3, v2, [I

    fill-array-data v3, :array_1

    .line 442
    const/4 v5, 0x0

    :goto_3
    if-ge v5, v2, :cond_e

    .line 443
    aget v6, v3, v5

    invoke-virtual {p0, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 444
    if-eqz v6, :cond_d

    .line 445
    aget v7, v3, v5

    const v8, 0x7f0b0098

    if-eq v7, v8, :cond_b

    aget v7, v3, v5

    const v8, 0x7f0b0097

    if-eq v7, v8, :cond_b

    aget v7, v3, v5

    const v8, 0x7f0b00a6

    if-ne v7, v8, :cond_a

    goto :goto_4

    :cond_a
    const/4 v7, 0x0

    goto :goto_5

    :cond_b
    :goto_4
    const/4 v7, 0x1

    .line 447
    :goto_5
    if-eqz v7, :cond_c

    const/16 v8, 0xa

    goto :goto_6

    :cond_c
    const/16 v8, 0x8

    :goto_6
    invoke-static {v0, v1, v8, v7}, Lcom/iboupdate/GlobalThemeManager;->makeInteractiveBg(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FIZ)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 442
    :cond_d
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 452
    :cond_e
    const v2, 0x7f0b00ef

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 453
    if-eqz v2, :cond_f

    .line 454
    const/16 v3, 0xc

    invoke-static {v0, v1, v3}, Lcom/iboupdate/GlobalThemeManager;->makePanelBg(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 456
    :cond_f
    const v2, 0x7f0b00a5

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 457
    if-eqz v2, :cond_10

    .line 458
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 462
    :cond_10
    const v2, 0x7f0b02f3

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 463
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_11

    .line 464
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, v0, v1}, Lcom/iboupdate/GlobalThemeManager;->attachSettingThemeListener(Landroid/view/ViewGroup;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    .line 468
    :cond_11
    const v2, 0x7f0b02f1

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 469
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_12

    .line 470
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v0, v1}, Lcom/iboupdate/GlobalThemeManager;->attachSettingThemeListener(Landroid/view/ViewGroup;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 473
    :cond_12
    goto :goto_8

    .line 381
    :cond_13
    :goto_7
    return-void

    .line 472
    :catchall_0
    move-exception p0

    .line 474
    :goto_8
    return-void

    .line 373
    :cond_14
    :goto_9
    return-void

    nop

    :array_0
    .array-data 4
        0x7f0b01b3
        0x7f0b040b
        0x7f0b040c
        0x7f0b0109
        0x7f0b010a
        0x7f0b010b
        0x7f0b010c
    .end array-data

    :array_1
    .array-data 4
        0x7f0b0248
        0x7f0b024e
        0x7f0b0233
        0x7f0b033d
        0x7f0b0088
        0x7f0b009f
        0x7f0b008d
        0x7f0b008a
        0x7f0b0098
        0x7f0b00a3
        0x7f0b0097
        0x7f0b00a4
        0x7f0b00a6
    .end array-data
.end method

.method private static attachSettingThemeListener(Landroid/view/ViewGroup;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
    .locals 2

    .line 563
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 564
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/iboupdate/GlobalThemeManager;->styleSettingCard(Landroid/view/View;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    .line 563
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 566
    :cond_0
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$2;

    invoke-direct {v0, p1, p2}, Lcom/iboupdate/GlobalThemeManager$2;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 576
    return-void
.end method

.method private static dp(FF)I
    .locals 0

    .line 649
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getActiveTheme(Landroid/content/Context;)I
    .locals 3

    .line 180
    const/16 v0, 0x1a

    const/4 v1, 0x1

    if-nez p0, :cond_1

    .line 181
    sget p0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    if-lt p0, v1, :cond_0

    sget p0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    if-gt p0, v0, :cond_0

    sget v1, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    :cond_0
    return v1

    .line 184
    :cond_1
    :try_start_0
    new-instance v2, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v2, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v2}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceAppInfo()Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object p0

    .line 186
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 187
    invoke-virtual {p0}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 188
    if-lt p0, v1, :cond_2

    if-gt p0, v0, :cond_2

    .line 189
    sput p0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    return p0

    .line 194
    :cond_2
    goto :goto_0

    .line 193
    :catchall_0
    move-exception p0

    .line 195
    :goto_0
    sget p0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    if-lt p0, v1, :cond_3

    sget p0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    if-gt p0, v0, :cond_3

    sget v1, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    :cond_3
    return v1
.end method

.method public static getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;
    .locals 0

    .line 199
    invoke-static {p0}, Lcom/iboupdate/GlobalThemeManager;->getActiveTheme(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Lcom/iboupdate/GlobalThemeManager;->getSpecForTheme(I)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object p0

    return-object p0
.end method

.method private static getDensity(Landroid/content/Context;)F
    .locals 2

    .line 639
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 640
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 641
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 644
    :cond_0
    goto :goto_0

    .line 643
    :catchall_0
    move-exception p0

    .line 645
    :goto_0
    const/high16 p0, 0x40000000    # 2.0f

    return p0
.end method

.method public static getSpecForTheme(I)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;
    .locals 29

    .line 203
    packed-switch p0, :pswitch_data_0

    .line 317
    :pswitch_0
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v27, -0x6c3a03

    const v28, 0x4460a5fa

    const/16 v16, 0x0

    const v17, -0xf8edd8

    const v18, -0xf1dfbc

    const v19, -0xf9f1e1

    const v20, -0x33ecd9b3    # -3.8574388E7f

    const v21, -0x19da9c15

    const v22, -0x37f0e1c3

    const v23, -0x14e3c790

    const v24, -0x26e2b128

    const v25, 0x5560a5fa

    const v26, -0xc47d0a

    move-object v15, v0

    invoke-direct/range {v15 .. v28}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 269
    :pswitch_1
    new-instance v14, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v12, -0xf5404

    const v13, 0x55e879f9

    const-string v1, "ct_bg_26"

    const v2, -0xf6fbe8

    const v3, -0xe9f8d3

    const v4, -0xf3fbe6

    const v5, -0x33def4c5    # -4.2216684E7f

    const v6, -0x193fd92d

    const v7, -0x33e6f7d2    # -4.0116408E7f

    const v8, -0x14c4ed9e

    const v9, -0x2679e671

    const v10, 0x66e879f9

    const v11, -0x26b911

    move-object v0, v14

    invoke-direct/range {v0 .. v13}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v14

    .line 261
    :pswitch_2
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v27, -0x6c3a03

    const v28, 0x44cbd5e1

    const-string v16, "ct_bg_25"

    const v17, -0xf1ece3

    const v18, -0xf4f0e9

    const v19, -0xede7dc

    const v20, -0x33e4dbcc    # -4.0669392E7f

    const v21, -0x19da9c15

    const v22, -0x33e9e1d4    # -3.9352496E7f

    const v23, -0x14d8cab3

    const v24, -0x26e2b128

    const v25, 0x55cbd5e1

    const v26, -0x9f5a06

    move-object v15, v0

    invoke-direct/range {v15 .. v28}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 253
    :pswitch_3
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v13, -0xc70d01

    const v14, 0x55ff4d79

    const-string v2, "t24_bg"

    const v3, -0xf9f7f0

    const v4, -0xf4efde

    const v5, -0xfaf6ec

    const v6, -0x33e8e1cd    # -3.9614668E7f

    const v7, -0x1927e4a0

    const v8, -0x33ece6d4    # -3.8560944E7f

    const v9, -0x14d5e3ba

    const v10, -0x2662e8b3

    const v11, 0x66ff4d79

    const v12, -0xd2ab

    move-object v1, v0

    invoke-direct/range {v1 .. v14}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 245
    :pswitch_4
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v27, -0x46dc4

    const v28, 0x55f97316

    const-string v16, "ct_bg_21"

    const/high16 v17, -0x1000000

    const v18, -0xf7fbf8

    const/high16 v19, -0x1000000

    const v20, -0x1febf5f0

    const v21, -0x1915a7f4

    const v22, -0x19f4f9f7

    const v23, -0xfd4eee4

    const v24, -0x2665cbee

    const v25, 0x66f97316

    const v26, -0x68cea

    move-object v15, v0

    invoke-direct/range {v15 .. v28}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 237
    :pswitch_5
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v13, -0x822c04

    const v14, 0x5538bdf8

    const-string v2, "ct_bg_20"

    const v3, -0xf9e9d2

    const v4, -0xfbf1e0

    const v5, -0xfdf7ec

    const v6, -0x33f5ddbe    # -3.6210952E7f

    const v7, -0x19fd7b39

    const v8, -0x37f7e4ca

    const v9, -0x14f0ca9e

    const v10, -0x26f8a67b

    const v11, 0x6638bdf8

    const v12, -0xc74208

    move-object v1, v0

    invoke-direct/range {v1 .. v14}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 229
    :pswitch_6
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v27, -0x981707

    const v28, 0x5522d3ee

    const-string v16, "ct_bg_18"

    const v17, -0xfaf7e8

    const v18, -0xf4efd5

    const v19, -0xf9f7e8

    const v20, -0x33ece7c8    # -3.8559968E7f

    const v21, -0x19f76e4e

    const v22, -0x37f1edd4

    const v23, -0x14e2dbae

    const v24, -0x26eaa18b

    const v25, 0x6622d3ee

    const v26, -0xf9492c

    move-object v15, v0

    invoke-direct/range {v15 .. v28}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 309
    :pswitch_7
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v13, -0x3b4a03

    const v14, 0x4da78bfa    # 3.51371072E8f

    const/4 v2, 0x0

    const v3, -0xf2f4dc

    const v4, -0xe9ecc5

    const v5, -0xf6f8e6

    const v6, -0x33e2e6b6    # -4.1182504E7f

    const v7, -0x1983c513

    const v8, -0x37e9ecc6

    const v9, -0x14d2db92

    const v10, -0x26a4de4a

    const v11, 0x66a78bfa

    const v12, -0x74a30a

    move-object v1, v0

    invoke-direct/range {v1 .. v14}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 221
    :pswitch_8
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v27, -0x21976

    const v28, 0x55f59e0b

    const-string v16, "ct_bg_11"

    const v17, -0xf1f4fa

    const v18, -0xe9eef6

    const v19, -0xf6f8fc

    const v20, -0x33dde5f0    # -4.2494016E7f

    const v21, -0x192688fa

    const v22, -0x37e5ebf4

    const v23, -0x14c7d6ec

    const v24, -0x266dbff2

    const v25, 0x66f59e0b

    const v26, -0xa61f5

    move-object v15, v0

    invoke-direct/range {v15 .. v28}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 213
    :pswitch_9
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v13, -0x48e7b

    const v14, 0x55fb7185

    const-string v2, "ct_bg_9"

    const v3, -0xe9f9f5

    const v4, -0xf2fbf8

    const v5, -0xf9fdfb

    const v6, -0x33dbf4ec

    const v7, -0x1941edc4

    const v8, -0x37e3f7f0    # -159776.25f

    const v9, -0x14c4f2e3

    const v10, -0x2677ecc9

    const v11, 0x66fb7185

    const v12, -0x1ee2b8

    move-object v1, v0

    invoke-direct/range {v1 .. v14}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 205
    :pswitch_a
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v27, -0xcb2c67

    const v28, 0x5534d399

    const-string v16, "ct_bg_8"

    const v17, -0xfcf1f6

    const v18, -0xf9e4ec

    const v19, -0xfcf4f3

    const v20, -0x33f5dbe4    # -3.6212848E7f

    const v21, -0x19fa6997

    const v22, -0x37f6e1e8

    const v23, -0x14f1c4d2

    const v24, -0x26f9a0ba    # -2.36390007E15f

    const v25, 0x6634d399

    const v26, -0xef467f

    move-object v15, v0

    invoke-direct/range {v15 .. v28}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 287
    :pswitch_b
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v13, -0x35a5b

    const v14, 0x4df87171    # 5.21023008E8f

    const/4 v2, 0x0

    const v3, -0xedf4e6

    const v4, -0xe5efdc

    const v5, -0xf4f8ee

    const v6, -0x33dce9ce    # -4.27522E7f

    const v7, -0x1923d9da

    const v8, -0x37e4eeda

    const v9, -0x14c5e6d2

    const v10, -0x2666e4e5

    const v11, 0x66f87171

    const v12, -0x10bbbc

    move-object v1, v0

    invoke-direct/range {v1 .. v14}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 298
    :pswitch_c
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v27, -0x822c04

    const v28, 0x4d38bdf8

    const/16 v16, 0x0

    const v17, -0xf8ebda

    const v18, -0xf3dfc5

    const v19, -0xf9efe2

    const v20, -0x33edd5b4    # -3.8316336E7f

    const v21, -0x19f15a17

    const v22, -0x37f1ddc2

    const v23, -0x14e7c392

    const v24, -0x26fc965f

    const v25, 0x6638bdf8

    const v26, -0xf15a17

    move-object v15, v0

    invoke-direct/range {v15 .. v28}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    .line 278
    :pswitch_d
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    const v13, -0x21fb9

    const v14, 0x4d94a3b8    # 3.1171968E8f

    const/4 v2, 0x0

    const v3, -0xf6edd7

    const v4, -0xedeaca

    const v5, -0xf7f2e1

    const v6, -0x33e5e1be    # -4.040116E7f

    const v7, -0x196ccc16

    const v8, -0x37ebe7ca

    const v9, -0x14d3dda4

    const v10, -0x2692d727

    const v11, 0x66c084fc

    const v12, -0x57aa09

    move-object v1, v0

    invoke-direct/range {v1 .. v14}, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;-><init>(Ljava/lang/String;IIIIIIIIIIII)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_d
        :pswitch_0
        :pswitch_0
        :pswitch_c
        :pswitch_b
        :pswitch_c
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_c
        :pswitch_b
        :pswitch_7
        :pswitch_6
        :pswitch_c
        :pswitch_5
        :pswitch_4
        :pswitch_7
        :pswitch_7
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static install(Landroid/app/Application;)V
    .locals 1

    .line 125
    if-eqz p0, :cond_1

    sget-boolean v0, Lcom/iboupdate/GlobalThemeManager;->sInstalled:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 128
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/iboupdate/GlobalThemeManager;->sInstalled:Z

    .line 130
    :try_start_0
    new-instance v0, Lcom/iboupdate/GlobalThemeManager$1;

    invoke-direct {v0}, Lcom/iboupdate/GlobalThemeManager$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    goto :goto_0

    .line 167
    :catchall_0
    move-exception p0

    .line 169
    :goto_0
    return-void

    .line 126
    :cond_1
    :goto_1
    return-void
.end method

.method private static isLegacyYellow(I)Z
    .locals 1

    .line 622
    const v0, 0xffffff

    and-int/2addr p0, v0

    .line 623
    const v0, 0xffeb3b

    if-eq p0, v0, :cond_1

    const v0, 0xfde407

    if-eq p0, v0, :cond_1

    const v0, 0xffff00

    if-eq p0, v0, :cond_1

    const v0, 0xffc619

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static makeInteractiveBg(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FIZ)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 602
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 603
    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result p2

    .line 604
    iget v1, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surfaceFocus:I

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p1, v2}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v2

    const/4 v3, -0x1

    invoke-static {v1, p2, v2, v3}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 606
    if-eqz p3, :cond_0

    iget v2, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->rowSelected:I

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    .line 608
    :goto_0
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p1, v3}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result p1

    .line 609
    if-eqz p3, :cond_1

    iget p0, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    goto :goto_1

    :cond_1
    iget p0, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 605
    :goto_1
    invoke-static {v2, p2, p1, p0}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    .line 610
    const p1, 0x101009c

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 611
    const p1, 0x10100a1

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 612
    const p1, 0x10100a7

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 613
    const/4 p1, 0x0

    new-array p1, p1, [I

    invoke-virtual {v0, p1, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 614
    return-object v0
.end method

.method private static makePanelBg(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FI)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 618
    iget v0, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result p1

    iget p0, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v0, p2, p1, p0}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static notifyThemeChanged(I)V
    .locals 1

    .line 172
    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/16 v0, 0x1a

    if-gt p0, v0, :cond_0

    .line 173
    sput p0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    goto :goto_0

    .line 175
    :cond_0
    const/4 p0, -0x1

    sput p0, Lcom/iboupdate/GlobalThemeManager;->sCachedTheme:I

    .line 177
    :goto_0
    return-void
.end method

.method public static roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 627
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 628
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 629
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 630
    int-to-float p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 631
    if-lez p2, :cond_0

    .line 632
    invoke-virtual {v0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 634
    :cond_0
    return-object v0
.end method

.method private static styleSettingCard(Landroid/view/View;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
    .locals 5

    .line 579
    if-nez p0, :cond_0

    .line 580
    return-void

    .line 583
    :cond_0
    :try_start_0
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 584
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v3, p1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surfaceFocus:I

    iget v4, p1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardFocus:I

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 587
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p2, v2}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 588
    const/high16 v3, 0x40200000    # 2.5f

    invoke-static {p2, v3}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v3

    iget v4, p1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 590
    iget v3, p1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    invoke-static {p2, v2}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p2, v4}, Lcom/iboupdate/GlobalThemeManager;->dp(FF)I

    move-result p2

    iget p1, p1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v3, v2, p2, p1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 592
    const p2, 0x101009c

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {v0, p2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 593
    const p2, 0x10100a1

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {v0, p2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 594
    const p2, 0x10100a7

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {v0, p2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 595
    const/4 p2, 0x0

    new-array p2, p2, [I

    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 596
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 598
    goto :goto_0

    .line 597
    :catchall_0
    move-exception p0

    .line 599
    :goto_0
    return-void
.end method
