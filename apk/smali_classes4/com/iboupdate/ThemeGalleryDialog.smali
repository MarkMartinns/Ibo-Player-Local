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

    const-string v2, "Pilares + Menu"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Cart\u00f5es Destaque"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Barra Inferior"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Lista Esquerda"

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

    const-string v2, "Dock Compacto"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "4 \u00cdcones HD"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Grade Cl\u00e1ssica"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "4 Cart\u00f5es Esporte"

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

    const-string v2, "Painel Topo"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "Painel Roxo"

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

.method static synthetic access$200(FZZZ)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 39
    invoke-static {p0, p1, p2, p3}, Lcom/iboupdate/ThemeGalleryDialog;->makeCardBg(FZZZ)Landroid/graphics/drawable/GradientDrawable;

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

    .line 471
    :try_start_0
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    .line 472
    invoke-virtual {p2, p3}, Lcom/flextv/livestore/models/AppInfoModel;->setTheme(Ljava/lang/String;)V

    .line 473
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 474
    invoke-virtual {v0, p2}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 476
    :try_start_1
    invoke-static {p2}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 478
    goto :goto_0

    .line 477
    :catchall_0
    move-exception p2

    .line 480
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 482
    goto :goto_1

    .line 481
    :catchall_1
    move-exception p1

    .line 483
    :goto_1
    :try_start_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Tema "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    .line 484
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/flextv/livestore/activities/HomeActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 485
    const/high16 p2, 0x14000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 486
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    .line 487
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 489
    goto :goto_2

    .line 488
    :catchall_2
    move-exception p0

    .line 490
    :goto_2
    return-void
.end method

