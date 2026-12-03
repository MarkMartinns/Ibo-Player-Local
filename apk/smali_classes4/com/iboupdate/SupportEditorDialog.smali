.class public Lcom/iboupdate/SupportEditorDialog;
.super Ljava/lang/Object;
.source "SupportEditorDialog.java"


# static fields
.field private static final GRACE_MS:J = 0xf731400L

.field private static final INTERVAL_MS:J = 0x1823cf400L

.field private static final KEY_FIRST_LAUNCH:Ljava/lang/String; = "first_launch_ms"

.field private static final KEY_LAST_SHOWN:Ljava/lang/String; = "last_shown_ms"

.field private static final KEY_NEVER_SHOW:Ljava/lang/String; = "never_show"

.field private static final PREFS_NAME:Ljava/lang/String; = "ibo_support_editor_prefs"

.field private static final WALLET_BTC_ADDR:Ljava/lang/String; = "14jUUczHn9KrGJNCuFCR6GaEXgsUniri46"

.field private static final WALLET_BTC_NAME:Ljava/lang/String; = "Bitcoin (BTC)"

.field private static final WALLET_BTC_TICKER:Ljava/lang/String; = "BTC"

.field private static final WALLET_USDT_ADDR:Ljava/lang/String; = "0x657d8ad06ef005e590d865deb250c132d6b41881"

.field private static final WALLET_USDT_NAME:Ljava/lang/String; = "USDT (Ethereum ERC-20)"

.field private static final WALLET_USDT_TICKER:Ljava/lang/String; = "USDT \u2022 ERC-20"

.field private static volatile sPromptEvaluatedThisSession:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const/4 v0, 0x0

    sput-boolean v0, Lcom/iboupdate/SupportEditorDialog;->sPromptEvaluatedThisSession:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/iboupdate/SupportEditorDialog;->showGentlePrompt(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/SharedPreferences;Z)V
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/iboupdate/SupportEditorDialog;->recordDismiss(Landroid/content/SharedPreferences;Z)V

    return-void
.end method

