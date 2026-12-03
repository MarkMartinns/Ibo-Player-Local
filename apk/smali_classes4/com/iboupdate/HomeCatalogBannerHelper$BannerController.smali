.class final Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BannerController"
.end annotation


# instance fields
.field final activity:Landroid/app/Activity;

.field final autoTicker:Ljava/lang/Runnable;

.field final container:Landroid/widget/FrameLayout;

.field currentIndex:I

.field dotsRow:Landroid/widget/LinearLayout;

.field final handler:Landroid/os/Handler;

.field heroTapTarget:Landroid/widget/FrameLayout;

.field items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;",
            ">;"
        }
    .end annotation
.end field

.field ivBackdrop:Landroid/widget/ImageView;

.field lastRealmSignature:I

.field loadedOnce:Z

.field paused:Z

.field tvAction:Landroid/widget/TextView;

.field tvInList:Landroid/widget/TextView;

.field tvMeta:Landroid/widget/TextView;

.field tvOverview:Landroid/widget/TextView;

.field tvRank:Landroid/widget/TextView;

.field tvTitle:Landroid/widget/TextView;

.field tvType:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .locals 2

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->handler:Landroid/os/Handler;

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    .line 136
    const/4 v0, 0x0

    iput v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    .line 137
    iput-boolean v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->paused:Z

    .line 138
    iput-boolean v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->loadedOnce:Z

    .line 139
    const/4 v0, -0x1

    iput v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->lastRealmSignature:I

    .line 152
    new-instance v0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;

    invoke-direct {v0, p0}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$1;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;)V

    iput-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->autoTicker:Ljava/lang/Runnable;

    .line 166
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    .line 167
    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->container:Landroid/widget/FrameLayout;

    .line 168
    return-void
.end method


