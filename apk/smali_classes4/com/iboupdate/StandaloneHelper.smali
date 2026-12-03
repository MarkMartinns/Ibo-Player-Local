.class public Lcom/iboupdate/StandaloneHelper;
.super Ljava/lang/Object;
.source "StandaloneHelper.java"


# static fields
.field private static final ID_LY_ACCOUNT:I = 0x7f0b022f

.field private static final ID_LY_CHANGE:I = 0x7f0b0239

.field private static final ID_LY_EXIT:I = 0x7f0b0240

.field private static final ID_LY_HOME:I = 0x7f0b0243

.field private static final ID_LY_LIVE:I = 0x7f0b0245

.field private static final ID_LY_MOVIE:I = 0x7f0b0249

.field private static final ID_LY_RELOAD:I = 0x7f0b024c

.field private static final ID_LY_SERIES:I = 0x7f0b0250

.field private static final ID_LY_SETTING:I = 0x7f0b0251

.field private static final ID_MENU:I = 0x7f0b0439

.field private static sCachedLanguages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/flextv/livestore/models/LanguageModel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const/4 v0, 0x0

    sput-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/view/ViewGroup;I)V
    .locals 0

    .line 36
    invoke-static {p0, p1, p2}, Lcom/iboupdate/StandaloneHelper;->applyHomeMobileScale(Landroid/app/Activity;Landroid/view/ViewGroup;I)V

    return-void
.end method