.method private static dp(FF)I
    .locals 0

    .line 528
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static makeCardBg(FZZZ)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 496
    if-eqz p1, :cond_0

    .line 497
    nop

    .line 498
    nop

    .line 499
    const/high16 p1, 0x40400000    # 3.0f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xe0d4b9

    const p3, -0xd2ab

    goto :goto_0

    .line 500
    :cond_0
    if-eqz p2, :cond_1

    .line 501
    nop

    .line 502
    nop

    .line 503
    const/high16 p1, 0x40000000    # 2.0f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xeadac8

    const p3, -0xef467f

    goto :goto_0

    .line 504
    :cond_1
    if-eqz p3, :cond_2

    .line 505
    nop

    .line 506
    nop

    .line 507
    const/high16 p1, 0x3fc00000    # 1.5f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xe4e6ce

    const p3, -0x5500d2ab

    goto :goto_0

    .line 509
    :cond_2
    nop

    .line 510
    nop

    .line 511
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p1

    const p2, -0xebe4d3

    const p3, -0xd7c9ac

    .line 513
    :goto_0
    const/high16 v0, 0x41300000    # 11.0f

    invoke-static {p0, v0}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result p0

    invoke-static {p2, p0, p1, p3}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 517
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 518
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 519
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 520
    int-to-float p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 521
    if-lez p2, :cond_0

    .line 522
    invoke-virtual {v0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 524
    :cond_0
    return-object v0
.end method

.method public static show(Landroidx/fragment/app/FragmentActivity;)V
    .locals 34

    .line 73
    move-object/from16 v1, p0

    if-eqz v1, :cond_15

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_12

    .line 77
    :cond_0
    const/4 v2, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 78
    nop

    .line 80
    const/16 v4, 0x1a

    const/4 v5, 0x1

    :try_start_1
    invoke-virtual {v3}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    if-lt v0, v5, :cond_1

    if-gt v0, v4, :cond_1

    .line 82
    goto :goto_0

    .line 85
    :cond_1
    const/4 v0, 0x1

    :goto_0
    move v6, v0

    goto :goto_1

    .line 84
    :catchall_0
    move-exception v0

    const/4 v6, 0x1

    .line 86
    :goto_1
    nop

    .line 88
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 89
    if-eqz v0, :cond_2

    iget v8, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v9, 0x0

    cmpl-float v8, v8, v9

    if-lez v8, :cond_2

    iget v8, v0, Landroid/util/DisplayMetrics;->density:F

    move v12, v8

    goto :goto_2

    :cond_2
    const/high16 v12, 0x40000000    # 2.0f

    .line 90
    :goto_2
    if-eqz v0, :cond_3

    iget v8, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v8, :cond_3

    iget v8, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_3

    :cond_3
    const/high16 v8, 0x44700000    # 960.0f

    mul-float v8, v8, v12

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 91
    :goto_3
    if-eqz v0, :cond_4

    iget v9, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez v9, :cond_4

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_4

    :cond_4
    const/high16 v0, 0x44070000    # 540.0f

    mul-float v0, v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 93
    :goto_4
    int-to-float v9, v8

    const v10, 0x3f70a3d7    # 0.94f

    mul-float v9, v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 94
    int-to-float v10, v0

    const v11, 0x3f666666    # 0.9f

    mul-float v10, v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 95
    if-lt v8, v0, :cond_5

    const/4 v0, 0x3

    const/4 v8, 0x3

    goto :goto_5

    :cond_5
    const/4 v8, 0x2

    .line 97
    :goto_5
    new-instance v13, Landroid/app/Dialog;

    invoke-direct {v13, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 98
    invoke-virtual {v13, v5}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 99
    invoke-virtual {v13, v5}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 100
    invoke-virtual {v13, v5}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 103
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {v12, v0}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v15

    .line 106
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v0

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    invoke-virtual {v14, v15, v0, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    const/high16 v11, 0x41800000    # 16.0f

    invoke-static {v12, v11}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v0

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    const v11, -0xd7c9ac

    const v5, -0x8f4efe3

    invoke-static {v5, v0, v4, v11}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 110
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    const/16 v0, 0x10

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 113
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v11, -0x1

    invoke-direct {v0, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 115
    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v12, v11}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    iput v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 116
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 120
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v2

    invoke-direct {v5, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 121
    invoke-static {v12, v11}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v2

    iput v2, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 122
    invoke-virtual {v0, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    const v2, -0xd2ab

    const/4 v7, 0x0

    invoke-static {v2, v5, v7, v7}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 124
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 128
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 129
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    const/4 v11, 0x0

    invoke-direct {v0, v11, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    const-string v7, "Selecionar Tema"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 133
    :try_start_3
    invoke-static/range {p0 .. p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->getWordModel(Landroid/content/Context;)Lcom/flextv/livestore/models/WordModels;

    move-result-object v0

    .line 134
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_6

    invoke-virtual {v0}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_6

    .line 135
    invoke-virtual {v0}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v7, v0

    .line 138
    :cond_6
    goto :goto_6

    .line 137
    :catchall_1
    move-exception v0

    .line 140
    :goto_6
    :try_start_4
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, " (1 \u2013 26)"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    const/4 v7, -0x1

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v11, 0x1

    invoke-virtual {v0, v7, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 144
    const/4 v5, 0x2

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v0, v5, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 145
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 146
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 149
    const-string v5, "Toque ou pressione OK na foto do tema desejado"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    const v5, -0x6b5c48

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    const/high16 v5, 0x41300000    # 11.0f

    const/4 v7, 0x2

    invoke-virtual {v0, v7, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 152
    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 153
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 158
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u2713 Tema "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 160
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-virtual {v0, v2, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 161
    const/4 v2, 0x2

    invoke-virtual {v0, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 162
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {v12, v11}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    move/from16 v17, v10

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    invoke-virtual {v0, v7, v5, v11, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 163
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    const v7, -0xef467f

    const/4 v10, 0x0

    invoke-static {v7, v5, v10, v10}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 164
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 166
    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 167
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 172
    const-string v5, "\u2715 Fechar"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    const/4 v5, -0x1

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 174
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-virtual {v0, v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 175
    const/high16 v5, 0x41300000    # 11.0f

    const/4 v7, 0x2

    invoke-virtual {v0, v7, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 176
    const/16 v5, 0x11

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 177
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v12, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v12, v11}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    invoke-static {v12, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    invoke-static {v12, v11}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v2

    invoke-virtual {v0, v10, v5, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 178
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 179
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 180
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    const v2, -0xc4b290

    const v10, -0xe1d6c5

    invoke-static {v10, v5, v7, v2}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 181
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$1;

    invoke-direct {v2, v12}, Lcom/iboupdate/ThemeGalleryDialog$1;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 191
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$2;

    invoke-direct {v2, v13}, Lcom/iboupdate/ThemeGalleryDialog$2;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 202
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 203
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 204
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    const/4 v7, 0x0

    invoke-direct {v2, v5, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 208
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 209
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 210
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 211
    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v12, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v11

    invoke-virtual {v2, v5, v7, v4, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 213
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    .line 214
    const/4 v4, 0x2

    mul-int/lit8 v15, v15, 0x2

    sub-int v4, v9, v15

    invoke-static {v12, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    sub-int/2addr v4, v7

    add-int/lit8 v7, v8, -0x1

    mul-int v7, v7, v5

    sub-int/2addr v4, v7

    .line 215
    const/high16 v7, 0x42f00000    # 120.0f

    invoke-static {v12, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    div-int/2addr v4, v8

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 216
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v12, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    sub-int/2addr v4, v10

    int-to-float v4, v4

    const/high16 v7, 0x41100000    # 9.0f

    mul-float v4, v4, v7

    const/high16 v10, 0x41800000    # 16.0f

    div-float/2addr v4, v10

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 218
    const/16 v10, 0x1a

    new-array v15, v10, [Landroid/widget/ImageView;

    .line 219
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 220
    new-array v7, v10, [Landroid/view/View;

    .line 221
    add-int/lit8 v10, v8, 0x1a

    const/16 v16, 0x1

    add-int/lit8 v10, v10, -0x1

    div-int/2addr v10, v8

    move-object/from16 v18, v11

    new-array v11, v10, [Landroid/widget/LinearLayout;

    .line 223
    nop

    .line 224
    move/from16 v19, v9

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v10, :cond_13

    .line 225
    move/from16 v20, v10

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 226
    move-object/from16 v21, v14

    const/4 v14, 0x0

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 227
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 228
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 229
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v22, v2

    move-object/from16 v23, v7

    const/4 v2, -0x2

    const/4 v7, -0x1

    invoke-direct {v14, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 231
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 232
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    aput-object v10, v11, v9

    .line 235
    const/4 v7, 0x0

    :goto_8
    if-ge v7, v8, :cond_12

    .line 236
    mul-int v14, v9, v8

    add-int/2addr v14, v7

    const/16 v16, 0x1

    add-int/lit8 v14, v14, 0x1

    .line 237
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v24, v11

    const/4 v8, -0x2

    const/4 v9, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 239
    if-lez v7, :cond_7

    .line 240
    iput v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 243
    :cond_7
    const/16 v8, 0x1a

    if-le v14, v8, :cond_8

    .line 244
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 245
    invoke-virtual {v9, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    move-object/from16 v29, v0

    move/from16 v30, v4

    move/from16 v27, v5

    move/from16 v28, v6

    move/from16 v32, v7

    move-object v2, v10

    move-object/from16 v31, v15

    const/high16 v0, 0x40c00000    # 6.0f

    const/4 v7, -0x2

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v15, -0x1

    goto/16 :goto_10

    .line 250
    :cond_8
    if-ne v14, v6, :cond_9

    const/4 v9, 0x1

    goto :goto_9

    :cond_9
    const/4 v9, 0x0

    .line 251
    :goto_9
    const/16 v11, 0x18

    if-ne v14, v11, :cond_a

    const/4 v11, 0x1

    goto :goto_a

    :cond_a
    const/4 v11, 0x0

    .line 253
    :goto_a
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 254
    move/from16 v27, v5

    const/4 v5, 0x1

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 255
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    move/from16 v28, v6

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v6

    move-object/from16 v29, v0

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v0

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v2

    invoke-virtual {v8, v5, v6, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 257
    const/4 v2, 0x1

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 258
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 259
    const/4 v2, 0x0

    invoke-static {v12, v2, v9, v11}, Lcom/iboupdate/ThemeGalleryDialog;->makeCardBg(FZZZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    nop

    .line 261
    if-eqz v9, :cond_b

    const/high16 v0, 0x40c00000    # 6.0f

    goto :goto_b

    :cond_b
    const/high16 v0, 0x40000000    # 2.0f

    :goto_b
    invoke-static {v12, v0}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 265
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 266
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v2, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 268
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v5

    const v6, -0xf5f0e4

    const/4 v2, 0x0

    invoke-static {v6, v5, v2, v2}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 270
    nop

    .line 271
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 274
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 275
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 278
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 279
    add-int/lit8 v5, v14, -0x1

    aput-object v2, v15, v5

    .line 281
    if-eqz v11, :cond_c

    .line 282
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 283
    const-string v2, "\u2605 NEON"

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    const/4 v2, -0x1

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 285
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    move/from16 v30, v4

    const/4 v4, 0x1

    invoke-virtual {v6, v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 286
    const/high16 v2, 0x41100000    # 9.0f

    const/4 v4, 0x2

    invoke-virtual {v6, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 287
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    move-object/from16 v31, v15

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v15

    move/from16 v32, v7

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    move-object/from16 v33, v10

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v10

    invoke-virtual {v6, v4, v15, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 288
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v12, v2}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    const v2, -0x1900d2ab

    const v10, -0x7f000001

    invoke-static {v2, v4, v7, v10}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 289
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x33

    const/4 v7, -0x2

    invoke-direct {v2, v7, v7, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 292
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 293
    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 294
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    goto :goto_c

    .line 281
    :cond_c
    move/from16 v30, v4

    move/from16 v32, v7

    move-object/from16 v33, v10

    move-object/from16 v31, v15

    .line 298
    :goto_c
    if-eqz v9, :cond_d

    .line 299
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 300
    const-string v4, "\u2713 ATUAL"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 301
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 302
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v6, 0x1

    invoke-virtual {v2, v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 303
    const/high16 v4, 0x41100000    # 9.0f

    const/4 v6, 0x2

    invoke-virtual {v2, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 304
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v12, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v12, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v15

    invoke-static {v12, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v4

    invoke-static {v12, v10}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v6

    invoke-virtual {v2, v7, v15, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 305
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v12, v4}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v12, v7}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v15

    const v4, -0x19ef467f

    const v7, -0x7f000001

    invoke-static {v4, v6, v15, v7}, Lcom/iboupdate/ThemeGalleryDialog;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 306
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x35

    const/4 v7, -0x2

    invoke-direct {v4, v7, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 309
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v12, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 310
    invoke-static {v12, v6}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v7

    iput v7, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 311
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    goto :goto_d

    .line 298
    :cond_d
    const/high16 v10, 0x40000000    # 2.0f

    .line 315
    :goto_d
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 318
    const-string v0, ""

    const/4 v2, 0x1

    if-lt v14, v2, :cond_e

    :try_start_5
    sget-object v2, Lcom/iboupdate/ThemeGalleryDialog;->THEME_SUBTITLES:[Ljava/lang/String;

    array-length v2, v2

    if-gt v14, v2, :cond_e

    .line 319
    sget-object v2, Lcom/iboupdate/ThemeGalleryDialog;->THEME_SUBTITLES:[Ljava/lang/String;

    aget-object v2, v2, v5

    goto :goto_e

    :cond_e
    move-object v2, v0

    .line 320
    :goto_e
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 321
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Tema "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " \u2014 "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_f
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 322
    if-eqz v9, :cond_10

    const v7, -0x911849

    goto :goto_f

    :cond_10
    if-eqz v11, :cond_11

    const/16 v7, -0x4c3a

    goto :goto_f

    :cond_11
    const/4 v7, -0x1

    :goto_f
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 323
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v4, v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 324
    const/high16 v0, 0x41380000    # 11.5f

    const/4 v6, 0x2

    invoke-virtual {v4, v6, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 325
    const/16 v0, 0x11

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 326
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 327
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v15, -0x1

    invoke-direct {v2, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 329
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {v12, v0}, Lcom/iboupdate/ThemeGalleryDialog;->dp(FF)I

    move-result v6

    iput v6, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 330
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$3;

    invoke-direct {v2, v12, v9, v11}, Lcom/iboupdate/ThemeGalleryDialog$3;-><init>(FZZ)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 348
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$4;

    invoke-direct {v2, v1, v13, v3, v14}, Lcom/iboupdate/ThemeGalleryDialog$4;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/app/Dialog;Lcom/flextv/livestore/models/AppInfoModel;I)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    aput-object v8, v23, v5

    .line 356
    move-object/from16 v2, v33

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 235
    :goto_10
    add-int/lit8 v4, v32, 0x1

    move-object v10, v2

    move v7, v4

    move-object/from16 v11, v24

    move/from16 v8, v25

    move/from16 v9, v26

    move/from16 v5, v27

    move/from16 v6, v28

    move-object/from16 v0, v29

    move/from16 v4, v30

    move-object/from16 v15, v31

    const/high16 v2, 0x41200000    # 10.0f

    goto/16 :goto_8

    .line 358
    :cond_12
    move-object/from16 v29, v0

    move/from16 v30, v4

    move/from16 v27, v5

    move/from16 v28, v6

    move/from16 v25, v8

    move/from16 v26, v9

    move-object v2, v10

    move-object/from16 v24, v11

    move-object/from16 v31, v15

    const/high16 v0, 0x40c00000    # 6.0f

    const/4 v7, -0x2

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v15, -0x1

    move-object/from16 v4, v22

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    add-int/lit8 v9, v26, 0x1

    move-object v2, v4

    move/from16 v10, v20

    move-object/from16 v14, v21

    move-object/from16 v7, v23

    move-object/from16 v11, v24

    move/from16 v8, v25

    move/from16 v5, v27

    move/from16 v6, v28

    move-object/from16 v0, v29

    move/from16 v4, v30

    move-object/from16 v15, v31

    goto/16 :goto_7

    .line 361
    :cond_13
    move-object/from16 v29, v0

    move-object v4, v2

    move/from16 v28, v6

    move-object/from16 v23, v7

    move/from16 v25, v8

    move-object/from16 v24, v11

    move-object/from16 v21, v14

    move-object/from16 v31, v15

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 362
    move-object/from16 v2, v21

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 364
    invoke-virtual {v13, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 365
    invoke-virtual {v13}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 366
    if-eqz v2, :cond_14

    .line 367
    move/from16 v4, v17

    move/from16 v3, v19

    invoke-virtual {v2, v3, v4}, Landroid/view/Window;->setLayout(II)V

    .line 368
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 369
    const v3, 0x3f47ae14    # 0.78f

    invoke-virtual {v2, v3}, Landroid/view/Window;->setDimAmount(F)V

    .line 372
    :cond_14
    const/4 v2, 0x1

    new-array v3, v2, [Z

    const/4 v2, 0x0

    aput-boolean v2, v3, v2

    .line 373
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$5;

    move-object/from16 v5, v18

    move-object/from16 v4, v31

    invoke-direct {v2, v3, v4, v5}, Lcom/iboupdate/ThemeGalleryDialog$5;-><init>([Z[Landroid/widget/ImageView;Ljava/util/List;)V

    invoke-virtual {v13, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 394
    invoke-virtual {v13}, Landroid/app/Dialog;->show()V

    .line 397
    const/4 v2, 0x1

    add-int/lit8 v14, v28, -0x1

    .line 398
    div-int v10, v14, v25

    .line 399
    new-instance v2, Lcom/iboupdate/ThemeGalleryDialog$6;

    move-object v9, v2

    move-object/from16 v11, v24

    move-object v13, v0

    move-object/from16 v15, v23

    invoke-direct/range {v9 .. v15}, Lcom/iboupdate/ThemeGalleryDialog$6;-><init>(I[Landroid/widget/LinearLayout;FLandroid/widget/ScrollView;I[Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 418
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v20

    .line 419
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 420
    new-instance v2, Ljava/lang/Thread;

    new-instance v6, Lcom/iboupdate/ThemeGalleryDialog$7;

    move-object/from16 v18, v6

    move-object/from16 v19, v3

    move-object/from16 v21, v5

    move-object/from16 v22, v0

    move-object/from16 v23, v4

    invoke-direct/range {v18 .. v23}, Lcom/iboupdate/ThemeGalleryDialog$7;-><init>([ZLandroid/content/Context;Ljava/util/List;Landroid/os/Handler;[Landroid/widget/ImageView;)V

    invoke-direct {v2, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 462
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 466
    goto :goto_11

    .line 463
    :catchall_2
    move-exception v0

    .line 464
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 465
    const-string v0, "Erro ao abrir galeria de temas"

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 467
    :goto_11
    return-void

    .line 74
    :cond_15
    :goto_12
    return-void
.end method