# virtual methods
.method showSlide(IZ)V
    .locals 7

    .line 176
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_a

    .line 179
    :cond_0
    if-gez p1, :cond_1

    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 180
    :cond_1
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt p1, v0, :cond_2

    const/4 p1, 0x0

    .line 181
    :cond_2
    iput p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    .line 183
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    iget v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;

    .line 184
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$000(Landroid/content/Context;)F

    move-result v0

    .line 185
    iget-object v2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/iboupdate/GlobalThemeManager;->getCurrentSpec(Landroid/content/Context;)Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    move-result-object v2

    .line 187
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->ivBackdrop:Landroid/widget/ImageView;

    if-eqz v3, :cond_4

    .line 188
    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->imageUrl:Ljava/lang/String;

    const v4, 0x7f0800a9

    if-eqz v3, :cond_3

    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x4

    if-le v3, v5, :cond_3

    .line 190
    :try_start_0
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    iget-object v5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->ivBackdrop:Landroid/widget/ImageView;

    iget-object v6, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->imageUrl:Ljava/lang/String;

    invoke-static {v3, v5, v6, v4}, Lcom/flextv/livestore/utils/ImageLoaderJava;->imageLoaderUrlWitPlaceHolder(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 192
    :catchall_0
    move-exception v3

    .line 193
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->ivBackdrop:Landroid/widget/ImageView;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 194
    :goto_0
    goto :goto_1

    .line 196
    :cond_3
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->ivBackdrop:Landroid/widget/ImageView;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 200
    :cond_4
    :goto_1
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvRank:Landroid/widget/TextView;

    if-eqz v3, :cond_5

    .line 201
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvRank:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\ud83d\udd25 TOP "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rank:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " DA SEMANA"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    :cond_5
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvType:Landroid/widget/TextView;

    if-eqz v3, :cond_8

    .line 204
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvType:Landroid/widget/TextView;

    iget-boolean v4, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->isSeries:Z

    if-eqz v4, :cond_6

    const-string v4, "S\u00c9RIE"

    goto :goto_2

    :cond_6
    const-string v4, "FILME"

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvType:Landroid/widget/TextView;

    .line 206
    iget-boolean v4, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->isSeries:Z

    if-eqz v4, :cond_7

    const v4, -0x2283c513

    goto :goto_3

    :cond_7
    const v4, -0x22fd7b39

    :goto_3
    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v0, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v5

    .line 205
    invoke-static {v4, v5, v1, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 208
    :cond_8
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvMeta:Landroid/widget/TextView;

    const/16 v4, 0x8

    if-eqz v3, :cond_d

    .line 209
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 210
    iget-object v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rating:Ljava/lang/String;

    if-eqz v5, :cond_9

    iget-object v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rating:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_9

    .line 211
    const-string v5, "\u2605 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->rating:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    :cond_9
    iget-object v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->year:Ljava/lang/String;

    if-eqz v5, :cond_b

    iget-object v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->year:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_b

    .line 214
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_a

    const-string v5, "  \u2022  "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    :cond_a
    iget-object v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->year:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    :cond_b
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_c

    .line 218
    iget-object v5, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvMeta:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvMeta:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 221
    :cond_c
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvMeta:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 224
    :cond_d
    :goto_4
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvInList:Landroid/widget/TextView;

    if-eqz v3, :cond_f

    .line 225
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvInList:Landroid/widget/TextView;

    iget-boolean v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z

    if-eqz v5, :cond_e

    const/4 v5, 0x0

    goto :goto_5

    :cond_e
    const/16 v5, 0x8

    :goto_5
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 227
    :cond_f
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvTitle:Landroid/widget/TextView;

    if-eqz v3, :cond_10

    .line 228
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvTitle:Landroid/widget/TextView;

    iget-object v5, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->title:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    :cond_10
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvOverview:Landroid/widget/TextView;

    if-eqz v3, :cond_12

    .line 231
    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->overview:Ljava/lang/String;

    if-eqz v3, :cond_11

    iget-object v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->overview:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_11

    .line 232
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvOverview:Landroid/widget/TextView;

    iget-object v4, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->overview:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvOverview:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 235
    :cond_11
    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvOverview:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 238
    :cond_12
    :goto_6
    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvAction:Landroid/widget/TextView;

    if-eqz v1, :cond_16

    .line 239
    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvAction:Landroid/widget/TextView;

    iget-boolean v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z

    if-eqz v3, :cond_13

    const-string v3, "\u25b6  Assistir agora"

    goto :goto_7

    :cond_13
    const-string v3, "\ud83d\udd0d  Buscar na sua lista"

    :goto_7
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->tvAction:Landroid/widget/TextView;

    .line 241
    iget-boolean v3, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z

    if-eqz v3, :cond_14

    iget v3, v2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    goto :goto_8

    :cond_14
    const v3, -0x33e1d6c5    # -4.1460972E7f

    .line 242
    :goto_8
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v0, v4}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v0, v5}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v5

    .line 243
    iget-boolean p1, p1, Lcom/iboupdate/HomeCatalogBannerHelper$BannerItem;->inPlaylist:Z

    if-eqz p1, :cond_15

    const p1, -0x55000001

    goto :goto_9

    :cond_15
    iget p1, v2, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 240
    :goto_9
    invoke-static {v3, v4, v5, p1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 245
    :cond_16
    invoke-virtual {p0, v2, v0}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->updateDots(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    .line 247
    if-eqz p2, :cond_17

    .line 248
    invoke-virtual {p0}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->startAutoSlide()V

    .line 250
    :cond_17
    return-void

    .line 177
    :cond_18
    :goto_a
    return-void
.end method

.method startAutoSlide()V
    .locals 4

    .line 171
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->autoTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 172
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->autoTicker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1964

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 173
    return-void
.end method

.method updateDots(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
    .locals 9

    .line 253
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->dotsRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->dotsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 255
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 256
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_5

    .line 257
    nop

    .line 258
    iget v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->currentIndex:I

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 259
    :goto_1
    new-instance v5, Landroid/view/View;

    iget-object v6, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 260
    const/high16 v6, 0x40c00000    # 6.0f

    if-eqz v3, :cond_2

    const/high16 v7, 0x41900000    # 18.0f

    goto :goto_2

    :cond_2
    const/high16 v7, 0x40c00000    # 6.0f

    :goto_2
    invoke-static {p2, v7}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v7

    .line 261
    invoke-static {p2, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v6

    .line 262
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 263
    if-lez v2, :cond_3

    .line 264
    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {p2, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v6

    iput v6, v8, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 266
    :cond_3
    invoke-virtual {v5, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    nop

    .line 268
    if-eqz v3, :cond_4

    iget v3, p1, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    goto :goto_3

    :cond_4
    const v3, 0x77ffffff

    :goto_3
    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {p2, v6}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$100(FF)I

    move-result v6

    .line 267
    invoke-static {v3, v6, v1, v1}, Lcom/iboupdate/GlobalThemeManager;->roundRect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 269
    invoke-virtual {v5, v4}, Landroid/view/View;->setClickable(Z)V

    .line 270
    new-instance v3, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$2;

    invoke-direct {v3, p0, v2}, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController$2;-><init>(Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;I)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    iget-object v3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$BannerController;->dotsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 278
    :cond_5
    return-void
.end method