.method static synthetic access$200(FF)I
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 33
    invoke-static {p0, p1, p2, p3}, Lcom/iboupdate/SupportEditorDialog;->copyAddress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private static buildWalletCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/LinearLayout;
    .locals 16

    .line 391
    move-object/from16 v1, p0

    move-object/from16 v7, p5

    move/from16 v6, p6

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 392
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 393
    const/16 v2, 0x10

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 394
    const/4 v2, 0x1

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 395
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 396
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v6, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v6, v5}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v9

    invoke-static {v6, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v10

    invoke-static {v6, v5}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v11

    invoke-virtual {v8, v4, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 397
    iget v4, v7, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    invoke-static {v6, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v6, v9}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v10

    iget v11, v7, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    invoke-static {v4, v3, v10, v11}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 399
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 400
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 401
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v4, v0, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 404
    move-object/from16 v9, p2

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget v9, v7, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 406
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v9, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 407
    const/high16 v9, 0x41180000    # 9.5f

    const/4 v11, 0x2

    invoke-virtual {v4, v11, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 408
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 410
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 411
    move-object/from16 v9, p1

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    const/4 v12, -0x1

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 413
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v13, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 414
    const/high16 v13, 0x41500000    # 13.0f

    invoke-virtual {v4, v11, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 415
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 418
    move-object/from16 v13, p3

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 419
    const v14, -0x1d1710

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 420
    const/high16 v14, 0x41280000    # 10.5f

    invoke-virtual {v4, v11, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 421
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 422
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 423
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 425
    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v6, v10}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v10

    iput v10, v15, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 426
    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 428
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 431
    if-eqz p4, :cond_0

    const-string v3, "Copy"

    goto :goto_0

    :cond_0
    const-string v3, "Copiar"

    :goto_0
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 433
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 434
    invoke-virtual {v10, v11, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 435
    invoke-static {v6, v5}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v6, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v4

    invoke-static {v6, v5}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v11

    invoke-static {v6, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    invoke-virtual {v10, v2, v4, v11, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 436
    iget v2, v7, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v6, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    invoke-static {v2, v3, v0, v0}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 437
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 439
    invoke-static {v6, v5}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 440
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 443
    new-instance v0, Lcom/iboupdate/SupportEditorDialog$5;

    invoke-direct {v0, v7, v6}, Lcom/iboupdate/SupportEditorDialog$5;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 459
    new-instance v11, Lcom/iboupdate/SupportEditorDialog$6;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object v5, v10

    move/from16 v6, p6

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/iboupdate/SupportEditorDialog$6;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/TextView;FLcom/iboupdate/GlobalThemeManager$ThemeSpec;)V

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    return-object v8
.end method

.method private static copyAddress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 483
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 484
    instance-of v1, v0, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_0

    .line 485
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 486
    check-cast v0, Landroid/content/ClipboardManager;

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 488
    :cond_0
    nop

    .line 490
    if-eqz p3, :cond_1

    const-string p1, "Address copied to clipboard!"

    goto :goto_0

    :cond_1
    const-string p1, "Endere\u00e7o copiado para a \u00e1rea de transfer\u00eancia!"

    .line 488
    :goto_0
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 491
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 493
    goto :goto_1

    .line 492
    :catchall_0
    move-exception p0

    .line 494
    :goto_1
    return-void
.end method

.method private static dp(FF)I
    .locals 0

    .line 542
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static getDensity(Landroid/content/Context;)F
    .locals 2

    .line 534
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 535
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 537
    :cond_0
    goto :goto_0

    .line 536
    :catchall_0
    move-exception p0

    .line 538
    :goto_0
    const/high16 p0, 0x40000000    # 2.0f

    return p0
.end method

.method public static getMenuTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-static {p0}, Lcom/iboupdate/SupportEditorDialog;->isEnglish(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Support Editor"

    goto :goto_0

    :cond_0
    const-string p0, "Apoiar o Editor"

    :goto_0
    return-object p0
.end method

.method private static isEnglish(Landroid/content/Context;)Z
    .locals 1

    .line 525
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 526
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 527
    :catchall_0
    move-exception p0

    .line 528
    const/4 p0, 0x0

    return p0
.end method

.method private static makeDialogBtn(Landroid/app/Activity;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/TextView;
    .locals 5

    .line 499
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 500
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 501
    const/4 p0, -0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 502
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 503
    const/4 p1, 0x2

    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v0, p1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 504
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 505
    const/high16 p1, 0x41400000    # 12.0f

    invoke-static {p4, p1}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p4, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v4

    invoke-static {p4, p1}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result p1

    invoke-static {p4, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    invoke-virtual {v0, v2, v4, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 506
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 507
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 508
    nop

    .line 509
    if-eqz p2, :cond_0

    iget p1, p3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    goto :goto_0

    :cond_0
    iget p1, p3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    .line 510
    :goto_0
    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {p4, v1}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p4, v2}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    iget p0, p3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 508
    :goto_1
    invoke-static {p1, v1, v2, p0}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 511
    new-instance p0, Lcom/iboupdate/SupportEditorDialog$7;

    invoke-direct {p0, p3, p2, p4}, Lcom/iboupdate/SupportEditorDialog$7;-><init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;ZF)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 520
    return-object v0
.end method

.method public static maybeShowPeriodicPrompt(Landroid/app/Activity;)V
    .locals 10

    .line 63
    const-string v0, "first_launch_ms"

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_5

    sget-boolean v1, Lcom/iboupdate/SupportEditorDialog;->sPromptEvaluatedThisSession:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 66
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/iboupdate/SupportEditorDialog;->sPromptEvaluatedThisSession:Z

    .line 68
    :try_start_0
    const-string v1, "ibo_support_editor_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 69
    const-string v3, "never_show"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 70
    return-void

    .line 72
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 73
    const-wide/16 v4, 0x0

    invoke-interface {v1, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 74
    cmp-long v8, v6, v4

    if-nez v8, :cond_2

    .line 75
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    return-void

    .line 78
    :cond_2
    sub-long v6, v2, v6

    const-wide/32 v8, 0xf731400

    cmp-long v0, v6, v8

    if-gez v0, :cond_3

    .line 79
    return-void

    .line 81
    :cond_3
    const-string v0, "last_shown_ms"

    invoke-interface {v1, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 82
    cmp-long v0, v6, v4

    if-eqz v0, :cond_4

    sub-long/2addr v2, v6

    const-wide v4, 0x1823cf400L

    cmp-long v0, v2, v4

    if-gez v0, :cond_4

    .line 83
    return-void

    .line 85
    :cond_4
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/iboupdate/SupportEditorDialog$1;

    invoke-direct {v2, p0, v1}, Lcom/iboupdate/SupportEditorDialog$1;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    const-wide/16 v3, 0x898

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    goto :goto_0

    .line 93
    :catchall_0
    move-exception p0

    .line 95
    :goto_0
    return-void

    .line 64
    :cond_5
    :goto_1
    return-void
.end method

.method private static recordDismiss(Landroid/content/SharedPreferences;Z)V
    .locals 3

    .line 225
    :try_start_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 226
    const-string v0, "last_shown_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 227
    if-eqz p1, :cond_0

    .line 228
    const-string p1, "never_show"

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 230
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    goto :goto_0

    .line 231
    :catchall_0
    move-exception p0

    .line 233
    :goto_0
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 17

    .line 240
    move-object/from16 v0, p0

    const-string v1, "IBO Player Pro Local \u2022 Mark (@MarkMartinns)"

    if-eqz v0, :cond_9

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_8

    .line 244
    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/SupportEditorDialog;->isEnglish(Landroid/content/Context;)Z

    move-result v8

    .line 245
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v9

    .line 246
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/SupportEditorDialog;->getDensity(Landroid/content/Context;)F

    move-result v10

    .line 248
    new-instance v11, Landroid/app/Dialog;

    invoke-direct {v11, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 249
    const/4 v2, 0x1

    invoke-virtual {v11, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 250
    invoke-virtual {v11, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 251
    invoke-virtual {v11, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 253
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 255
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v10, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v4

    .line 256
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v10, v5}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v6

    invoke-static {v10, v5}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v5

    invoke-virtual {v12, v4, v6, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 257
    iget v4, v9, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgMid:I

    const v5, 0xffffff

    and-int/2addr v4, v5

    const/high16 v5, -0x9000000

    or-int/2addr v4, v5

    .line 259
    invoke-static {v10, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v5

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-static {v10, v6}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v6

    iget v7, v9, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 257
    invoke-static {v4, v5, v6, v7}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 262
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 263
    const/4 v13, 0x0

    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 264
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 265
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-direct {v5, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 267
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v10, v7}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v6

    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 268
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 271
    const-string v6, "\u2764"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 273
    const/4 v6, 0x2

    invoke-virtual {v5, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 274
    const/16 v3, 0x11

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 275
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42080000    # 34.0f

    invoke-static {v10, v6}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v14

    invoke-static {v10, v6}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v6

    invoke-direct {v3, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 276
    invoke-static {v10, v7}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v6

    iput v6, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 277
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    iget v3, v9, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const/high16 v6, 0x41880000    # 17.0f

    invoke-static {v10, v6}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v6

    invoke-static {v3, v6, v13, v13}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 279
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 282
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 283
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v13, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 286
    if-eqz v8, :cond_1

    const-string v6, "Support & Donations"

    goto :goto_0

    :cond_1
    const-string v6, "Apoiar o Editor"

    :goto_0
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 289
    const/high16 v6, 0x41800000    # 16.0f

    const/4 v14, 0x2

    invoke-virtual {v5, v14, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 290
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 291
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 294
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    iget v1, v9, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 296
    const/high16 v1, 0x41280000    # 10.5f

    const/4 v6, 0x2

    invoke-virtual {v5, v6, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 297
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 298
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2715 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v8, :cond_2

    const-string v3, "Close"

    goto :goto_1

    :cond_2
    const-string v3, "Fechar"

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v13, v9, v10}, Lcom/iboupdate/SupportEditorDialog;->makeDialogBtn(Landroid/app/Activity;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/TextView;

    move-result-object v1

    .line 302
    new-instance v3, Lcom/iboupdate/SupportEditorDialog$4;

    invoke-direct {v3, v11}, Lcom/iboupdate/SupportEditorDialog$4;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 308
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    new-instance v14, Landroid/widget/ScrollView;

    invoke-direct {v14, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 313
    invoke-virtual {v14, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 314
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 320
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 321
    if-eqz v8, :cond_3

    .line 322
    const-string v3, "If this app is useful to you, you can support IBO Player Pro Local development via USDT (ERC-20) or Bitcoin (BTC) below. Tap or press OK on any wallet to copy the address."

    goto :goto_2

    .line 323
    :cond_3
    const-string v3, "Se este aplicativo \u00e9 \u00fatil para voc\u00ea, pode apoiar o desenvolvimento do IBO Player Pro Local via USDT (ERC-20) ou Bitcoin (BTC) abaixo. Toque ou pressione OK para copiar a chave."

    .line 321
    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 324
    const v3, -0x342a1f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 325
    const/high16 v3, 0x41380000    # 11.5f

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 326
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 328
    invoke-static {v10, v7}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 329
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 333
    if-eqz v8, :cond_4

    const-string v3, "CRYPTOCURRENCY WALLETS"

    goto :goto_3

    :cond_4
    const-string v3, "CHAVES DE APOIO (MESMAS DO FLUXTUBE)"

    :goto_3
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 334
    iget v3, v9, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 335
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 336
    const/high16 v2, 0x41180000    # 9.5f

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 337
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 339
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v10, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 340
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 343
    const-string v2, "USDT (Ethereum ERC-20)"

    const-string v3, "USDT \u2022 ERC-20"

    const-string v4, "0x657d8ad06ef005e590d865deb250c132d6b41881"

    move-object/from16 v1, p0

    const/16 v13, 0x11

    const/16 v16, 0x2

    move v5, v8

    move-object v13, v6

    move-object v6, v9

    move v7, v10

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/SupportEditorDialog;->buildWalletCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 345
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 347
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v10, v2}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 348
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 351
    const-string v2, "Bitcoin (BTC)"

    const-string v3, "BTC"

    const-string v4, "14jUUczHn9KrGJNCuFCR6GaEXgsUniri46"

    move-object/from16 v1, p0

    move v5, v8

    move-object v6, v9

    move-object v9, v7

    move v7, v10

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/SupportEditorDialog;->buildWalletCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 353
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 355
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v10, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 356
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 359
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 360
    if-eqz v8, :cond_5

    const-string v2, "Thank you for your support! \u2764\ufe0f"

    goto :goto_4

    :cond_5
    const-string v2, "Obrigado pelo seu apoio! \u2764\ufe0f"

    :goto_4
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    const v2, -0x6b5c48

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 362
    const/high16 v2, 0x41300000    # 11.0f

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 363
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 364
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 366
    invoke-virtual {v14, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 367
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 369
    invoke-virtual {v11, v12}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 370
    invoke-virtual {v11}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 371
    if-eqz v1, :cond_8

    .line 372
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 373
    if-eqz v0, :cond_6

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v2, :cond_6

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_5

    :cond_6
    const/high16 v2, 0x44200000    # 640.0f

    invoke-static {v10, v2}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v2

    .line 374
    :goto_5
    if-eqz v0, :cond_7

    iget v3, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez v3, :cond_7

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_6

    :cond_7
    const/high16 v0, 0x43c80000    # 400.0f

    invoke-static {v10, v0}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v0

    .line 375
    :goto_6
    const/high16 v3, 0x44020000    # 520.0f

    invoke-static {v10, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    int-to-float v2, v2

    const v4, 0x3f6b851f    # 0.92f

    mul-float v2, v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 376
    int-to-float v0, v0

    const v3, 0x3f666666    # 0.9f

    mul-float v0, v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v15, v0}, Ljava/lang/Math;->min(II)I

    .line 377
    invoke-virtual {v1, v2, v15}, Landroid/view/Window;->setLayout(II)V

    .line 378
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 379
    const v0, 0x3f47ae14    # 0.78f

    invoke-virtual {v1, v0}, Landroid/view/Window;->setDimAmount(F)V

    .line 381
    :cond_8
    invoke-virtual {v11}, Landroid/app/Dialog;->show()V

    .line 382
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->requestFocus()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    goto :goto_7

    .line 383
    :catchall_0
    move-exception v0

    .line 384
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 386
    :goto_7
    return-void

    .line 241
    :cond_9
    :goto_8
    return-void
.end method

.method private static showGentlePrompt(Landroid/app/Activity;Landroid/content/SharedPreferences;)V
    .locals 16

    .line 99
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/SupportEditorDialog;->isEnglish(Landroid/content/Context;)Z

    move-result v2

    .line 100
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v3

    .line 101
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/SupportEditorDialog;->getDensity(Landroid/content/Context;)F

    move-result v4

    .line 103
    new-instance v5, Landroid/app/Dialog;

    invoke-direct {v5, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 104
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 105
    invoke-virtual {v5, v6}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 106
    invoke-virtual {v5, v6}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 108
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 111
    const/high16 v8, 0x41900000    # 18.0f

    invoke-static {v4, v8}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v8

    .line 112
    invoke-virtual {v7, v8, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 113
    iget v8, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgMid:I

    const v9, 0xffffff

    and-int/2addr v8, v9

    const/high16 v9, -0x9000000

    or-int/2addr v8, v9

    .line 115
    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v4, v9}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v10

    const/high16 v11, 0x3fc00000    # 1.5f

    invoke-static {v4, v11}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v11

    iget v12, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 113
    invoke-static {v8, v10, v11, v12}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 118
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 119
    const-string v10, "\u2764"

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    const/4 v10, -0x1

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    const/high16 v11, 0x41b00000    # 22.0f

    const/4 v12, 0x2

    invoke-virtual {v8, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 122
    const/16 v11, 0x11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 123
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42480000    # 50.0f

    invoke-static {v4, v14}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v15

    invoke-static {v4, v14}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 124
    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v4, v14}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v15

    iput v15, v13, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 125
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    iget v13, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    const/high16 v15, 0x41c80000    # 25.0f

    invoke-static {v4, v15}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v15

    const/4 v14, 0x0

    invoke-static {v13, v15, v14, v14}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 127
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    if-eqz v2, :cond_0

    const-string v13, "Enjoying IBO Player Pro?"

    goto :goto_0

    :cond_0
    const-string v13, "Est\u00e1 curtindo o IBO Player Pro?"

    :goto_0
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v13, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 133
    invoke-virtual {v8, v12, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 134
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 135
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 138
    if-eqz v2, :cond_1

    .line 139
    const-string v9, "IBO Player Pro Local is free and ad-free. If it earned a spot on your device, a small support helps keep updates coming."

    goto :goto_1

    .line 140
    :cond_1
    const-string v9, "O IBO Player Pro Local \u00e9 gratuito e sem an\u00fancios. Se ele conquistou um lugar no seu aparelho, um pequeno apoio ajuda a manter as atualiza\u00e7\u00f5es."

    .line 138
    :goto_1
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    const v9, -0x342a1f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v8, v12, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 143
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 144
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v9, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 146
    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v4, v15}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 147
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 151
    const-string v9, "USDT (ERC-20) \u00b7 Bitcoin (BTC)"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    iget v9, v3, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 153
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 154
    const/high16 v9, 0x41300000    # 11.0f

    invoke-virtual {v8, v12, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 155
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 156
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 158
    invoke-static {v4, v15}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 159
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    new-instance v8, Landroid/widget/CheckBox;

    invoke-direct {v8, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 163
    if-eqz v2, :cond_2

    const-string v9, "Don\'t show again"

    goto :goto_2

    :cond_2
    const-string v9, "N\u00e3o mostrar novamente"

    :goto_2
    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 164
    const v9, -0x6b5c48

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 165
    const/high16 v9, 0x41380000    # 11.5f

    invoke-virtual {v8, v12, v9}, Landroid/widget/CheckBox;->setTextSize(IF)V

    .line 166
    invoke-virtual {v8, v6}, Landroid/widget/CheckBox;->setFocusable(Z)V

    .line 167
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 169
    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v4, v10}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v10

    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 170
    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 174
    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 175
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 176
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 178
    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v4, v11}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v11

    iput v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 179
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    if-eqz v2, :cond_3

    const-string v10, "Maybe later"

    goto :goto_3

    :cond_3
    const-string v10, "Talvez mais tarde"

    :goto_3
    invoke-static {v0, v10, v14, v3, v4}, Lcom/iboupdate/SupportEditorDialog;->makeDialogBtn(Landroid/app/Activity;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/TextView;

    move-result-object v10

    .line 182
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v14, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 183
    invoke-static {v4, v15}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v15

    iput v15, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 184
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    new-instance v11, Lcom/iboupdate/SupportEditorDialog$2;

    invoke-direct {v11, v1, v8, v5}, Lcom/iboupdate/SupportEditorDialog$2;-><init>(Landroid/content/SharedPreferences;Landroid/widget/CheckBox;Landroid/app/Dialog;)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    if-eqz v2, :cond_4

    const-string v2, "Support Editor"

    goto :goto_4

    :cond_4
    const-string v2, "Apoiar o Editor"

    :goto_4
    invoke-static {v0, v2, v6, v3, v4}, Lcom/iboupdate/SupportEditorDialog;->makeDialogBtn(Landroid/app/Activity;Ljava/lang/String;ZLcom/iboupdate/GlobalThemeManager$ThemeSpec;F)Landroid/widget/TextView;

    move-result-object v2

    .line 195
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    new-instance v3, Lcom/iboupdate/SupportEditorDialog$3;

    invoke-direct {v3, v1, v8, v5, v0}, Lcom/iboupdate/SupportEditorDialog$3;-><init>(Landroid/content/SharedPreferences;Landroid/widget/CheckBox;Landroid/app/Dialog;Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 204
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    invoke-virtual {v5, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 208
    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 209
    if-eqz v1, :cond_6

    .line 210
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 211
    if-eqz v0, :cond_5

    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v3, :cond_5

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_5

    :cond_5
    const/high16 v0, 0x440c0000    # 560.0f

    invoke-static {v4, v0}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v0

    .line 212
    :goto_5
    const/high16 v3, 0x43dc0000    # 440.0f

    invoke-static {v4, v3}, Lcom/iboupdate/SupportEditorDialog;->dp(FF)I

    move-result v3

    int-to-float v0, v0

    const v4, 0x3f666666    # 0.9f

    mul-float v0, v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 213
    invoke-virtual {v1, v0, v13}, Landroid/view/Window;->setLayout(II)V

    .line 214
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 215
    const v0, 0x3f428f5c    # 0.76f

    invoke-virtual {v1, v0}, Landroid/view/Window;->setDimAmount(F)V

    .line 217
    :cond_6
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    .line 218
    invoke-virtual {v2}, Landroid/widget/TextView;->requestFocus()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    goto :goto_6

    .line 219
    :catchall_0
    move-exception v0

    .line 221
    :goto_6
    return-void
.end method
