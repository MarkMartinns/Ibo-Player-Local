.class public Lcom/iboupdate/ThemeGalleryDialog;
.super Ljava/lang/Object;
.source "ThemeGalleryDialog.java"


# static fields
.field private static final THEME_SUBTITLES:[Ljava/lang/String;

.field private static final TOTAL_THEMES:I = 0x1a


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 43
    const/16 v0, 0x1a

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Padr\u00e3o Cl\u00e1ssico"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Cart\u00f5es Coloridos"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Menu Lateral"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Vidro Central"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "4 Colunas"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "P\u00f4ster Cinema"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Pilares Verticais"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Esmeralda Matrix"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Cinema Crimson"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Barra Inferior"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Ouro Imperial"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Barra Superior"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Cart\u00f5es Largos"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "Faixas Horizontais"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "Painel Assim\u00e9trico"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Banners Grandes"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "Gaveta Lateral"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "Aurora Cyber"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "4 \u00cdcones HD"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Oceano Glass"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "P\u00f4r do Sol AMOLED"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "Sidebar Moderna"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "Cantos 2x2"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "Neon Glow \u2728"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "Apple TV Minimal"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "Roxo Synthwave"

    aput-object v2, v0, v1

    sput-object v0, Lcom/iboupdate/ThemeGalleryDialog;->THEME_SUBTITLES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(FF)I
    .locals 0

    .line 39
    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 39
    invoke-static {p0, p1, p2, p3}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(FZZZI)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 39
    invoke-static {p0, p1, p2, p3, p4}, Lcom/iboupdate/ThemeGalleryDialog;->makeCardBg(FZZZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroidx/fragment/app/FragmentActivity;Landroid/app/Dialog;Lcom/flextv/livestore/models/AppInfoModel;I)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2, p3}, Lcom/iboupdate/ThemeGalleryDialog;->applyTheme(Landroidx/fragment/app/FragmentActivity;Landroid/app/Dialog;Lcom/flextv/livestore/models/AppInfoModel;I)V

    return-void
.end method

.method private static applyTheme(Landroidx/fragment/app/FragmentActivity;Landroid/app/Dialog;Lcom/flextv/livestore/models/AppInfoModel;I)V
    .locals 1

    .line 481
    :try_start_0
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-virtual {p2, v0}, Lcom/flextv/livestore/models/AppInfoModel;->setTheme(Ljava/lang/String;)V

    .line 483
    invoke-static {p3}, Lcom/iboupdate/GlobalThemeManager;->notifyThemeChanged(I)V

    .line 484
    new-instance p3, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p3, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 485
    invoke-virtual {p3, p2}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 487
    :try_start_1
    invoke-static {p2}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 489
    goto :goto_0

    .line 488
    :catchall_0
    move-exception p2

    .line 491
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 493
    goto :goto_1

    .line 492
    :catchall_1
    move-exception p1

    .line 494
    :goto_1
    :try_start_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Tema "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " aplicado!"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 495
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/flextv/livestore/activities/HomeActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 496
    const/high16 p2, 0x14000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 497
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    .line 498
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 500
    goto :goto_2

    .line 499
    :catchall_2
    move-exception p0

    .line 501
    :goto_2
    return-void
.end method

.method private static dp(FF)I
    .locals 0

    .line 539
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static isCustomNewTheme(I)Z
    .locals 1

    .line 73
    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb

    if-eq p0, v0, :cond_1

    const/16 v0, 0x12

    if-eq p0, v0, :cond_1

    const/16 v0, 0x14

    if-eq p0, v0, :cond_1

    const/16 v0, 0x15

    if-eq p0, v0, :cond_1

    const/16 v0, 0x19

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1a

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

