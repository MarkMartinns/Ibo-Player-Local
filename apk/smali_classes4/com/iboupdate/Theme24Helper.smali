.class public Lcom/iboupdate/Theme24Helper;
.super Ljava/lang/Object;
.source "Theme24Helper.java"


# static fields
.field private static final ID_LY_ACCOUNT:I = 0x7f0b022f

.field private static final ID_LY_CHANGE:I = 0x7f0b0239

.field private static final ID_LY_EXIT:I = 0x7f0b0240

.field private static final ID_LY_LIVE:I = 0x7f0b0245

.field private static final ID_LY_MOVIE:I = 0x7f0b0249

.field private static final ID_LY_RELOAD:I = 0x7f0b024c

.field private static final ID_LY_SEARCH:I = 0x7f0b024e

.field private static final ID_LY_SERIES:I = 0x7f0b0250

.field private static final ID_LY_SETTING:I = 0x7f0b0251

.field private static final ID_TXT_ACCOUNT:I = 0x7f0b03b6

.field private static final MONTHS_EN:[Ljava/lang/String;

.field private static final MONTHS_PT:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 29
    const/16 v0, 0xc

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "JAN"

    aput-object v3, v1, v2

    const-string v4, "FEV"

    const/4 v5, 0x1

    aput-object v4, v1, v5

    const/4 v4, 0x2

    const-string v6, "MAR"

    aput-object v6, v1, v4

    const-string v7, "ABR"

    const/4 v8, 0x3

    aput-object v7, v1, v8

    const-string v7, "MAI"

    const/4 v9, 0x4

    aput-object v7, v1, v9

    const/4 v7, 0x5

    const-string v10, "JUN"

    aput-object v10, v1, v7

    const/4 v11, 0x6

    const-string v12, "JUL"

    aput-object v12, v1, v11

    const-string v13, "AGO"

    const/4 v14, 0x7

    aput-object v13, v1, v14

    const-string v13, "SET"

    const/16 v15, 0x8

    aput-object v13, v1, v15

    const-string v13, "OUT"

    const/16 v16, 0x9

    aput-object v13, v1, v16

    const/16 v13, 0xa

    const-string v17, "NOV"

    aput-object v17, v1, v13

    const-string v18, "DEZ"

    const/16 v19, 0xb

    aput-object v18, v1, v19

    sput-object v1, Lcom/iboupdate/Theme24Helper;->MONTHS_PT:[Ljava/lang/String;

    .line 33
    new-array v0, v0, [Ljava/lang/String;

    aput-object v3, v0, v2

    const-string v1, "FEB"

    aput-object v1, v0, v5

    aput-object v6, v0, v4

    const-string v1, "APR"

    aput-object v1, v0, v8

    const-string v1, "MAY"

    aput-object v1, v0, v9

    aput-object v10, v0, v7

    aput-object v12, v0, v11

    const-string v1, "AUG"

    aput-object v1, v0, v14

    const-string v1, "SEP"

    aput-object v1, v0, v15

    const-string v1, "OCT"

    aput-object v1, v0, v16

    aput-object v17, v0, v13

    const-string v1, "DEC"

    aput-object v1, v0, v19

    sput-object v0, Lcom/iboupdate/Theme24Helper;->MONTHS_EN:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    .line 16
    sget-object v0, Lcom/iboupdate/Theme24Helper;->MONTHS_EN:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()[Ljava/lang/String;
    .locals 1

    .line 16
    sget-object v0, Lcom/iboupdate/Theme24Helper;->MONTHS_PT:[Ljava/lang/String;

    return-object v0
.end method

.method private static attachFocusZoom(Landroid/view/View;FFF)V
    .locals 3

    .line 146
    if-nez p0, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    .line 148
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    move v2, p1

    goto :goto_0

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 149
    if-eqz v0, :cond_2

    move v1, p1

    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 150
    nop

    .line 151
    if-eqz v0, :cond_3

    move v0, p2

    goto :goto_1

    :cond_3
    move v0, p3

    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    .line 153
    new-instance v0, Lcom/iboupdate/Theme24Helper$3;

    invoke-direct {v0, p1, p2, p3}, Lcom/iboupdate/Theme24Helper$3;-><init>(FFF)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 166
    return-void
.end method

.method public static setupIfTheme24(Landroid/app/Activity;)Z
    .locals 11

    .line 39
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 40
    return v0

    .line 43
    :cond_0
    const v1, 0x1020002

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 44
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_c

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_6

    .line 47
    :cond_1
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 48
    if-eqz v1, :cond_b

    const-string v2, "t24_root"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v2, :cond_2

    goto/16 :goto_5

    .line 52
    :cond_2
    nop

    .line 54
    const/high16 v2, 0x40000000    # 2.0f

    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 55
    if-eqz v3, :cond_3

    iget v4, v3, Landroid/util/DisplayMetrics;->density:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_3

    .line 56
    iget v2, v3, Landroid/util/DisplayMetrics;->density:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    :cond_3
    goto :goto_0

    .line 58
    :catchall_0
    move-exception v3

    .line 62
    :goto_0
    :try_start_2
    const-string v3, ""
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 64
    :try_start_3
    new-instance v4, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v4, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 66
    goto :goto_1

    .line 65
    :catchall_1
    move-exception v4

    .line 67
    :goto_1
    :try_start_4
    const-string v4, "en"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    .line 69
    const v3, 0x7f0b03b6

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 70
    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_5

    .line 71
    check-cast v3, Landroid/widget/TextView;

    if-eqz v7, :cond_4

    const-string v4, "Themes"

    goto :goto_2

    :cond_4
    const-string v4, "Temas"

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    :cond_5
    const v3, 0x7f0b024e

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 76
    if-nez v4, :cond_6

    .line 77
    const-string v4, "t24_btn_search"

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    .line 79
    :cond_6
    if-eqz v4, :cond_7

    .line 80
    new-instance v5, Lcom/iboupdate/Theme24Helper$1;

    invoke-direct {v5, p0}, Lcom/iboupdate/Theme24Helper$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    :cond_7
    const v4, 0x7f0b022f

    const v5, 0x7f0b0245

    const v6, 0x7f0b0249

    const v8, 0x7f0b0250

    filled-new-array {v5, v6, v8, v4}, [I

    move-result-object v4

    .line 96
    const/4 v5, 0x0

    :goto_3
    const/4 v6, 0x4

    if-ge v5, v6, :cond_8

    .line 97
    aget v6, v4, v5

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 98
    const/high16 v8, 0x41600000    # 14.0f

    mul-float v8, v8, v2

    const/high16 v9, 0x40400000    # 3.0f

    mul-float v9, v9, v2

    const v10, 0x3f870a3d    # 1.055f

    invoke-static {v6, v10, v8, v9}, Lcom/iboupdate/Theme24Helper;->attachFocusZoom(Landroid/view/View;FFF)V

    .line 96
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 101
    :cond_8
    const v4, 0x7f0b0251

    const v5, 0x7f0b024c

    const v6, 0x7f0b0240

    const v8, 0x7f0b0239

    filled-new-array {v5, v6, v3, v8, v4}, [I

    move-result-object v3

    .line 102
    const/4 v4, 0x0

    :goto_4
    const/4 v5, 0x5

    if-ge v4, v5, :cond_9

    .line 103
    aget v5, v3, v4

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 104
    const/high16 v6, 0x41000000    # 8.0f

    mul-float v6, v6, v2

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v8, v8, v2

    const v9, 0x3f87ae14    # 1.06f

    invoke-static {v5, v9, v6, v8}, Lcom/iboupdate/Theme24Helper;->attachFocusZoom(Landroid/view/View;FFF)V

    .line 102
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 108
    :cond_9
    const-string v2, "t24_date"

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 109
    const-string v3, "t24_clock"

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 110
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_a

    instance-of v3, v1, Landroid/widget/TextView;

    if-eqz v3, :cond_a

    .line 111
    move-object v8, v2

    check-cast v8, Landroid/widget/TextView;

    .line 112
    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    .line 113
    new-instance v10, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v10, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 114
    new-instance v1, Lcom/iboupdate/Theme24Helper$2;

    move-object v5, v1

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/iboupdate/Theme24Helper$2;-><init>(Landroid/app/Activity;ZLandroid/widget/TextView;Landroid/widget/TextView;Landroid/os/Handler;)V

    .line 136
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 139
    :cond_a
    const/4 p0, 0x1

    return p0

    .line 49
    :cond_b
    :goto_5
    return v0

    .line 45
    :cond_c
    :goto_6
    return v0

    .line 140
    :catchall_2
    move-exception p0

    .line 141
    return v0
.end method
