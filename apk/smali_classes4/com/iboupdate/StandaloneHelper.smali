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

    .line 148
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

    .line 151
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 152
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_1

    .line 153
    return-void

    .line 155
    :cond_1
    check-cast v3, Landroid/view/ViewGroup;

    .line 156
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v4

    .line 157
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    .line 158
    if-lez v4, :cond_22

    if-gtz v5, :cond_2

    goto/16 :goto_b

    .line 170
    :cond_2
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 171
    if-eqz v0, :cond_3

    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v6, 0x0

    cmpl-float v1, v1, v6

    if-lez v1, :cond_3

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_3
    const/high16 v0, 0x40000000    # 2.0f

    .line 172
    :goto_0
    const/high16 v1, 0x42500000    # 52.0f

    mul-float v1, v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 173
    nop

    .line 176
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

    .line 177
    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 178
    if-eqz v8, :cond_a

    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v15

    if-eqz v15, :cond_4

    .line 179
    goto/16 :goto_2

    .line 181
    :cond_4
    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v15

    .line 182
    if-ne v15, v10, :cond_5

    .line 183
    goto/16 :goto_2

    .line 185
    :cond_5
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v10

    .line 186
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 188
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

    .line 189
    goto/16 :goto_2

    .line 192
    :cond_6
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    .line 193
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

    .line 194
    const v2, 0x3e6147ae    # 0.22f

    mul-float v2, v2, v13

    div-float/2addr v2, v11

    const v10, 0x3fa8f5c3    # 1.32f

    invoke-static {v10, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 195
    cmpl-float v9, v2, v9

    if-lez v9, :cond_7

    .line 196
    invoke-static {v8, v2, v2}, Lcom/iboupdate/StandaloneHelper;->scaleSingleViewBounds(Landroid/view/View;FF)V

    .line 197
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v9

    mul-float v11, v11, v2

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v9, v2

    .line 198
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    mul-float v13, v13, v12

    cmpg-float v2, v2, v13

    if-gez v2, :cond_7

    if-le v9, v7, :cond_7

    .line 199
    move v7, v9

    .line 202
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

    .line 204
    nop

    .line 205
    const v9, 0x3fb9999a    # 1.45f

    invoke-static {v8, v9, v9, v14}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 206
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 207
    instance-of v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v10, :cond_9

    .line 208
    check-cast v9, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 209
    const/high16 v10, 0x41000000    # 8.0f

    mul-float v11, v0, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 210
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v11

    if-ge v11, v10, :cond_9

    iget v11, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ge v11, v10, :cond_9

    .line 211
    iput v10, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 212
    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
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

    .line 216
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    int-to-float v8, v5

    mul-float v8, v8, v12

    cmpg-float v2, v2, v8

    if-gez v2, :cond_a

    if-le v9, v7, :cond_a

    .line 217
    move v7, v9

    .line 176
    :cond_a
    :goto_2
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x0

    goto/16 :goto_1

    .line 222
    :cond_b
    int-to-float v2, v5

    const v6, 0x3e851eb8    # 0.26f

    mul-float v2, v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    if-le v7, v6, :cond_c

    .line 223
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 227
    :cond_c
    invoke-virtual {v3, v10}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 228
    instance-of v6, v2, Landroid/view/ViewGroup;

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v6, :cond_19

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_19

    .line 229
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_19

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v6

    if-lez v6, :cond_19

    .line 230
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 231
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 232
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    .line 233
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

    .line 236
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

    .line 237
    :goto_4
    const/high16 v11, 0x41400000    # 12.0f

    mul-float v0, v0, v11

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 238
    int-to-float v4, v4

    const v12, 0x3f6e147b    # 0.93f

    mul-float v4, v4, v12

    .line 239
    sub-int/2addr v5, v7

    sub-int/2addr v5, v11

    int-to-float v5, v5

    const v7, 0x3f733333    # 0.95f

    mul-float v5, v5, v7

    .line 241
    if-nez v14, :cond_16

    .line 242
    int-to-float v1, v1

    div-float/2addr v4, v1

    .line 243
    int-to-float v1, v6

    div-float/2addr v5, v1

    .line 244
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 245
    const/high16 v4, 0x3fe00000    # 1.75f

    cmpl-float v5, v1, v4

    if-lez v5, :cond_11

    const/high16 v1, 0x3fe00000    # 1.75f

    .line 247
    :cond_11
    cmpl-float v4, v1, v9

    if-lez v4, :cond_15

    .line 248
    instance-of v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_14

    .line 249
    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 250
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 251
    iget v5, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-le v5, v4, :cond_12

    .line 252
    iput v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 254
    :cond_12
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 255
    iget v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-le v4, v0, :cond_13

    .line 256
    iput v0, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 258
    :cond_13
    invoke-virtual {v2, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    :cond_14
    const/4 v0, 0x0

    invoke-static {v2, v1, v1, v0}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 262
    :cond_15
    goto :goto_6

    .line 263
    :cond_16
    int-to-float v0, v6

    div-float/2addr v5, v0

    .line 264
    const v0, 0x3fb9999a    # 1.45f

    cmpl-float v1, v5, v0

    if-lez v1, :cond_17

    const v11, 0x3fb9999a    # 1.45f

    goto :goto_5

    :cond_17
    move v11, v5

    .line 265
    :goto_5
    const v0, 0x3f87ae14    # 1.06f

    cmpl-float v0, v11, v0

    if-lez v0, :cond_18

    .line 266
    const/4 v0, 0x0

    invoke-static {v2, v8, v11, v0}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 269
    :cond_18
    :goto_6
    goto :goto_a

    .line 271
    :cond_19
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_21

    .line 272
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 273
    if-eqz v2, :cond_1f

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_1a

    const/4 v5, 0x0

    goto :goto_9

    .line 274
    :cond_1a
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v4

    .line 275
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

    .line 280
    :cond_1b
    const v5, 0x7f0b0439

    if-ne v4, v5, :cond_1c

    .line 281
    const/high16 v4, 0x3fa00000    # 1.25f

    const/4 v5, 0x0

    invoke-static {v2, v8, v4, v5}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    goto :goto_9

    .line 280
    :cond_1c
    const/4 v5, 0x0

    goto :goto_9

    .line 275
    :cond_1d
    const/4 v5, 0x0

    .line 277
    :goto_8
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    if-gt v4, v1, :cond_1e

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v4

    if-le v4, v1, :cond_20

    .line 278
    :cond_1e
    const v4, 0x3faccccd    # 1.35f

    invoke-static {v2, v4, v4, v14}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    goto :goto_9

    .line 273
    :cond_1f
    const/4 v5, 0x0

    .line 271
    :cond_20
    :goto_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 286
    :cond_21
    :goto_a
    invoke-virtual {v3}, Landroid/view/ViewGroup;->requestLayout()V

    .line 288
    goto :goto_d

    .line 159
    :cond_22
    :goto_b
    const/4 v2, 0x4

    if-ge v1, v2, :cond_23

    .line 160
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

    .line 167
    :cond_23
    return-void

    .line 149
    :cond_24
    :goto_c
    return-void

    .line 287
    :catch_0
    move-exception v0

    .line 289
    :goto_d
    return-void
.end method

.method public static enhanceHomeForMobile(Landroid/app/Activity;)V
    .locals 2

    .line 125
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 129
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->isTVDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 130
    return-void

    .line 132
    :cond_1
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 133
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_2

    .line 134
    return-void

    .line 136
    :cond_2
    new-instance v1, Lcom/iboupdate/StandaloneHelper$1;

    invoke-direct {v1, p0, v0}, Lcom/iboupdate/StandaloneHelper$1;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    goto :goto_0

    .line 142
    :catch_0
    move-exception p0

    .line 144
    :goto_0
    return-void

    .line 126
    :cond_3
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

    const-string v5, "{\"mac_registered\":true,\"is_google_pay\":true,\"is_trial\":0,\"expire_date\":\"2099-12-31\",\"mac_address\":\"\",\"device_key\":\"\",\"pin\":\"0000\",\"parent_control\":\"0000\",\"parent_synced\":1,\"price\":\"0\",\"app_version\":\"4.7\",\"apk_link\":\"\",\"home_url1\":\"\",\"home_url2\":\"\",\"theme\":\"1\",\"urls\":[]}"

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

    .line 292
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

    .line 360
    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 361
    sget-object p0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-object p0

    .line 363
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 364
    nop

    .line 365
    nop

    .line 367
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

    .line 368
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 369
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 371
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 372
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 374
    :cond_1
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 375
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v4, [Lcom/flextv/livestore/models/LanguageModel;

    invoke-virtual {v3, v1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/flextv/livestore/models/LanguageModel;

    .line 376
    if-eqz v1, :cond_2

    array-length v3, v1

    if-lez v3, :cond_2

    .line 377
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 378
    :try_start_3
    sput-object v3, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v0, v3

    goto :goto_1

    .line 380
    :catch_0
    move-exception v1

    move-object v0, v3

    goto :goto_4

    .line 384
    :cond_2
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 386
    goto :goto_2

    .line 385
    :catch_1
    move-exception v1

    .line 388
    :goto_2
    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    .line 389
    :catch_2
    move-exception p0

    .line 391
    goto :goto_7

    .line 390
    :cond_3
    :goto_3
    goto :goto_7

    .line 380
    :catch_3
    move-exception v1

    goto :goto_4

    .line 383
    :catchall_0
    move-exception v0

    goto :goto_8

    .line 380
    :catch_4
    move-exception v2

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_4

    .line 383
    :catchall_1
    move-exception v0

    move-object p0, v1

    goto :goto_8

    .line 380
    :catch_5
    move-exception p0

    move-object v2, v1

    move-object v1, p0

    move-object p0, v2

    .line 381
    :goto_4
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 384
    if-eqz v2, :cond_4

    :try_start_7
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_5

    .line 385
    :catch_6
    move-exception v1

    goto :goto_6

    .line 386
    :cond_4
    :goto_5
    nop

    .line 388
    :goto_6
    if-eqz p0, :cond_3

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_3

    .line 392
    :goto_7
    return-object v0

    .line 383
    :catchall_2
    move-exception v0

    move-object v1, v2

    .line 384
    :goto_8
    if-eqz v1, :cond_5

    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_9

    .line 385
    :catch_7
    move-exception v1

    goto :goto_a

    .line 386
    :cond_5
    :goto_9
    nop

    .line 388
    :goto_a
    if-eqz p0, :cond_6

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_b

    .line 389
    :catch_8
    move-exception p0

    goto :goto_c

    .line 390
    :cond_6
    :goto_b
    nop

    .line 391
    :goto_c
    throw v0
.end method

.method public static normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 396
    const-string v0, ""

    if-nez p0, :cond_0

    .line 397
    return-object v0

    .line 399
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 400
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 401
    return-object v0

    .line 403
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 404
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 407
    :cond_2
    :goto_0
    const-string v0, "//get.php?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 408
    const-string v1, "/get.php?"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 410
    :cond_3
    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 411
    if-lez v1, :cond_a

    const-string v2, "username="

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    const-string v3, "password="

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 412
    const/4 v4, 0x0

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 413
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 414
    const-string v6, "&"

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 415
    nop

    .line 416
    nop

    .line 417
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 418
    const/4 v7, 0x0

    move-object v8, v7

    const/4 v9, 0x0

    :goto_1
    array-length v10, v1

    if-ge v9, v10, :cond_8

    .line 419
    aget-object v10, v1, v9

    .line 420
    if-eqz v10, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_4

    goto :goto_2

    .line 421
    :cond_4
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .line 422
    if-nez v7, :cond_5

    invoke-virtual {v11, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 423
    move-object v7, v10

    goto :goto_2

    .line 424
    :cond_5
    if-nez v8, :cond_6

    invoke-virtual {v11, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 425
    move-object v8, v10

    goto :goto_2

    .line 427
    :cond_6
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 418
    :cond_7
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 430
    :cond_8
    if-eqz v7, :cond_a

    if-eqz v8, :cond_a

    .line 431
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 432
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

    .line 433
    nop

    :goto_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_9

    .line 434
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 433
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 436
    :cond_9
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 439
    :cond_a
    return-object p0
.end method

.method public static saveLocalParentPin(Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;Ljava/lang/String;)V
    .locals 2

    .line 541
    if-nez p0, :cond_0

    .line 542
    return-void

    .line 545
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 546
    const-string v0, "status"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 547
    const/16 v0, 0xbb8

    invoke-virtual {p0, p1, v0}, Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 550
    goto :goto_0

    .line 548
    :catch_0
    move-exception p0

    .line 549
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 551
    :goto_0
    return-void
.end method

.method public static saveLocalPlaylist(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 507
    if-nez p0, :cond_0

    .line 508
    return-void

    .line 511
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    .line 512
    if-eqz v0, :cond_2

    .line 513
    iget-object v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    if-nez v1, :cond_1

    .line 514
    invoke-static {v0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    .line 516
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    if-nez v0, :cond_2

    .line 517
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0}, Lcom/flextv/livestore/models/AppInfoModel;->getResult()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    .line 520
    :cond_2
    nop

    .line 521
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

    .line 522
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

    .line 524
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

    .line 525
    :goto_0
    invoke-static {p3}, Lcom/iboupdate/StandaloneHelper;->normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 527
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 528
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 529
    const-string p1, "name"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 530
    const-string p1, "url"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 531
    const/16 p1, 0x3e8

    invoke-virtual {p0, v0, p1}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 537
    goto :goto_1

    .line 532
    :catch_0
    move-exception p1

    .line 533
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 534
    iget-object p2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    if-eqz p2, :cond_6

    .line 535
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

    .line 538
    :cond_6
    :goto_1
    return-void
.end method

.method private static scaleSingleViewBounds(Landroid/view/View;FF)V
    .locals 2

    .line 298
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 299
    if-nez v0, :cond_0

    return-void

    .line 300
    :cond_0
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v1, :cond_1

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v1, v1

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 301
    :cond_1
    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez p1, :cond_2

    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float p1, p1

    mul-float p1, p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 302
    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    return-void
.end method

.method private static scaleViewTree(Landroid/view/View;FFZ)V
    .locals 5

    .line 306
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    goto/16 :goto_2

    .line 309
    :cond_0
    const/4 v0, 0x0

    if-eqz p3, :cond_d

    .line 310
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 311
    if-eqz p3, :cond_a

    .line 312
    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v1, :cond_2

    .line 314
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

    .line 315
    :goto_0
    iget v2, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v2, v2

    mul-float v2, v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 317
    :cond_2
    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v1, :cond_3

    .line 318
    iget v1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v1, v1

    mul-float v1, v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 320
    :cond_3
    instance-of v1, p3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_9

    .line 321
    move-object v1, p3

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 322
    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v2

    .line 323
    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result v3

    .line 324
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-eqz v4, :cond_4

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 325
    :cond_4
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eqz v4, :cond_5

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 326
    :cond_5
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz v4, :cond_6

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 327
    :cond_6
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v4, :cond_7

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    int-to-float v4, v4

    mul-float v4, v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 328
    :cond_7
    nop

    .line 329
    if-eqz v2, :cond_8

    int-to-float v2, v2

    mul-float v2, v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    .line 330
    :cond_8
    if-eqz v3, :cond_9

    int-to-float v2, v3

    mul-float v2, v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 333
    :cond_9
    invoke-virtual {p0, p3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    .line 336
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 337
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 338
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 339
    if-nez p3, :cond_b

    if-nez v1, :cond_b

    if-nez v2, :cond_b

    if-eqz v3, :cond_c

    .line 340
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

    .line 342
    :cond_c
    instance-of p3, p0, Landroid/widget/TextView;

    if-eqz p3, :cond_d

    .line 343
    move-object p3, p0

    check-cast p3, Landroid/widget/TextView;

    .line 344
    invoke-virtual {p3}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    .line 345
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_d

    .line 346
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f970a3d    # 1.18f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 347
    mul-float v1, v1, v2

    invoke-virtual {p3, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 351
    :cond_d
    instance-of p3, p0, Landroid/view/ViewGroup;

    if-eqz p3, :cond_e

    .line 352
    check-cast p0, Landroid/view/ViewGroup;

    .line 353
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    if-ge v0, p3, :cond_e

    .line 354
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    const/4 v1, 0x1

    invoke-static {p3, p1, p2, v1}, Lcom/iboupdate/StandaloneHelper;->scaleViewTree(Landroid/view/View;FFZ)V

    .line 353
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 357
    :cond_e
    return-void

    .line 307
    :cond_f
    :goto_2
    return-void
.end method

.method public static showThemePicker(Landroidx/fragment/app/FragmentActivity;)V
    .locals 10

    .line 554
    const-string v0, "fragment_theme_picker"

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 558
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v2

    .line 559
    invoke-virtual {v2}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 560
    nop

    .line 562
    const/16 v4, 0x1a

    const/4 v5, 0x1

    :try_start_1
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 563
    if-lt v3, v5, :cond_1

    if-gt v3, v4, :cond_1

    .line 564
    sub-int/2addr v3, v5

    goto :goto_0

    .line 567
    :cond_1
    const/4 v3, 0x0

    :goto_0
    goto :goto_1

    .line 566
    :catch_0
    move-exception v3

    const/4 v3, 0x0

    .line 569
    :goto_1
    :try_start_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 570
    const/4 v7, 0x1

    :goto_2
    if-gt v7, v4, :cond_4

    .line 571
    if-ne v7, v5, :cond_2

    const-string v8, "Tema 1 (Padr\u00e3o)"

    goto :goto_3

    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Tema "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 572
    :goto_3
    add-int/lit8 v9, v7, -0x1

    if-ne v9, v3, :cond_3

    .line 573
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u2713"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 575
    :cond_3
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 570
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 578
    :cond_4
    const-string v4, "Selecione o tema (1 - 26)"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 580
    :try_start_3
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->getWordModel(Landroid/content/Context;)Lcom/flextv/livestore/models/WordModels;

    move-result-object v5

    .line 581
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v5}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_5

    .line 582
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Lcom/flextv/livestore/models/WordModels;->getSelect_theme()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " (1 - 26)"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 585
    :cond_5
    goto :goto_4

    .line 584
    :catch_1
    move-exception v5

    .line 587
    :goto_4
    :try_start_4
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v5

    .line 588
    invoke-virtual {v5, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 589
    return-void

    .line 591
    :cond_6
    new-instance v7, Lcom/iboupdate/StandaloneHelper$3;

    invoke-direct {v7, v2, p0}, Lcom/iboupdate/StandaloneHelper$3;-><init>(Lcom/flextv/livestore/models/AppInfoModel;Landroidx/fragment/app/FragmentActivity;)V

    invoke-static {p0, v6, v4, v3, v7}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->newInstance(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;ILcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment$ItemPositionListener;)Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;

    move-result-object v2

    .line 615
    invoke-virtual {v2, v5, v0}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 619
    goto :goto_5

    .line 616
    :catch_2
    move-exception v0

    .line 617
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 618
    const-string v0, "Erro ao abrir seletor de temas"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 620
    :goto_5
    return-void

    .line 555
    :cond_7
    :goto_6
    return-void
.end method

.method public static syncAddPlaylistTabUi(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;)V
    .locals 4

    .line 443
    if-nez p0, :cond_0

    .line 444
    return-void

    .line 447
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_mac_address:Landroid/widget/TextView;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_mac_address:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 448
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->txt_mac_address:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->txt_mac_address:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 450
    :cond_2
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 451
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 452
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 453
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    .line 454
    :cond_3
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    const-string v2, "Xtream Codes"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 456
    :cond_4
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    iget-boolean v2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setSelected(Z)V

    .line 458
    :cond_5
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    const/4 v2, 0x1

    if-eqz v0, :cond_9

    .line 459
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 460
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 461
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 462
    :cond_6
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    const-string v3, "Link M3U"

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 464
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

    .line 466
    :cond_9
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    if-eqz v0, :cond_a

    .line 467
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 468
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 469
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 470
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 471
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    const-string v3, "Minha Lista"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 473
    :cond_a
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 474
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 475
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 476
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    .line 477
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

    .line 480
    :cond_d
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    if-eqz v0, :cond_f

    .line 481
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 482
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 483
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 484
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 485
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    if-eqz v1, :cond_e

    .line 486
    const-string v1, "http://servidor:8080"

    goto :goto_2

    .line 487
    :cond_e
    const-string v1, "http://servidor:8080/get.php?username=...&password=..."

    .line 485
    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 489
    :cond_f
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_username:Landroid/widget/EditText;

    if-eqz v0, :cond_10

    .line 490
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_username:Landroid/widget/EditText;

    const-string v1, "Usu\u00e1rio"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 492
    :cond_10
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_password:Landroid/widget/EditText;

    if-eqz v0, :cond_11

    .line 493
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_password:Landroid/widget/EditText;

    const-string v1, "Senha"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 495
    :cond_11
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    if-eqz v0, :cond_13

    .line 496
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 497
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_13

    .line 498
    :cond_12
    iget-object p0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    const-string v0, "Adicionar Playlist"

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 502
    :cond_13
    goto :goto_3

    .line 501
    :catch_0
    move-exception p0

    .line 503
    :goto_3
    return-void
.end method