.method private static applyHomeMobileScale(Landroid/app/Activity;Landroid/view/ViewGroup;I)V
    .locals 17

    .line 156
    move-object/from16 v0, p1

    move/from16 v1, p2

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_24

    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_c

    .line 159
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 160
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_1

    .line 161
    return-void

    .line 163
    :cond_1
    check-cast v3, Landroid/view/ViewGroup;

    .line 164
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v4

    .line 165
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    .line 166
    if-lez v4, :cond_22

    if-gtz v5, :cond_2

    goto/16 :goto_b

    .line 178
    :cond_2
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 179
    if-eqz v0, :cond_3

    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v6, 0x0

    cmpl-float v1, v1, v6

    if-lez v1, :cond_3

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_3
    const/high16 v0, 0x40000000    # 2.0f

    .line 180
    :goto_0
    const/high16 v1, 0x42500000    # 52.0f

    mul-float v1, v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 181
    nop

    .line 184
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    const v9, 0x3f866666    # 1.05f

    const v10, 0x7f0b0243

    const v13, 0x3f59999a    # 0.85f

    const/4 v14, 0x1

    if-ge v6, v8, :cond_b

    .line 185
    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 186
    if-eqz v8, :cond_a

    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v15

    if-eqz v15, :cond_4

    .line 187
    goto/16 :goto_2

    .line 189
    :cond_4
    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v15

    .line 190
    if-ne v15, v10, :cond_5

    .line 191
    goto/16 :goto_2

    .line 193
    :cond_5
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v10

    .line 194
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 196
    int-to-float v12, v10

    int-to-float v11, v4

    mul-float v11, v11, v13

    cmpl-float v11, v12, v11

    if-ltz v11, :cond_6

    int-to-float v11, v2

    int-to-float v12, v5

    mul-float v12, v12, v13

    cmpl-float v11, v11, v12

    if-ltz v11, :cond_6

    .line 197
    goto/16 :goto_2

    .line 200
    :cond_6
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    .line 201
    const-string v12, "mATVView"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    const v12, 0x3eb33333    # 0.35f

    if-eqz v11, :cond_8

    if-lez v10, :cond_8

    if-lez v2, :cond_8

    int-to-float v11, v2

    int-to-float v13, v5

    const v16, 0x3e75c28f    # 0.24f

    mul-float v16, v16, v13

    cmpg-float v16, v11, v16

    if-gez v16, :cond_8

    .line 202
    const v2, 0x3e6147ae    # 0.22f

    mul-float v2, v2, v13

    div-float/2addr v2, v11

    const v10, 0x3fa8f5c3    # 1.32f

    invoke-static {v10, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 203
    cmpl-float v9, v2, v9

    if-lez v9, :cond_7

    .line 204
    invoke-static {v8, v2, v2}, Lcom/iboupdate/StandaloneHelper;->scaleSingleViewBounds(Landroid/view/View;FF)V

    .line 205
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v9

    mul-float v11, v11, v2

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v9, v2

    .line 206
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    mul-float v13, v13, v12

    cmpg-float v2, v2, v13

    if-gez v2, :cond_7

    if-le v9, v7, :cond_7

    .line 207
    move v7, v9

    .line 210
    :cond_7
    goto :goto_2

    :cond_8
    invoke-static {v15}, Lcom/iboupdate/StandaloneHelper;->isUtilityOrCardButton(I)Z

    move-result v9

    if-eqz v9, :cond_7

    if-lez v10, :cond_7

    if-lez v2, :cond_7

    if-gt v10, v1, :cond_7

    if-gt v2, v1, :cond_7

    .line 212
    nop

    .line 213
    const v9, 0x3fb9999a    # 1.45f

    invoke-static {v8, v9, v9, v14}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 214
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 215
    instance-of v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v10, :cond_9

    .line 216
    check-cast v9, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 217
    const/high16 v10, 0x41000000    # 8.0f

    mul-float v11, v0, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 218
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v11

    if-ge v11, v10, :cond_9

    iget v11, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ge v11, v10, :cond_9

    .line 219
    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 220
    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    :cond_9
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    mul-float v10, v10, v0

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-float v2, v2

    const v10, 0x3fb9999a    # 1.45f

    mul-float v2, v2, v10

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v9, v2

    .line 224
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    int-to-float v8, v5

    mul-float v8, v8, v12

    cmpg-float v2, v2, v8

    if-gez v2, :cond_a

    if-le v9, v7, :cond_a

    .line 225
    move v7, v9

    .line 184
    :cond_a
    :goto_2
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x0

    goto/16 :goto_1

    .line 230
    :cond_b
    int-to-float v2, v5

    const v6, 0x3e851eb8    # 0.26f

    mul-float v2, v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    if-le v7, v6, :cond_c

    .line 231
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 235
    :cond_c
    invoke-virtual {v3, v10}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 236
    instance-of v6, v2, Landroid/view/ViewGroup;

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v6, :cond_19

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_19

    .line 237
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_19

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v6

    if-lez v6, :cond_19

    .line 238
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 239
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 240
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    .line 241
    if-eqz v10, :cond_d

    iget v11, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v12, -0x1

    if-eq v11, v12, :cond_e

    :cond_d
    int-to-float v11, v1

    int-to-float v12, v4

    mul-float v12, v12, v13

    cmpl-float v11, v11, v12

    if-ltz v11, :cond_f

    :cond_e
    goto :goto_3

    :cond_f
    const/4 v14, 0x0

    .line 244
    :goto_3
    if-lez v7, :cond_10

    const/high16 v11, 0x41000000    # 8.0f

    mul-float v12, v0, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v11

    add-int/2addr v7, v11

    goto :goto_4

    :cond_10
    const/high16 v7, 0x41600000    # 14.0f

    mul-float v7, v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 245
    :goto_4
    const/high16 v11, 0x41400000    # 12.0f

    mul-float v0, v0, v11

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 246
    int-to-float v4, v4

    const v12, 0x3f6e147b    # 0.93f

    mul-float v4, v4, v12

    .line 247
    sub-int/2addr v5, v7

    sub-int/2addr v5, v11

    int-to-float v5, v5

    const v7, 0x3f733333    # 0.95f

    mul-float v5, v5, v7

    .line 249
    if-nez v14, :cond_16

    .line 250
    int-to-float v1, v1

    div-float/2addr v4, v1

    .line 251
    int-to-float v1, v6

    div-float/2addr v5, v1

    .line 252
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 253
    const/high16 v4, 0x3fe00000    # 1.75f

    cmpl-float v5, v1, v4

    if-lez v5, :cond_11

    const/high16 v1, 0x3fe00000    # 1.75f

    .line 255
    :cond_11
    cmpl-float v4, v1, v9

    if-lez v4, :cond_15

    .line 256
    instance-of v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_14

    .line 257
    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 258
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 259
    iget v5, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-le v5, v4, :cond_12

    .line 260
    iput v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 262
    :cond_12
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 263
    iget v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-le v4, v0, :cond_13

    .line 264
    iput v0, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 266
    :cond_13
    invoke-virtual {v2, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    :cond_14
    const/4 v0, 0x0

    invoke-static {v2, v1, v1, v0}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 270
    :cond_15
    goto :goto_6

    .line 271
    :cond_16
    int-to-float v0, v6

    div-float/2addr v5, v0

    .line 272
    const v0, 0x3fb9999a    # 1.45f

    cmpl-float v1, v5, v0

    if-lez v1, :cond_17

    const v11, 0x3fb9999a    # 1.45f

    goto :goto_5

    :cond_17
    move v11, v5

    .line 273
    :goto_5
    const v0, 0x3f87ae14    # 1.06f

    cmpl-float v0, v11, v0

    if-lez v0, :cond_18

    .line 274
    const/4 v0, 0x0

    invoke-static {v2, v8, v11, v0}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 277
    :cond_18
    :goto_6
    goto :goto_a

    .line 279
    :cond_19
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_21

    .line 280
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 281
    if-eqz v2, :cond_1f

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_1a

    const/4 v5, 0x0

    goto :goto_9

    .line 282
    :cond_1a
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v4

    .line 283
    const v5, 0x7f0b0245

    if-eq v4, v5, :cond_1d

    const v5, 0x7f0b0249

    if-eq v4, v5, :cond_1d

    const v5, 0x7f0b0250

    if-eq v4, v5, :cond_1d

    const v5, 0x7f0b022f

    if-eq v4, v5, :cond_1d

    const v5, 0x7f0b0239

    if-eq v4, v5, :cond_1d

    const v5, 0x7f0b0240

    if-ne v4, v5, :cond_1b

    const/4 v5, 0x0

    goto :goto_8

    .line 288
    :cond_1b
    const v5, 0x7f0b0439

    if-ne v4, v5, :cond_1c

    .line 289
    const/high16 v4, 0x3fa00000    # 1.25f

    const/4 v5, 0x0

    invoke-static {v2, v8, v4, v5}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    goto :goto_9

    .line 288
    :cond_1c
    const/4 v5, 0x0

    goto :goto_9

    .line 283
    :cond_1d
    const/4 v5, 0x0

    .line 285
    :goto_8
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    if-gt v4, v1, :cond_1e

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v4

    if-le v4, v1, :cond_20

    .line 286
    :cond_1e
    const v4, 0x3faccccd    # 1.35f

    invoke-static {v2, v4, v4, v14}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    goto :goto_9

    .line 281
    :cond_1f
    const/4 v5, 0x0

    .line 279
    :cond_20
    :goto_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 294
    :cond_21
    :goto_a
    invoke-virtual {v3}, Landroid/view/ViewGroup;->requestLayout()V

    .line 296
    goto :goto_d

    .line 167
    :cond_22
    :goto_b
    const/4 v2, 0x4

    if-ge v1, v2, :cond_23

    .line 168
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/iboupdate/StandaloneHelper$2;

    move-object/from16 v4, p0

    invoke-direct {v3, v4, v0, v1}, Lcom/iboupdate/StandaloneHelper$2;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;I)V

    const-wide/16 v0, 0x32

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    :cond_23
    return-void

    .line 157
    :cond_24
    :goto_c
    return-void

    .line 295
    :catch_0
    move-exception v0

    .line 297
    :goto_d
    return-void
.end method

.method public static enhanceHomeForMobile(Landroid/app/Activity;)V
    .locals 2

    .line 125
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 130
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/HomeCatalogBannerHelper;->attachOrRefresh(Landroid/app/Activity;)V

    .line 132
    invoke-static {p0}, Lcom/iboupdate/SupportEditorDialog;->maybeShowPeriodicPrompt(Landroid/app/Activity;)V

    .line 134
    invoke-static {p0}, Lcom/iboupdate/Theme24Helper;->setupIfTheme24(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 135
    return-void

    .line 137
    :cond_1
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->isTVDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 138
    return-void

    .line 140
    :cond_2
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 141
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_3

    .line 142
    return-void

    .line 144
    :cond_3
    new-instance v1, Lcom/iboupdate/StandaloneHelper$1;

    invoke-direct {v1, p0, v0}, Lcom/iboupdate/StandaloneHelper$1;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 151
    goto :goto_0

    .line 150
    :catch_0
    move-exception p0

    .line 152
    :goto_0
    return-void

    .line 126
    :cond_4
    :goto_1
    return-void
.end method

.method public static ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;
    .locals 7

    .line 52
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 53
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceAppInfo()Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v1

    .line 54
    nop

    .line 56
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 57
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 58
    nop

    .line 76
    const-class v4, Lcom/flextv/livestore/models/AppInfoModel;

    const-string v5, "{\"mac_registered\":true,\"is_google_pay\":true,\"is_trial\":0,\"expire_date\":\"2099-12-31\",\"mac_address\":\"\",\"device_key\":\"\",\"pin\":\"0000\",\"parent_control\":\"0000\",\"parent_synced\":1,\"price\":\"0\",\"app_version\":\"5.2\",\"apk_link\":\"\",\"home_url1\":\"\",\"home_url2\":\"\",\"theme\":\"1\",\"urls\":[]}"

    invoke-virtual {v1, v5, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flextv/livestore/models/AppInfoModel;

    .line 77
    const/4 v4, 0x1

    goto :goto_0

    .line 56
    :cond_0
    const/4 v4, 0x0

    .line 80
    :goto_0
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    .line 81
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    const-string v6, "2034-03-26"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 82
    :cond_1
    const-string v4, "2099-12-31"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setExpiredDate(Ljava/lang/String;)V

    .line 83
    const/4 v4, 0x1

    .line 85
    :cond_2
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->isIs_google_pay()Z

    move-result v5

    if-nez v5, :cond_3

    .line 86
    invoke-virtual {v1, v2}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_google_pay(Z)V

    .line 87
    const/4 v4, 0x1

    .line 89
    :cond_3
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getIs_trial()I

    move-result v5

    if-eqz v5, :cond_4

    .line 90
    invoke-virtual {v1, v3}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_trial(I)V

    .line 91
    const/4 v4, 0x1

    .line 93
    :cond_4
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6

    .line 94
    :cond_5
    const-string v4, "1"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setTheme(Ljava/lang/String;)V

    .line 95
    const/4 v4, 0x1

    .line 98
    :cond_6
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getLanguageModels()Ljava/util/List;

    move-result-object v5

    .line 99
    sget-object v6, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    if-eqz v6, :cond_8

    if-eqz v5, :cond_8

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_7

    goto :goto_1

    :cond_7
    const/4 v5, 0x0

    goto :goto_2

    :cond_8
    :goto_1
    const/4 v5, 0x1

    .line 100
    :goto_2
    if-eqz v5, :cond_9

    .line 101
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->loadBundledLanguages(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 102
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_9

    .line 103
    invoke-virtual {v1, p0}, Lcom/flextv/livestore/models/AppInfoModel;->setLanguageModels(Ljava/util/List;)V

    .line 104
    goto :goto_3

    .line 108
    :cond_9
    move v2, v4

    :goto_3
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 109
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_b

    .line 110
    :cond_a
    const-string p0, "pt"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceLanguageCode(Ljava/lang/String;)V

    .line 113
    :cond_b
    if-eqz v2, :cond_c

    .line 114
    invoke-virtual {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V

    .line 115
    invoke-virtual {v0, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceFirstLunch(Z)V

    .line 117
    :try_start_0
    invoke-static {v1}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    goto :goto_4

    .line 118
    :catch_0
    move-exception p0

    .line 121
    :cond_c
    :goto_4
    return-object v1
.end method

.method private static isUtilityOrCardButton(I)Z
    .locals 1

    .line 300
    const v0, 0x7f0b022f

    if-eq p0, v0, :cond_1

    const v0, 0x7f0b0239

    if-eq p0, v0, :cond_1

    const v0, 0x7f0b0251

    if-eq p0, v0, :cond_1

    const v0, 0x7f0b024c

    if-eq p0, v0, :cond_1

    const v0, 0x7f0b0240

    if-eq p0, v0, :cond_1

    const v0, 0x7f0b0245

    if-eq p0, v0, :cond_1

    const v0, 0x7f0b0249

    if-eq p0, v0, :cond_1

    const v0, 0x7f0b0250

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

.method public static loadBundledLanguages(Landroid/content/Context;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/flextv/livestore/models/LanguageModel;",
            ">;"
        }
    .end annotation

    .line 368
    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 369
    sget-object p0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-object p0

    .line 371
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 372
    nop

    .line 373
    nop

    .line 375
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "language.json"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 376
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 377
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 379
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 380
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 382
    :cond_1
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 383
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v4, [Lcom/flextv/livestore/models/LanguageModel;

    invoke-virtual {v3, v1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/flextv/livestore/models/LanguageModel;

    .line 384
    if-eqz v1, :cond_2

    array-length v3, v1

    if-lez v3, :cond_2

    .line 385
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 386
    :try_start_3
    sput-object v3, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v0, v3

    goto :goto_1

    .line 388
    :catch_0
    move-exception v1

    move-object v0, v3

    goto :goto_4

    .line 392
    :cond_2
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 394
    goto :goto_2

    .line 393
    :catch_1
    move-exception v1

    .line 396
    :goto_2
    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    .line 397
    :catch_2
    move-exception p0

    .line 399
    goto :goto_7

    .line 398
    :cond_3
    :goto_3
    goto :goto_7

    .line 388
    :catch_3
    move-exception v1

    goto :goto_4

    .line 391
    :catchall_0
    move-exception v0

    goto :goto_8

    .line 388
    :catch_4
    move-exception v2

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_4

    .line 391
    :catchall_1
    move-exception v0

    move-object p0, v1

    goto :goto_8

    .line 388
    :catch_5
    move-exception p0

    move-object v2, v1

    move-object v1, p0

    move-object p0, v2

    .line 389
    :goto_4
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 392
    if-eqz v2, :cond_4

    :try_start_7
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_5

    .line 393
    :catch_6
    move-exception v1

    goto :goto_6

    .line 394
    :cond_4
    :goto_5
    nop

    .line 396
    :goto_6
    if-eqz p0, :cond_3

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_3

    .line 400
    :goto_7
    return-object v0

    .line 391
    :catchall_2
    move-exception v0

    move-object v1, v2

    .line 392
    :goto_8
    if-eqz v1, :cond_5

    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_9

    .line 393
    :catch_7
    move-exception v1

    goto :goto_a

    .line 394
    :cond_5
    :goto_9
    nop

    .line 396
    :goto_a
    if-eqz p0, :cond_6

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_b

    .line 397
    :catch_8
    move-exception p0

    goto :goto_c

    .line 398
    :cond_6
    :goto_b
    nop

    .line 399
    :goto_c
    throw v0
.end method

.method public static normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 404
    const-string v0, ""

    if-nez p0, :cond_0

    .line 405
    return-object v0

    .line 407
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 408
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 409
    return-object v0

    .line 411
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 412
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 415
    :cond_2
    :goto_0
    const-string v0, "//get.php?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 416
    const-string v1, "/get.php?"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 418
    :cond_3
    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 419
    if-lez v1, :cond_a

    const-string v2, "username="

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    const-string v3, "password="

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 420
    const/4 v4, 0x0

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 421
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 422
    const-string v6, "&"

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 423
    nop

    .line 424
    nop

    .line 425
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 426
    const/4 v7, 0x0

    move-object v8, v7

    const/4 v9, 0x0

    :goto_1
    array-length v10, v1

    if-ge v9, v10, :cond_8

    .line 427
    aget-object v10, v1, v9

    .line 428
    if-eqz v10, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_4

    goto :goto_2

    .line 429
    :cond_4
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .line 430
    if-nez v7, :cond_5

    invoke-virtual {v11, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 431
    move-object v7, v10

    goto :goto_2

    .line 432
    :cond_5
    if-nez v8, :cond_6

    invoke-virtual {v11, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 433
    move-object v8, v10

    goto :goto_2

    .line 435
    :cond_6
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 426
    :cond_7
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 438
    :cond_8
    if-eqz v7, :cond_a

    if-eqz v8, :cond_a

    .line 439
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 440
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    nop

    :goto_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_9

    .line 442
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 444
    :cond_9
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 447
    :cond_a
    return-object p0
.end method

.method public static saveLocalParentPin(Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;Ljava/lang/String;)V
    .locals 2

    .line 549
    if-nez p0, :cond_0

    .line 550
    return-void

    .line 553
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 554
    const-string v0, "status"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 555
    const/16 v0, 0xbb8

    invoke-virtual {p0, p1, v0}, Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 558
    goto :goto_0

    .line 556
    :catch_0
    move-exception p0

    .line 557
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 559
    :goto_0
    return-void
.end method

.method public static saveLocalPlaylist(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 515
    if-nez p0, :cond_0

    .line 516
    return-void

    .line 519
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    .line 520
    if-eqz v0, :cond_2

    .line 521
    iget-object v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    if-nez v1, :cond_1

    .line 522
    invoke-static {v0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    .line 524
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    if-nez v0, :cond_2

    .line 525
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0}, Lcom/flextv/livestore/models/AppInfoModel;->getResult()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    .line 528
    :cond_2
    nop

    .line 529
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "0"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 530
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "local_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 532
    :cond_4
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_5
    const-string p2, "Minha Lista"

    .line 533
    :goto_0
    invoke-static {p3}, Lcom/iboupdate/StandaloneHelper;->normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 535
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 536
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 537
    const-string p1, "name"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 538
    const-string p1, "url"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 539
    const/16 p1, 0x3e8

    invoke-virtual {p0, v0, p1}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 545
    goto :goto_1

    .line 540
    :catch_0
    move-exception p1

    .line 541
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 542
    iget-object p2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    if-eqz p2, :cond_6

    .line 543
    iget-object p0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Erro ao salvar lista: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 546
    :cond_6
    :goto_1
    return-void
.end method

.method private static scaleSingleViewBounds(Landroid/view/View;FF)V
    .locals 2

    .line 306
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 307
    if-nez v0, :cond_0

    return-void

    .line 308
    :cond_0
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v1, :cond_1

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v1, v1

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 309
    :cond_1
    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez p1, :cond_2

    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float p1, p1

    mul-float p1, p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 310
    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    return-void
.end method

.method private static scaleViewTree(Landroid/view/View;FFZ)V
    .locals 5

    .line 314
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_f

    const-string v0, "ibo_top10_hero_banner"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 317
    :cond_0
    const/4 v0, 0x0

    if-eqz p3, :cond_d

    .line 318
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 319
    if-eqz p3, :cond_a

    .line 320
    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v1, :cond_2

    .line 322
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v1

    if-nez v1, :cond_1

    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v2, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v1, v2, :cond_1

    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/16 v2, 0xdc

    if-ge v1, v2, :cond_1

    move v1, p2

    goto :goto_0

    :cond_1
    move v1, p1

    .line 323
    :goto_0
    iget v2, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v2, v2

    mul-float v2, v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 325
    :cond_2
    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v1, :cond_3

    .line 326
    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v1, v1

    mul-float v1, v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 328
    :cond_3
    instance-of v1, p3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_9

    .line 329
    move-object v1, p3

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 330
    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v2

    .line 331
    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result v3

    .line 332
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-eqz v4, :cond_4

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 333
    :cond_4
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eqz v4, :cond_5

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 334
    :cond_5
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz v4, :cond_6

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 335
    :cond_6
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v4, :cond_7

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 336
    :cond_7
    nop

    .line 337
    if-eqz v2, :cond_8

    int-to-float v2, v2

    mul-float v2, v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 338
    :cond_8
    if-eqz v3, :cond_9

    int-to-float v2, v3

    mul-float v2, v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 341
    :cond_9
    invoke-virtual {p0, p3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    .line 344
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 345
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 346
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 347
    if-nez p3, :cond_b

    if-nez v1, :cond_b

    if-nez v2, :cond_b

    if-eqz v3, :cond_c

    .line 348
    :cond_b
    int-to-float p3, p3

    mul-float p3, p3, p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    int-to-float v1, v1

    mul-float v1, v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v2, v2

    mul-float v2, v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v3, v3

    mul-float v3, v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p0, p3, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 350
    :cond_c
    instance-of p3, p0, Landroid/widget/TextView;

    if-eqz p3, :cond_d

    .line 351
    move-object p3, p0

    check-cast p3, Landroid/widget/TextView;

    .line 352
    invoke-virtual {p3}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    .line 353
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_d

    .line 354
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f970a3d    # 1.18f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 355
    mul-float v1, v1, v2

    invoke-virtual {p3, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 359
    :cond_d
    instance-of p3, p0, Landroid/view/ViewGroup;

    if-eqz p3, :cond_e

    .line 360
    check-cast p0, Landroid/view/ViewGroup;

    .line 361
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    if-ge v0, p3, :cond_e

    .line 362
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    const/4 v1, 0x1

    invoke-static {p3, p1, p2, v1}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 361
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 365
    :cond_e
    return-void

    .line 315
    :cond_f
    :goto_2
    return-void
.end method

.method public static showThemePicker(Landroidx/fragment/app/FragmentActivity;)V
    .locals 0

    .line 562
    invoke-static {p0}, Lcom/iboupdate/ThemeGalleryDialog;->show(Landroidx/fragment/app/FragmentActivity;)V

    .line 563
    return-void
.end method

.method public static syncAddPlaylistTabUi(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;)V
    .locals 4

    .line 451
    if-nez p0, :cond_0

    .line 452
    return-void

    .line 455
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_mac_address:Landroid/widget/TextView;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_mac_address:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 456
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->txt_mac_address:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->txt_mac_address:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 458
    :cond_2
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 459
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 460
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 461
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    .line 462
    :cond_3
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    const-string v2, "Xtream Codes"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 464
    :cond_4
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    iget-boolean v2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setSelected(Z)V

    .line 466
    :cond_5
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    const/4 v2, 0x1

    if-eqz v0, :cond_9

    .line 467
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 468
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 469
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 470
    :cond_6
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    const-string v3, "Link M3U"

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 472
    :cond_7
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    iget-boolean v3, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    if-nez v3, :cond_8

    const/4 v3, 0x1

    goto :goto_0

    :cond_8
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setSelected(Z)V

    .line 474
    :cond_9
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    if-eqz v0, :cond_a

    .line 475
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 476
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 477
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 478
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 479
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    const-string v3, "Minha Lista"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 481
    :cond_a
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 482
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 483
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 484
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    .line 485
    :cond_b
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    if-eqz v3, :cond_c

    const-string v3, "URL do Servidor (ex: http://host:8080)"

    goto :goto_1

    :cond_c
    const-string v3, "Link M3U completo"

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 488
    :cond_d
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    if-eqz v0, :cond_f

    .line 489
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 490
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 491
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 492
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 493
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    if-eqz v1, :cond_e

    .line 494
    const-string v1, "http://servidor:8080"

    goto :goto_2

    .line 495
    :cond_e
    const-string v1, "http://servidor:8080/get.php?username=...&password=..."

    .line 493
    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 497
    :cond_f
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_username:Landroid/widget/EditText;

    if-eqz v0, :cond_10

    .line 498
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_username:Landroid/widget/EditText;

    const-string v1, "Usu\u00e1rio"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 500
    :cond_10
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_password:Landroid/widget/EditText;

    if-eqz v0, :cond_11

    .line 501
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_password:Landroid/widget/EditText;

    const-string v1, "Senha"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 503
    :cond_11
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    if-eqz v0, :cond_13

    .line 504
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 505
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_13

    .line 506
    :cond_12
    iget-object p0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    const-string v0, "Adicionar Playlist"

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 510
    :cond_13
    goto :goto_3

    .line 509
    :catch_0
    move-exception p0

    .line 511
    :goto_3
    return-void
.end method