.method private static makeCardBg(FZZZI)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 507
    if-eqz p1, :cond_0

    .line 508
    nop

    .line 509
    nop

    .line 510
    const/high16 p1, 0x40400000    # 3.0f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xe0d4b9

    goto :goto_0

    .line 511
    :cond_0
    if-eqz p2, :cond_1

    .line 512
    nop

    .line 513
    nop

    .line 514
    const/high16 p1, 0x40000000    # 2.0f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xeadac8

    const p4, -0xef467f

    goto :goto_0

    .line 515
    :cond_1
    if-eqz p3, :cond_2

    .line 516
    nop

    .line 517
    const p1, 0xffffff

    and-int/2addr p1, p4

    const/high16 p2, -0x78000000

    or-int p4, p1, p2

    .line 518
    const/high16 p1, 0x3fc00000    # 1.5f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xe7e2cc

    goto :goto_0

    .line 520
    :cond_2
    nop

    .line 521
    nop

    .line 522
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xebe4d3

    const p4, -0xd7c9ac

    .line 524
    :goto_0
    const/high16 p3, 0x41300000    # 11.0f

    invoke-static {p0, p3}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p0

    invoke-static {p2, p0, p1, p4}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 528
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 529
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 530
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 531
    int-to-float p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 532
    if-lez p2, :cond_0

    .line 533
    invoke-virtual {v0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 535
    :cond_0
    return-object v0
.end method

.method public static show(Landroidx/fragment/app/FragmentActivity;)V
    .locals 45

    .line 77
    move-object/from16 v1, p0

    if-eqz v1, :cond_1a

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_17

    .line 81
    :cond_0
    const/4 v2, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 82
    nop

    .line 84
    const/16 v4, 0x1a

    const/4 v5, 0x1

    :try_start_1
    invoke-virtual {v3}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    if-lt v0, v5, :cond_1

    if-gt v0, v4, :cond_1

    .line 86
    goto :goto_0

    .line 89
    :cond_1
    const/4 v0, 0x1

    :goto_0
    move v6, v0

    goto :goto_1

    .line 88
    :catchall_0
    move-exception v0

    const/4 v6, 0x1

    .line 90
    :goto_1
    nop

    .line 92
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 93
    if-eqz v0, :cond_2

    iget v8, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v9, 0x0

    cmpl-float v8, v8, v9

    if-lez v8, :cond_2

    iget v8, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_2

    :cond_2
    const/high16 v8, 0x40000000    # 2.0f

    .line 94
    :goto_2
    if-eqz v0, :cond_3

    iget v9, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v9, :cond_3

    iget v9, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_3

    :cond_3
    const/high16 v9, 0x44700000    # 960.0f

    mul-float v9, v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 95
    :goto_3
    if-eqz v0, :cond_4

    iget v10, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez v10, :cond_4

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_4

    :cond_4
    const/high16 v0, 0x44070000    # 540.0f

    mul-float v0, v0, v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 97
    :goto_4
    int-to-float v10, v9

    const v11, 0x3f70a3d7    # 0.94f

    mul-float v10, v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v15

    .line 98
    int-to-float v10, v0

    const v11, 0x3f666666    # 0.9f

    mul-float v10, v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 99
    if-lt v9, v0, :cond_5

    const/4 v0, 0x3

    const/4 v12, 0x3

    goto :goto_5

    :cond_5
    const/4 v12, 0x2

    .line 101
    :goto_5
    new-instance v11, Landroid/app/Dialog;

    invoke-direct {v11, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v11, v5}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 103
    invoke-virtual {v11, v5}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 104
    invoke-virtual {v11, v5}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 107
    invoke-static {v6}, Lcom/iboupdate/GlobalThemeManager;->getSpecForTheme(I)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v10

    .line 108
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {v8, v0}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    .line 111
    const/high16 v13, 0x41400000    # 12.0f

    invoke-static {v8, v13}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v0

    invoke-static {v8, v13}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    invoke-virtual {v9, v4, v0, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    iget v0, v10, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgMid:I

    const v5, 0xffffff

    and-int/2addr v0, v5

    const/high16 v5, -0xb000000

    or-int/2addr v0, v5

    .line 114
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v8, v5}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v8, v5}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    iget v7, v10, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 112
    invoke-static {v0, v13, v5, v7}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 117
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 119
    const/16 v0, 0x10

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 120
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v13, -0x1

    invoke-direct {v0, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 122
    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v8, v13}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 123
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 127
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v2

    invoke-direct {v7, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 128
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    iput v13, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 129
    invoke-virtual {v0, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget v2, v10, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v8, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    const/4 v7, 0x0

    invoke-static {v2, v13, v7, v7}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 135
    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    move/from16 v24, v14

    const/4 v13, -0x2

    const/4 v14, 0x0

    invoke-direct {v0, v14, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    const-string v13, "Selecionar Tema"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 140
    :try_start_3
    invoke-static/range {p0 .. p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->getWordModel(Landroid/content/Context;)Lcom/flextv/livestore/models/WordModels;

    move-result-object v0

    .line 141
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_6

    invoke-virtual {v0}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_6

    .line 142
    invoke-virtual {v0}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v13, v0

    .line 145
    :cond_6
    goto :goto_6

    .line 144
    :catchall_1
    move-exception v0

    .line 147
    :goto_6
    :try_start_4
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 148
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " (1 \u2013 26)"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    const/4 v13, -0x1

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v14, 0x1

    invoke-virtual {v0, v13, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 151
    const/4 v7, 0x2

    const/high16 v13, 0x41800000    # 16.0f

    invoke-virtual {v0, v7, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 152
    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 153
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 156
    const-string v7, "Toque ou pressione OK na foto do tema desejado"

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    const v7, -0x6b5c48

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 158
    const/high16 v7, 0x41300000    # 11.0f

    const/4 v13, 0x2

    invoke-virtual {v0, v13, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 159
    const/4 v13, 0x1

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 160
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u2713 Tema "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v13, 0x1

    invoke-virtual {v0, v2, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 168
    const/4 v2, 0x2

    invoke-virtual {v0, v2, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 169
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-static {v8, v14}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v14

    move-object/from16 v27, v3

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v3

    invoke-virtual {v0, v13, v7, v14, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 170
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v3

    const v7, -0xef467f

    const/4 v13, 0x0

    invoke-static {v7, v3, v13, v13}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 174
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    const-string v3, "\u2715 Fechar"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-virtual {v0, v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 182
    const/high16 v3, 0x41300000    # 11.0f

    const/4 v7, 0x2

    invoke-virtual {v0, v7, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 183
    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 184
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v8, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v8, v14}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v3

    invoke-static {v8, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    invoke-static {v8, v14}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v2

    invoke-virtual {v0, v13, v3, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 185
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 186
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 187
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v3

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v8, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    const v2, -0xc4b290

    const v13, -0xe1d6c5

    invoke-static {v13, v3, v7, v2}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 188
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$1;

    invoke-direct {v2, v8}, Lcom/iboupdate/ThemeGalleryDialog$1;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 198
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$2;

    invoke-direct {v2, v11}, Lcom/iboupdate/ThemeGalleryDialog$2;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 204
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 209
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 210
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 211
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    const/4 v7, 0x0

    invoke-direct {v2, v5, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 215
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 216
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 217
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 218
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v8, v3}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    invoke-static {v8, v3}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    invoke-static {v8, v3}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v3

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v8, v13}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v14

    invoke-virtual {v2, v5, v7, v3, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 220
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v8, v3}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    .line 221
    const/4 v3, 0x2

    mul-int/lit8 v4, v4, 0x2

    sub-int v3, v15, v4

    invoke-static {v8, v13}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v4, v12, -0x1

    mul-int v4, v4, v5

    sub-int/2addr v3, v4

    .line 222
    const/high16 v4, 0x42f00000    # 120.0f

    invoke-static {v8, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    div-int/2addr v3, v12

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 223
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v8, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    sub-int/2addr v3, v7

    int-to-float v3, v3

    const/high16 v4, 0x41100000    # 9.0f

    mul-float v3, v3, v4

    const/high16 v7, 0x41800000    # 16.0f

    div-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 225
    const/16 v7, 0x1a

    new-array v14, v7, [Landroid/widget/ImageView;

    .line 226
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 227
    new-array v4, v7, [Landroid/view/View;

    .line 228
    add-int/lit8 v7, v12, 0x1a

    const/16 v18, 0x1

    add-int/lit8 v7, v7, -0x1

    div-int/2addr v7, v12

    move/from16 v28, v15

    new-array v15, v7, [Landroid/widget/LinearLayout;

    .line 230
    nop

    .line 231
    move-object/from16 v29, v0

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v7, :cond_18

    .line 232
    move/from16 v30, v7

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 233
    move-object/from16 v31, v9

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 234
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 235
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 236
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v32, v11

    move-object/from16 v33, v13

    const/4 v11, -0x2

    const/4 v13, -0x1

    invoke-direct {v9, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 238
    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v8, v13}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    iput v11, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 239
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    aput-object v7, v15, v0

    .line 242
    const/4 v11, 0x0

    :goto_8
    if-ge v11, v12, :cond_17

    .line 243
    mul-int v9, v0, v12

    add-int/2addr v9, v11

    const/16 v18, 0x1

    add-int/lit8 v9, v9, 0x1

    .line 244
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v36, v2

    move/from16 v34, v12

    move-object/from16 v35, v15

    const/4 v2, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v13, v2, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 246
    if-lez v11, :cond_7

    .line 247
    iput v5, v13, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 250
    :cond_7
    const/16 v2, 0x1a

    if-le v9, v2, :cond_8

    .line 251
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 252
    invoke-virtual {v9, v13}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    move/from16 v41, v3

    move/from16 v37, v5

    move/from16 v39, v6

    move/from16 v20, v8

    move-object/from16 v17, v10

    move/from16 v21, v11

    move-object/from16 v44, v14

    move/from16 v15, v24

    move-object/from16 v9, v27

    move-object/from16 v6, v31

    move-object/from16 v8, v32

    move-object/from16 v16, v33

    move/from16 v32, v34

    const/high16 v19, 0x3f800000    # 1.0f

    const/high16 v22, 0x41200000    # 10.0f

    const/high16 v23, 0x40a00000    # 5.0f

    const/high16 v24, 0x40000000    # 2.0f

    const/16 v25, 0x2

    const/high16 v26, 0x40c00000    # 6.0f

    const/16 v31, -0x2

    const/16 v33, -0x1

    goto/16 :goto_15

    .line 257
    :cond_8
    if-ne v9, v6, :cond_9

    const/4 v12, 0x1

    goto :goto_9

    :cond_9
    const/4 v12, 0x0

    .line 258
    :goto_9
    const/16 v15, 0x18

    if-ne v9, v15, :cond_a

    const/4 v15, 0x1

    goto :goto_a

    :cond_a
    const/4 v15, 0x0

    .line 259
    :goto_a
    invoke-static {v9}, Lcom/iboupdate/ThemeGalleryDialog;->isCustomNewTheme(I)Z

    move-result v16

    .line 261
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 262
    move/from16 v37, v5

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 263
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v8, v5}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    move/from16 v38, v11

    invoke-static {v8, v5}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    move/from16 v39, v6

    invoke-static {v8, v5}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v6

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-static {v8, v5}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    invoke-virtual {v2, v13, v11, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 265
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 266
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 267
    if-nez v15, :cond_c

    if-eqz v16, :cond_b

    goto :goto_b

    :cond_b
    const/4 v5, 0x0

    goto :goto_c

    :cond_c
    :goto_b
    const/4 v5, 0x1

    :goto_c
    iget v6, v10, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const/4 v11, 0x0

    invoke-static {v8, v11, v12, v5, v6}, Lcom/iboupdate/ThemeGalleryDialog;->makeCardBg(FZZZI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 268
    nop

    .line 269
    if-eqz v12, :cond_d

    const/high16 v5, 0x40c00000    # 6.0f

    goto :goto_d

    :cond_d
    const/high16 v5, 0x40000000    # 2.0f

    :goto_d
    invoke-static {v8, v5}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 273
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 274
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v6, v11, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 276
    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    const v13, -0xf5f0e4

    const/4 v6, 0x0

    invoke-static {v13, v11, v6, v6}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 278
    nop

    .line 279
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 282
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 283
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v11, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 286
    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 287
    add-int/lit8 v40, v9, -0x1

    aput-object v6, v14, v40

    .line 289
    if-nez v15, :cond_f

    if-eqz v16, :cond_e

    goto :goto_e

    :cond_e
    move/from16 v41, v3

    move-object/from16 v42, v10

    move-object/from16 v43, v14

    goto/16 :goto_11

    .line 290
    :cond_f
    :goto_e
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 291
    if-eqz v15, :cond_10

    const-string v13, "\u2605 NEON"

    goto :goto_f

    :cond_10
    const-string v13, "\u2605 NOVO"

    :goto_f
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    const/4 v13, -0x1

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 293
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v6, 0x1

    invoke-virtual {v11, v13, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 294
    const/high16 v6, 0x41100000    # 9.0f

    const/4 v13, 0x2

    invoke-virtual {v11, v13, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 295
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    move/from16 v41, v3

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v3

    move-object/from16 v42, v10

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    move-object/from16 v43, v14

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v14

    invoke-virtual {v11, v13, v3, v10, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 296
    nop

    .line 297
    if-eqz v15, :cond_11

    const v3, -0x1900d2ab

    goto :goto_10

    :cond_11
    const v3, -0x19f15a17

    .line 298
    :goto_10
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    .line 296
    const v6, -0x7f000001

    invoke-static {v3, v10, v13, v6}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 299
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x33

    const/4 v10, -0x2

    invoke-direct {v3, v10, v10, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 302
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    iput v10, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 303
    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    iput v10, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 304
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    invoke-virtual {v5, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 308
    :goto_11
    if-eqz v12, :cond_12

    .line 309
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 310
    const-string v6, "\u2713 ATUAL"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    const/4 v6, -0x1

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 312
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v10, 0x1

    invoke-virtual {v3, v6, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 313
    const/high16 v6, 0x41100000    # 9.0f

    const/4 v10, 0x2

    invoke-virtual {v3, v10, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 314
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v8, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    const/high16 v14, 0x40000000    # 2.0f

    invoke-static {v8, v14}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v13

    invoke-static {v8, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v6

    invoke-static {v8, v14}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    invoke-virtual {v3, v11, v13, v6, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 315
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v8, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v8, v13}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    const v6, -0x19ef467f

    const v13, -0x7f000001

    invoke-static {v6, v10, v11, v13}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 316
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x35

    const/4 v11, -0x2

    invoke-direct {v6, v11, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 319
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v8, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    iput v11, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 320
    invoke-static {v8, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    iput v11, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 321
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    goto :goto_12

    .line 308
    :cond_12
    const/high16 v14, 0x40000000    # 2.0f

    .line 325
    :goto_12
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 328
    const-string v3, ""

    const/4 v5, 0x1

    if-lt v9, v5, :cond_13

    :try_start_5
    sget-object v5, Lcom/iboupdate/ThemeGalleryDialog;->THEME_SUBTITLES:[Ljava/lang/String;

    array-length v5, v5

    if-gt v9, v5, :cond_13

    .line 329
    sget-object v5, Lcom/iboupdate/ThemeGalleryDialog;->THEME_SUBTITLES:[Ljava/lang/String;

    aget-object v5, v5, v40

    goto :goto_13

    :cond_13
    move-object v5, v3

    .line 330
    :goto_13
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 331
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Tema "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_14

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " \u2014 "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_14
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    if-eqz v12, :cond_15

    const v13, -0x911849

    goto :goto_14

    :cond_15
    if-eqz v15, :cond_16

    const/16 v13, -0x4c3a

    goto :goto_14

    :cond_16
    const/4 v13, -0x1

    :goto_14
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 333
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v5, 0x1

    invoke-virtual {v6, v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 334
    const/high16 v3, 0x41380000    # 11.5f

    const/4 v13, 0x2

    invoke-virtual {v6, v13, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 335
    const/16 v3, 0x11

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 336
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 337
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v5, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 339
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v8, v3}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    iput v10, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 340
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 343
    new-instance v5, Lcom/iboupdate/ThemeGalleryDialog$3;

    move v10, v9

    move-object/from16 v6, v31

    move-object v9, v5

    move v3, v10

    move-object/from16 v17, v42

    const/16 v19, -0x1

    move v10, v8

    move/from16 v20, v8

    move-object/from16 v8, v32

    move/from16 v21, v38

    const/16 v31, -0x2

    move v11, v12

    move/from16 v32, v34

    move v12, v15

    move-object/from16 v15, v33

    const/high16 v19, 0x3f800000    # 1.0f

    const/high16 v22, 0x41200000    # 10.0f

    const/16 v25, 0x2

    const/16 v33, -0x1

    move/from16 v13, v16

    move-object/from16 v16, v15

    move/from16 v15, v24

    move-object/from16 v44, v43

    const/high16 v23, 0x40a00000    # 5.0f

    const/high16 v24, 0x40000000    # 2.0f

    const/high16 v26, 0x40c00000    # 6.0f

    move-object/from16 v14, v17

    invoke-direct/range {v9 .. v14}, Lcom/iboupdate/ThemeGalleryDialog$3;-><init>(FZZZLcom/iboupdate/GlobalThemeManager$ThemeSpec;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 358
    new-instance v5, Lcom/iboupdate/ThemeGalleryDialog$4;

    move-object/from16 v9, v27

    invoke-direct {v5, v1, v8, v9, v3}, Lcom/iboupdate/ThemeGalleryDialog$4;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/app/Dialog;Lcom/flextv/livestore/models/AppInfoModel;I)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 365
    aput-object v2, v4, v40

    .line 366
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    :goto_15
    add-int/lit8 v11, v21, 0x1

    move-object/from16 v31, v6

    move-object/from16 v27, v9

    move/from16 v24, v15

    move-object/from16 v33, v16

    move-object/from16 v10, v17

    move/from16 v12, v32

    move-object/from16 v15, v35

    move-object/from16 v2, v36

    move/from16 v5, v37

    move/from16 v6, v39

    move/from16 v3, v41

    move-object/from16 v14, v44

    const/high16 v13, 0x41200000    # 10.0f

    move-object/from16 v32, v8

    move/from16 v8, v20

    goto/16 :goto_8

    .line 368
    :cond_17
    move-object/from16 v36, v2

    move/from16 v41, v3

    move/from16 v37, v5

    move/from16 v39, v6

    move/from16 v20, v8

    move-object/from16 v17, v10

    move-object/from16 v44, v14

    move-object/from16 v35, v15

    move/from16 v15, v24

    move-object/from16 v9, v27

    move-object/from16 v6, v31

    move-object/from16 v8, v32

    move-object/from16 v16, v33

    const/high16 v19, 0x3f800000    # 1.0f

    const/high16 v22, 0x41200000    # 10.0f

    const/high16 v23, 0x40a00000    # 5.0f

    const/high16 v24, 0x40000000    # 2.0f

    const/16 v25, 0x2

    const/high16 v26, 0x40c00000    # 6.0f

    const/16 v31, -0x2

    const/16 v33, -0x1

    move/from16 v32, v12

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    add-int/lit8 v0, v0, 0x1

    move-object v11, v8

    move-object/from16 v27, v9

    move/from16 v24, v15

    move-object/from16 v13, v16

    move-object/from16 v10, v17

    move/from16 v8, v20

    move/from16 v7, v30

    move/from16 v12, v32

    move-object/from16 v15, v35

    move/from16 v5, v37

    move/from16 v3, v41

    move-object/from16 v14, v44

    move-object v9, v6

    move/from16 v6, v39

    goto/16 :goto_7

    .line 371
    :cond_18
    move/from16 v39, v6

    move/from16 v20, v8

    move-object v6, v9

    move-object v8, v11

    move/from16 v32, v12

    move-object/from16 v16, v13

    move-object/from16 v44, v14

    move-object/from16 v35, v15

    move/from16 v15, v24

    move-object/from16 v0, v29

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 372
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 374
    invoke-virtual {v8, v6}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 375
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 376
    if-eqz v2, :cond_19

    .line 377
    move/from16 v3, v28

    invoke-virtual {v2, v3, v15}, Landroid/view/Window;->setLayout(II)V

    .line 378
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v5, 0x0

    invoke-direct {v3, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 379
    const v3, 0x3f47ae14    # 0.78f

    invoke-virtual {v2, v3}, Landroid/view/Window;->setDimAmount(F)V

    .line 382
    :cond_19
    const/4 v2, 0x1

    new-array v3, v2, [Z

    const/4 v2, 0x0

    aput-boolean v2, v3, v2

    .line 383
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$5;

    move-object/from16 v6, v16

    move-object/from16 v5, v44

    invoke-direct {v2, v3, v5, v6}, Lcom/iboupdate/ThemeGalleryDialog$5;-><init>([Z[Landroid/widget/ImageView;Ljava/util/List;)V

    invoke-virtual {v8, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 404
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    .line 407
    const/4 v2, 0x1

    add-int/lit8 v14, v39, -0x1

    .line 408
    div-int v10, v14, v32

    .line 409
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$6;

    move-object v9, v2

    move-object/from16 v11, v35

    move/from16 v12, v20

    move-object v13, v0

    move-object v15, v4

    invoke-direct/range {v9 .. v15}, Lcom/iboupdate/ThemeGalleryDialog$6;-><init>(I[Landroid/widget/LinearLayout;FLandroid/widget/ScrollView;I[Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 428
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v30

    .line 429
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 430
    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lcom/iboupdate/ThemeGalleryDialog$7;

    move-object/from16 v28, v4

    move-object/from16 v29, v3

    move-object/from16 v31, v6

    move-object/from16 v32, v0

    move-object/from16 v33, v5

    invoke-direct/range {v28 .. v33}, Lcom/iboupdate/ThemeGalleryDialog$7;-><init>([ZLandroid/content/Context;Ljava/util/List;Landroid/os/Handler;[Landroid/widget/ImageView;)V

    invoke-direct {v2, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 472
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 476
    goto :goto_16

    .line 473
    :catchall_2
    move-exception v0

    .line 474
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 475
    const-string v0, "Erro ao abrir galeria de temas"

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 477
    :goto_16
    return-void

    .line 78
    :cond_1a
    :goto_17
    return-void
.end method
