.class public Lcom/iboupdate/WatchProgressManager;
.super Ljava/lang/Object;
.source "WatchProgressManager.java"


# static fields
.field private static final ID_IMAGE_LOGO:I = 0x7f0b01dd

.field private static final KEY_EPISODES:Ljava/lang/String; = "episodes_json"

.field private static final KEY_MOVIES:Ljava/lang/String; = "movies_json"

.field private static final KEY_SERIES:Ljava/lang/String; = "series_json"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MIN_SAVE_MS:J = 0x1388L

.field private static final PREF_NAME:Ljava/lang/String; = "ibo_watch_progress_v1"

.field private static final TAG_BADGE:Ljava/lang/String; = "ibo_watch_badge"

.field private static final TAG_EP_BADGE:Ljava/lang/String; = "ibo_ep_badge"

.field private static final TAG_INFO_BADGE:Ljava/lang/String; = "ibo_info_badge"

.field private static final WATCHED_PERCENT:I = 0x5c

.field private static sArtGen:I

.field private static sEpisodes:Lorg/json/JSONObject;

.field private static sLastArtBmp:Landroid/graphics/Bitmap;

.field private static sLastArtUrl:Ljava/lang/String;

.field private static sLoaded:Z

.field private static sMediaSession:Landroid/media/session/MediaSession;

.field private static sMovies:Lorg/json/JSONObject;

.field private static sSeries:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    .line 58
    const/4 v0, 0x0

    sput-boolean v0, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    .line 59
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 60
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 61
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 998
    const/4 v1, 0x0

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    .line 999
    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    .line 1000
    sput v0, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->fetchArtBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()I
    .locals 1

    .line 43
    sget v0, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    return v0
.end method

.method static synthetic access$202(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 43
    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 43
    invoke-static/range {p0 .. p5}, Lcom/iboupdate/WatchProgressManager;->updateSessionMetadata(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static buildEpSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1003
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IBO Player Pro"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1004
    const-string v1, " \u2022 "

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1005
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1007
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_1

    .line 1008
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1010
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decorateEpisodeRow(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 5

    .line 898
    if-nez p0, :cond_0

    return-void

    .line 900
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p5

    .line 901
    const/4 v0, 0x0

    invoke-static {p5, p1, p2, p3, v0}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 902
    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eqz p1, :cond_1

    const-string p5, "watched"

    invoke-virtual {p1, p5, p3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p5

    if-eqz p5, :cond_1

    const/4 p5, 0x1

    goto :goto_0

    :cond_1
    const/4 p5, 0x0

    .line 903
    :goto_0
    const/16 v0, 0x64

    if-eqz p1, :cond_3

    if-eqz p5, :cond_2

    const/16 v1, 0x64

    goto :goto_1

    :cond_2
    const-string v1, "pro"

    invoke-virtual {p1, v1, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 904
    :goto_1
    const-wide/16 v2, 0x0

    if-eqz p1, :cond_4

    const-string v4, "pos"

    invoke-virtual {p1, v4, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 906
    :cond_4
    const-string p1, "ibo_ep_badge"

    const v4, 0x7f0b01dd

    invoke-static {p0, p1, v4, p2}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 907
    if-eqz p5, :cond_5

    .line 908
    const-string p1, "\u2713 Assistido"

    const p2, -0x19ef467f

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 909
    if-eqz p4, :cond_a

    .line 910
    invoke-virtual {p4, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 911
    invoke-virtual {p4, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 912
    nop

    .line 913
    const p0, -0xef467f

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 916
    :cond_5
    if-lez v1, :cond_8

    .line 917
    const-wide/16 p1, 0x1388

    const-string p5, "\u25b6 "

    cmp-long v0, v2, p1

    if-ltz v0, :cond_6

    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v2, v3}, Lcom/iboupdate/WatchProgressManager;->formatTime(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_2

    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "%"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_2
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 918
    const p2, -0x1923ebdc

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 919
    if-eqz p4, :cond_7

    .line 920
    invoke-virtual {p4, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 921
    invoke-virtual {p4, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 922
    nop

    .line 923
    const p0, -0x23ebdc

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 926
    :cond_7
    goto :goto_3

    .line 927
    :cond_8
    const/16 p1, 0x8

    if-eqz p0, :cond_9

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 928
    :cond_9
    if-eqz p4, :cond_a

    invoke-virtual {p4, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 931
    :cond_a
    :goto_3
    goto :goto_4

    .line 930
    :catchall_0
    move-exception p0

    .line 932
    :goto_4
    return-void
.end method

.method public static decorateMovieCard(Landroid/view/View;Lcom/flextv/livestore/models/MovieModel;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 3

    .line 828
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 830
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 831
    invoke-static {p3, p1}, Lcom/iboupdate/WatchProgressManager;->isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z

    move-result v0

    .line 832
    invoke-static {p3, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I

    move-result p1

    .line 834
    const-string p3, "ibo_watch_badge"

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, p3, v2, v1}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 835
    if-eqz v0, :cond_1

    .line 836
    const-string p1, "\u2713 Assistido"

    const p3, -0x19ef467f

    invoke-static {p0, p3, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 837
    if-eqz p2, :cond_4

    .line 838
    const/16 p0, 0x64

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 839
    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 840
    nop

    .line 841
    const p0, -0xef467f

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 844
    :cond_1
    if-lez p1, :cond_2

    .line 845
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u25b6 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "%"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const v0, -0x1923ebdc

    invoke-static {p0, v0, p3}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 846
    if-eqz p2, :cond_4

    .line 847
    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 848
    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 849
    nop

    .line 850
    const p0, -0x23ebdc

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 854
    :cond_2
    const/16 p1, 0x8

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 855
    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 858
    :cond_4
    :goto_0
    goto :goto_1

    .line 857
    :catchall_0
    move-exception p0

    .line 859
    :goto_1
    return-void

    .line 828
    :cond_5
    :goto_2
    return-void
.end method

.method public static decorateMovieInfo(Landroid/app/Activity;Lcom/flextv/livestore/models/MovieModel;Landroid/widget/TextView;)V
    .locals 6

    .line 935
    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 937
    :cond_0
    const v0, 0x1020002

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 938
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_1

    .line 939
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    .line 940
    :goto_0
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z

    move-result v1

    .line 941
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieResumePosition(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)J

    move-result-wide v3

    .line 942
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I

    move-result p0

    .line 944
    if-eqz v0, :cond_2

    const-string p1, "ibo_info_badge"

    const v2, 0x7f0b01dd

    const/4 v5, 0x1

    invoke-static {v0, p1, v2, v5}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 945
    :cond_2
    if-eqz v1, :cond_4

    .line 946
    if-eqz p2, :cond_3

    const-string p0, "Assistir novamente"

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 947
    :cond_3
    const-string p0, "\u2713 Assistido"

    const p1, -0x19ef467f

    invoke-static {v2, p1, p0}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_1

    .line 948
    :cond_4
    const-wide/16 v0, 0x1388

    cmp-long p1, v3, v0

    if-ltz p1, :cond_6

    .line 949
    if-eqz p2, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Continuar ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v3, v4}, Lcom/iboupdate/WatchProgressManager;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 950
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u25b6 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "%"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const p1, -0x1923ebdc

    invoke-static {v2, p1, p0}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_1

    .line 952
    :cond_6
    if-eqz v2, :cond_7

    const/16 p0, 0x8

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 955
    :cond_7
    :goto_1
    goto :goto_2

    .line 954
    :catchall_0
    move-exception p0

    .line 956
    :goto_2
    return-void

    .line 935
    :cond_8
    :goto_3
    return-void
.end method

.method public static decorateSeriesCard(Landroid/view/View;Lcom/flextv/livestore/models/SeriesModel;Landroid/widget/TextView;)V
    .locals 4

    .line 862
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 864
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 865
    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 866
    nop

    .line 867
    sget-object p2, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 868
    :try_start_1
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 869
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 870
    :try_start_2
    const-string p2, "ibo_watch_badge"

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, p2, v2, v1}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 871
    const p2, -0x19f15a17

    if-eqz v0, :cond_2

    const-string v3, "in_progress"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 872
    const-string p1, "season_pos"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, v1

    .line 873
    const-string v3, "episode_pos"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    add-int/2addr v3, v1

    .line 874
    const-string v1, "watched"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 875
    if-eqz v0, :cond_1

    .line 876
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u2713 T"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u00b7E"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, -0x19ef467f

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_0

    .line 878
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u25b6 T"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u00b7E"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 880
    :goto_0
    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 881
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v0

    add-int/2addr v0, v1

    .line 882
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result p1

    add-int/2addr p1, v1

    .line 883
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25b6 T"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b7E"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 884
    goto :goto_1

    .line 885
    :cond_3
    if-eqz p0, :cond_4

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 888
    :cond_4
    :goto_1
    goto :goto_2

    .line 869
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 887
    :catchall_1
    move-exception p0

    .line 889
    :goto_2
    return-void

    .line 862
    :cond_5
    :goto_3
    return-void
.end method

.method public static decorateSeriesInfo(Landroid/app/Activity;Lcom/flextv/livestore/models/SeriesModel;Landroid/widget/TextView;)V
    .locals 7

    .line 959
    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 961
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 962
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 963
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 964
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v1

    .line 965
    :goto_0
    nop

    .line 966
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 967
    :try_start_1
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 968
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 969
    const/4 v0, 0x1

    if-eqz p0, :cond_2

    :try_start_2
    const-string v1, "ibo_info_badge"

    const v4, 0x7f0b01dd

    invoke-static {p0, v1, v4, v0}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 970
    :cond_2
    const p0, -0x19f15a17

    if-eqz v3, :cond_7

    const-string v4, "in_progress"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 971
    const-string p1, "season_pos"

    invoke-virtual {v3, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, v0

    .line 972
    const-string v4, "episode_pos"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v0

    .line 973
    const-string v0, "pos"

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v0, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 974
    const-string v0, "watched"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 975
    if-eqz v0, :cond_4

    .line 976
    if-eqz p2, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Continuar (T"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u00b7 E"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u2713)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 977
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u2713 T"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u00b7E"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const p1, -0x19ef467f

    invoke-static {v1, p1, p0}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_2

    .line 979
    :cond_4
    const-wide/16 v2, 0x1388

    cmp-long v0, v5, v2

    if-ltz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u2022 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v5, v6}, Lcom/iboupdate/WatchProgressManager;->formatTime(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_5
    const-string v0, ""

    .line 980
    :goto_1
    if-eqz p2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Continuar (T"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 E"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 981
    :cond_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u25b6 T"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u00b7E"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p0, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 983
    :goto_2
    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 984
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v2

    add-int/2addr v2, v0

    .line 985
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result p1

    add-int/2addr p1, v0

    .line 986
    if-eqz p2, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Continuar (T"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 E"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 987
    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u25b6 T"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\u00b7E"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p0, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 988
    goto :goto_3

    .line 989
    :cond_9
    if-eqz v1, :cond_a

    const/16 p0, 0x8

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 992
    :cond_a
    :goto_3
    goto :goto_4

    .line 968
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 991
    :catchall_1
    move-exception p0

    .line 993
    :goto_4
    return-void

    .line 959
    :cond_b
    :goto_5
    return-void
.end method

.method private static density(Landroid/content/Context;)F
    .locals 2

    .line 753
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 754
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 756
    :cond_0
    goto :goto_0

    .line 755
    :catchall_0
    move-exception p0

    .line 757
    :goto_0
    const/high16 p0, 0x40000000    # 2.0f

    return p0
.end method

.method public static ensureContinueWatchingCategory(Landroid/content/Context;Ljava/util/List;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/flextv/livestore/models/CategoryModel;",
            ">;Z)V"
        }
    .end annotation

    .line 211
    if-nez p1, :cond_0

    .line 212
    return-void

    .line 215
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->getContinueCategoryTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 216
    nop

    .line 217
    nop

    .line 218
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "resume_id"

    if-ge v2, v3, :cond_2

    .line 219
    :try_start_1
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flextv/livestore/models/CategoryModel;

    .line 220
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/flextv/livestore/models/CategoryModel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 221
    nop

    .line 222
    nop

    .line 223
    goto :goto_1

    .line 218
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 226
    :goto_1
    if-eqz v3, :cond_3

    .line 227
    invoke-virtual {v3, v0}, Lcom/flextv/livestore/models/CategoryModel;->setName(Ljava/lang/String;)V

    .line 228
    if-lez v2, :cond_4

    .line 229
    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 230
    invoke-interface {p1, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_2

    .line 233
    :cond_3
    new-instance v2, Lcom/flextv/livestore/models/CategoryModel;

    invoke-direct {v2, v4, v0}, Lcom/flextv/livestore/models/CategoryModel;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 236
    :cond_4
    :goto_2
    invoke-static {p0, p2}, Lcom/iboupdate/WatchProgressManager;->syncRealmProgress(Landroid/content/Context;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 238
    goto :goto_3

    .line 237
    :catchall_0
    move-exception p0

    .line 239
    :goto_3
    return-void
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .locals 6

    .line 64
    sget-boolean v0, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    if-nez v0, :cond_5

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 67
    :cond_0
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 68
    :try_start_0
    sget-boolean v1, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    if-eqz v1, :cond_1

    .line 69
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 72
    :cond_1
    const/4 v1, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v2, "ibo_watch_progress_v1"

    .line 73
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 74
    const-string v2, "movies_json"

    const-string v3, "{}"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 75
    const-string v3, "episodes_json"

    const-string v4, "{}"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 76
    const-string v4, "series_json"

    const-string v5, "{}"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 77
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v1, :cond_2

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :goto_0
    sput-object v4, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 78
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v1, :cond_3

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :goto_1
    sput-object v2, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 79
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v1, :cond_4

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :goto_2
    sput-object v2, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    goto :goto_3

    .line 80
    :catchall_0
    move-exception p0

    .line 81
    :try_start_2
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 82
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 83
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 85
    :goto_3
    sput-boolean v1, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    .line 86
    monitor-exit v0

    .line 87
    return-void

    .line 86
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 65
    :cond_5
    :goto_4
    return-void
.end method

.method private static epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static epLegacyKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 115
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    .line 116
    :cond_0
    if-nez p1, :cond_1

    move-object p1, v0

    .line 117
    :cond_1
    if-nez p2, :cond_2

    move-object p2, v0

    .line 118
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fetchArtBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    .line 1096
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 1097
    const/16 v1, 0xfa0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1098
    const/16 v1, 0x1770

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1099
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1100
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 1101
    if-nez p0, :cond_0

    return-object v0

    .line 1102
    :cond_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1103
    const/4 v2, 0x2

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1104
    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1105
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1106
    return-object v1

    .line 1107
    :catchall_0
    move-exception p0

    .line 1108
    return-object v0
.end method

.method private static findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 693
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 694
    sget-object p0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 695
    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/iboupdate/WatchProgressManager;->epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 696
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 697
    if-eqz v0, :cond_0

    monitor-exit p0

    return-object v0

    .line 698
    :cond_0
    if-eqz p4, :cond_1

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 699
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-static {p4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p4

    .line 700
    if-eqz p4, :cond_1

    monitor-exit p0

    return-object p4

    .line 702
    :cond_1
    invoke-static {p1, p2, p3}, Lcom/iboupdate/WatchProgressManager;->epLegacyKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 703
    sget-object p2, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 704
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public static formatTime(J)Ljava/lang/String;
    .locals 12

    .line 145
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    const-string p0, "00:00"

    return-object p0

    .line 146
    :cond_0
    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 147
    const-wide/16 v2, 0xe10

    div-long v4, p0, v2

    .line 148
    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    .line 149
    rem-long/2addr p0, v6

    .line 150
    const-string v6, ":"

    const-string v7, "0"

    const-string v8, ""

    const-wide/16 v9, 0xa

    cmp-long v11, v4, v0

    if-lez v11, :cond_3

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    cmp-long v1, v2, v9

    if-gez v1, :cond_1

    move-object v1, v7

    goto :goto_0

    :cond_1
    move-object v1, v8

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    cmp-long v1, p0, v9

    if-gez v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v7, v8

    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 153
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    cmp-long v1, v2, v9

    if-gez v1, :cond_4

    move-object v1, v7

    goto :goto_2

    :cond_4
    move-object v1, v8

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    cmp-long v1, p0, v9

    if-gez v1, :cond_5

    goto :goto_3

    :cond_5
    move-object v7, v8

    :goto_3
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getContinueCategoryTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 158
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 159
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Continue Watching"

    return-object p0

    .line 160
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Seguir viendo"

    return-object p0

    .line 161
    :cond_1
    const-string v0, "fr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Continuer \u00e0 regarder"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 163
    :cond_2
    goto :goto_0

    .line 162
    :catchall_0
    move-exception p0

    .line 164
    :goto_0
    const-string p0, "Continuar assistindo"

    return-object p0
.end method

.method public static getEpisodeProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 734
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 735
    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 736
    if-eqz p0, :cond_2

    .line 737
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p0, 0x64

    return p0

    .line 738
    :cond_1
    const-string p1, "pro"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 740
    :cond_2
    return v0
.end method

.method public static getEpisodeResumePosition(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 4

    .line 709
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 710
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 711
    const-wide/16 p2, 0x1388

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 712
    const-string p0, "watched"

    invoke-virtual {p1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    return-wide v0

    .line 713
    :cond_1
    const-string p0, "pos"

    invoke-virtual {p1, p0, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p0

    .line 714
    cmp-long p4, p0, p2

    if-ltz p4, :cond_2

    move-wide v0, p0

    :cond_2
    return-wide v0

    .line 717
    :cond_3
    :try_start_0
    new-instance p1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 718
    invoke-virtual {p1}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceSeriesResumeModel()Ljava/util/List;

    move-result-object p0

    .line 719
    if-eqz p0, :cond_7

    if-eqz p4, :cond_7

    .line 720
    nop

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_7

    .line 721
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/flextv/livestore/models/ResumeModel;

    .line 722
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 723
    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getPro()I

    move-result p0

    const/16 p4, 0x5c

    if-lt p0, p4, :cond_4

    return-wide v0

    .line 724
    :cond_4
    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getLast_position()J

    move-result-wide v2

    cmp-long p0, v2, p2

    if-ltz p0, :cond_5

    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getLast_position()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-wide v0

    .line 720
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 729
    :cond_7
    goto :goto_1

    .line 728
    :catchall_0
    move-exception p0

    .line 730
    :goto_1
    return-wide v0
.end method

.method public static getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I
    .locals 3

    .line 464
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 465
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 466
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 467
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 468
    :try_start_0
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 469
    if-eqz p0, :cond_2

    .line 470
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    monitor-exit v1

    const/16 p0, 0x64

    return p0

    .line 471
    :cond_1
    const-string p1, "pro"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    monitor-exit v1

    return p0

    .line 473
    :cond_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 474
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result p0

    return p0

    .line 473
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 464
    :cond_3
    :goto_0
    return v0
.end method

.method public static getMovieResumePosition(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)J
    .locals 13

    .line 424
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 425
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 426
    nop

    .line 427
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 428
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 429
    :try_start_0
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 430
    const-wide/16 v4, 0x1388

    if-eqz v2, :cond_2

    .line 431
    const-string v6, "watched"

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_1

    .line 432
    const-string v6, "pos"

    invoke-virtual {v2, v6, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 433
    cmp-long v2, v6, v4

    if-ltz v2, :cond_1

    move-wide v8, v6

    goto :goto_0

    .line 435
    :cond_1
    move-wide v8, v0

    :goto_0
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "IBO Player Pro \u2022 Filme"

    .line 436
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v7

    .line 435
    const-wide/16 v10, 0x0

    const/4 v12, 0x1

    move-object v4, p0

    invoke-static/range {v4 .. v12}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 437
    monitor-exit v3

    return-wide v8

    .line 439
    :cond_2
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 440
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getTime()J

    move-result-wide v2

    .line 441
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result v6

    .line 442
    cmp-long v7, v2, v4

    if-ltz v7, :cond_3

    const/16 v4, 0x5c

    if-ge v6, v4, :cond_3

    .line 443
    move-wide v8, v2

    goto :goto_1

    .line 445
    :cond_3
    move-wide v8, v0

    :goto_1
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "IBO Player Pro \u2022 Filme"

    .line 446
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v7

    .line 445
    const-wide/16 v10, 0x0

    const/4 v12, 0x1

    move-object v4, p0

    invoke-static/range {v4 .. v12}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 447
    return-wide v8

    .line 439
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 424
    :cond_4
    :goto_2
    return-wide v0
.end method

.method private static getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 4

    .line 761
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 762
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 763
    instance-of v2, v0, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 764
    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 766
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 767
    if-nez v0, :cond_2

    return-object v1

    .line 768
    :cond_2
    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->density(Landroid/content/Context;)F

    move-result v1

    .line 770
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 771
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 772
    const/4 p1, -0x1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 773
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    invoke-virtual {v2, p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 774
    const/4 p1, 0x2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 775
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 776
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 777
    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 778
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 779
    const/high16 v0, 0x40a00000    # 5.0f

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 780
    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 781
    invoke-virtual {v2, v0, v3, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 782
    nop

    .line 783
    const/high16 v0, 0x41000000    # 8.0f

    mul-float v0, v0, v1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setElevation(F)V

    .line 786
    check-cast p0, Landroid/view/ViewGroup;

    .line 787
    instance-of v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_5

    .line 788
    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    .line 790
    if-lez p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    .line 791
    :goto_0
    if-eqz p3, :cond_4

    .line 792
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    .line 793
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    goto :goto_1

    .line 795
    :cond_4
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    .line 796
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    .line 798
    :goto_1
    const/high16 p1, 0x40800000    # 4.0f

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 799
    nop

    .line 800
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 801
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 802
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 803
    nop

    .line 804
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 806
    invoke-virtual {p0, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 807
    goto :goto_2

    .line 808
    :cond_5
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 810
    :goto_2
    return-object v2
.end method

.method public static getResumeMessage(Landroid/content/Context;J)Ljava/lang/String;
    .locals 1

    .line 178
    const-string v0, ")?"

    invoke-static {p1, p2}, Lcom/iboupdate/WatchProgressManager;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    .line 180
    :try_start_0
    new-instance p2, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p2, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 181
    const-string p2, "en"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Resume playback from where you stopped ("

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 182
    :cond_0
    const-string p2, "es"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u00bfContinuar desde donde lo dejaste ("

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 184
    :cond_1
    goto :goto_0

    .line 183
    :catchall_0
    move-exception p0

    .line 185
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Deseja continuar de onde parou ("

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getResumeNoText(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 200
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 201
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Start over"

    return-object p0

    .line 202
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Desde el inicio"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 204
    :cond_1
    goto :goto_0

    .line 203
    :catchall_0
    move-exception p0

    .line 205
    :goto_0
    const-string p0, "Do in\u00edcio"

    return-object p0
.end method

.method public static getResumeTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 169
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 170
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Continue watching"

    return-object p0

    .line 171
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Continuar reproducci\u00f3n"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 173
    :cond_1
    goto :goto_0

    .line 172
    :catchall_0
    move-exception p0

    .line 174
    :goto_0
    const-string p0, "Continuar reprodu\u00e7\u00e3o"

    return-object p0
.end method

.method public static getResumeYesText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 190
    const-string v0, "Continuar"

    :try_start_0
    new-instance v1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 191
    const-string v1, "en"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "Continue"

    return-object p0

    .line 192
    :cond_0
    const-string v1, "es"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    return-object v0

    .line 194
    :cond_1
    goto :goto_0

    .line 193
    :catchall_0
    move-exception p0

    .line 195
    :goto_0
    return-object v0
.end method

.method public static isEpisodeWatched(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 744
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 745
    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 746
    if-eqz p0, :cond_1

    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private static isFinished(JJZZ)Z
    .locals 4

    .line 122
    const/4 v0, 0x1

    if-eqz p5, :cond_0

    .line 123
    return v0

    .line 125
    :cond_0
    const-wide/16 v1, 0x0

    const/4 p5, 0x0

    cmp-long v3, p2, v1

    if-gtz v3, :cond_1

    .line 126
    return p5

    .line 128
    :cond_1
    const-wide/16 v1, 0x64

    mul-long v1, v1, p0

    div-long/2addr v1, p2

    long-to-int v2, v1

    .line 129
    const/16 v1, 0x5c

    if-lt v2, v1, :cond_2

    .line 130
    return v0

    .line 132
    :cond_2
    sub-long p0, p2, p0

    .line 133
    if-eqz p4, :cond_3

    const-wide/32 v1, 0x124f80

    cmp-long v3, p2, v1

    if-ltz v3, :cond_3

    const-wide/32 v1, 0xafc8

    cmp-long v3, p0, v1

    if-gtz v3, :cond_3

    .line 134
    return v0

    .line 136
    :cond_3
    if-nez p4, :cond_4

    const-wide/32 v1, 0x2bf20

    cmp-long p4, p2, v1

    if-ltz p4, :cond_4

    const-wide/16 p2, 0x3a98

    cmp-long p4, p0, p2

    if-gtz p4, :cond_4

    .line 137
    return v0

    .line 139
    :cond_4
    return p5
.end method

.method public static isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z
    .locals 3

    .line 451
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 452
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 453
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 454
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 455
    :try_start_0
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 456
    if-eqz p0, :cond_1

    .line 457
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 459
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 460
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result p0

    const/16 p1, 0x64

    if-lt p0, p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 459
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 451
    :cond_3
    :goto_0
    return v0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 106
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 107
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onEpisodeStarted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 12

    .line 486
    move/from16 v3, p4

    move/from16 v4, p5

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 489
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 490
    invoke-static {p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 491
    sget-object v5, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 493
    const/4 v6, 0x1

    const/4 v7, 0x0

    :try_start_0
    sget-object v8, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 494
    if-nez v8, :cond_1

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 495
    :cond_1
    const-string v9, "name"

    invoke-virtual {v8, v9, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 496
    const-string v9, "season_pos"

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 497
    const-string v9, "episode_pos"

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 498
    const-string v9, "season_name"

    if-eqz p2, :cond_2

    move-object v10, p2

    goto :goto_0

    :cond_2
    const-string v10, ""

    :goto_0
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 499
    const-string v9, "episode_title"

    if-eqz p3, :cond_3

    move-object v10, p3

    goto :goto_1

    :cond_3
    const-string v10, ""

    :goto_1
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 500
    const-string v9, "in_progress"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 501
    const-string v9, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v8, v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 502
    sget-object v9, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v9, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 503
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 505
    goto :goto_2

    .line 504
    :catchall_0
    move-exception v0

    .line 506
    :goto_2
    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 507
    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {p0, p1, v6, v0, v3}, Lcom/iboupdate/WatchProgressManager;->updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 508
    invoke-static/range {p2 .. p3}, Lcom/iboupdate/WatchProgressManager;->buildEpSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v9}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 510
    return-void

    .line 506
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    .line 487
    :cond_4
    :goto_3
    return-void
.end method

.method public static onMoviePlayerRelease(Landroid/content/Context;Lcom/google/android/exoplayer2/ExoPlayer;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 15

    .line 317
    if-eqz p0, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 320
    :cond_0
    nop

    .line 321
    nop

    .line 322
    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 324
    nop

    .line 325
    :try_start_0
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getCurrentPosition()J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 326
    :try_start_1
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getDuration()J

    move-result-wide v1

    .line 327
    if-nez p4, :cond_1

    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getPlaybackState()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x4

    if-ne v0, v5, :cond_1

    .line 328
    const/4 v0, 0x1

    goto :goto_0

    .line 331
    :cond_1
    move/from16 v0, p4

    :goto_0
    move v12, v0

    move-wide v7, v1

    move-wide v5, v3

    goto :goto_2

    .line 330
    :catchall_0
    move-exception v0

    move-wide v13, v3

    move-wide v3, v1

    move-wide v1, v13

    goto :goto_1

    :catchall_1
    move-exception v0

    move-wide v3, v1

    :goto_1
    move/from16 v12, p4

    move-wide v5, v1

    move-wide v7, v3

    goto :goto_2

    .line 322
    :cond_2
    move/from16 v12, p4

    move-wide v5, v1

    move-wide v7, v5

    .line 333
    :goto_2
    move-wide v10, v7

    move-object/from16 v7, p3

    move-wide v8, v5

    move-object v5, p0

    move-object/from16 v6, p2

    invoke-static/range {v5 .. v12}, Lcom/iboupdate/WatchProgressManager;->saveMovieState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 334
    move-wide v5, v8

    move-wide v7, v10

    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    const/4 v9, 0x0

    const-string v3, "IBO Player Pro \u2022 Filme"

    move-object v1, p0

    move-object/from16 v2, p2

    invoke-static/range {v1 .. v9}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 335
    return-void

    .line 318
    :cond_3
    :goto_3
    return-void
.end method

.method public static onSeriesPlayerRelease(Landroid/content/Context;Lcom/google/android/exoplayer2/ExoPlayer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)V
    .locals 20

    .line 523
    if-eqz p0, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 526
    :cond_0
    nop

    .line 527
    nop

    .line 528
    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 530
    nop

    .line 531
    :try_start_0
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getCurrentPosition()J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 532
    :try_start_1
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getDuration()J

    move-result-wide v1

    .line 533
    if-nez p9, :cond_1

    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getPlaybackState()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x4

    if-ne v0, v5, :cond_1

    .line 534
    const/4 v0, 0x1

    goto :goto_0

    .line 537
    :cond_1
    move/from16 v0, p9

    :goto_0
    move/from16 v17, v0

    move-wide v7, v1

    move-wide v13, v3

    goto :goto_2

    .line 536
    :catchall_0
    move-exception v0

    move-wide/from16 v18, v3

    move-wide v3, v1

    move-wide/from16 v1, v18

    goto :goto_1

    :catchall_1
    move-exception v0

    move-wide v3, v1

    :goto_1
    move/from16 v17, p9

    move-wide v13, v1

    move-wide v7, v3

    goto :goto_2

    .line 528
    :cond_2
    move/from16 v17, p9

    move-wide v7, v1

    move-wide v13, v7

    .line 539
    :goto_2
    move-object/from16 v5, p0

    move-object/from16 v6, p2

    move-object/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move-wide v15, v7

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    invoke-static/range {v5 .. v17}, Lcom/iboupdate/WatchProgressManager;->saveEpisodeState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJZ)V

    .line 541
    move-wide v7, v15

    invoke-static/range {p3 .. p4}, Lcom/iboupdate/WatchProgressManager;->buildEpSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v9, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-wide v5, v13

    invoke-static/range {v1 .. v9}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 543
    return-void

    .line 524
    :cond_3
    :goto_3
    return-void
.end method

.method private static persist(Landroid/content/Context;)V
    .locals 2

    .line 90
    if-nez p0, :cond_0

    .line 91
    return-void

    .line 94
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "ibo_watch_progress_v1"

    .line 95
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 96
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "movies_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 97
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "episodes_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 98
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "series_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 99
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 100
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    goto :goto_0

    .line 101
    :catchall_0
    move-exception p0

    .line 103
    :goto_0
    return-void
.end method

.method private static declared-synchronized publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .locals 7

    const-class v1, Lcom/iboupdate/WatchProgressManager;

    monitor-enter v1

    .line 1021
    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1022
    :cond_0
    nop

    .line 1024
    :try_start_1
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    const/4 v2, 0x3

    if-nez v0, :cond_1

    .line 1025
    new-instance v0, Landroid/media/session/MediaSession;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v3, "IboPlayerProSession"

    invoke-direct {v0, p0, v3}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v0, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    .line 1026
    sget-object p0, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {p0, v2}, Landroid/media/session/MediaSession;->setFlags(I)V

    .line 1029
    :cond_1
    sget-object p0, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/media/session/MediaSession;->setActive(Z)V

    .line 1031
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1032
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_2

    .line 1033
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-string p0, "IBO Player Pro"

    :goto_0
    move-object p2, p0

    .line 1035
    new-instance p0, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {p0}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    .line 1036
    const-wide/16 v3, 0x207

    invoke-virtual {p0, v3, v4}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object p0

    .line 1040
    if-eqz p8, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x2

    .line 1041
    :goto_1
    const-wide/16 v3, 0x0

    invoke-static {v3, v4, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p4

    if-eqz p8, :cond_4

    const/high16 p8, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_4
    const/4 p8, 0x0

    .line 1040
    :goto_2
    invoke-virtual {p0, v2, p4, p5, p8}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object p0

    .line 1042
    sget-object p4, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {p0}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 1044
    const/4 p0, 0x0

    if-eqz p3, :cond_5

    sget-object p4, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_5

    sget-object p4, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    goto :goto_3

    :cond_5
    move-object p4, p0

    .line 1045
    :goto_3
    move-object p5, p3

    move-wide v5, p6

    move-object p6, p4

    move-wide p3, v5

    invoke-static/range {p1 .. p6}, Lcom/iboupdate/WatchProgressManager;->updateSessionMetadata(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;)V

    move-object v5, p5

    move-object p5, p2

    move-object p2, v5

    .line 1047
    if-eqz p2, :cond_7

    const-string p6, "http://"

    invoke-virtual {p2, p6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p6

    if-nez p6, :cond_6

    const-string p6, "https://"

    invoke-virtual {p2, p6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p6

    if-eqz p6, :cond_7

    :cond_6
    sget-object p6, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    .line 1048
    invoke-virtual {p2, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_7

    .line 1049
    sput-object p2, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    .line 1050
    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    .line 1051
    sget p0, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    add-int/2addr p0, v0

    sput p0, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    .line 1052
    new-instance p8, Ljava/lang/Thread;

    move-wide p6, p3

    move-object p4, p1

    new-instance p1, Lcom/iboupdate/WatchProgressManager$5;

    move p3, p0

    invoke-direct/range {p1 .. p7}, Lcom/iboupdate/WatchProgressManager$5;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)V

    const-string p0, "ibo-media-art"

    invoke-direct {p8, p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1063
    invoke-virtual {p8}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1066
    :cond_7
    goto :goto_4

    .line 1065
    :catchall_0
    move-exception v0

    .line 1067
    :goto_4
    monitor-exit v1

    return-void

    .line 1020
    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 1021
    :cond_8
    :goto_5
    monitor-exit v1

    return-void
.end method

.method public static saveEpisodeState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJZ)V
    .locals 20

    .line 557
    move/from16 v0, p7

    if-eqz p0, :cond_16

    if-eqz p1, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_13

    .line 560
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 561
    const/4 v6, 0x0

    move-wide/from16 v2, p8

    move-wide/from16 v4, p10

    move/from16 v7, p12

    invoke-static/range {v2 .. v7}, Lcom/iboupdate/WatchProgressManager;->isFinished(JJZZ)Z

    move-result v1

    .line 563
    if-nez v1, :cond_1

    const-wide/16 v2, 0x1388

    cmp-long v4, p8, v2

    if-gez v4, :cond_1

    .line 565
    move-object/from16 p7, p0

    move-object/from16 p8, p1

    move-object/from16 p9, p2

    move-object/from16 p10, p3

    move/from16 p11, p5

    move/from16 p12, p6

    invoke-static/range {p7 .. p12}, Lcom/iboupdate/WatchProgressManager;->onEpisodeStarted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 566
    return-void

    .line 563
    :cond_1
    move-object/from16 v2, p1

    move/from16 v4, p6

    .line 569
    invoke-static/range {p1 .. p3}, Lcom/iboupdate/WatchProgressManager;->epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 570
    if-eqz p4, :cond_2

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    .line 571
    invoke-static/range {p4 .. p4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 572
    :cond_2
    invoke-static/range {p1 .. p3}, Lcom/iboupdate/WatchProgressManager;->epLegacyKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 573
    :goto_0
    if-eqz p4, :cond_3

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3

    .line 574
    move-object/from16 v7, p4

    goto :goto_4

    .line 575
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v2, :cond_4

    move-object v8, v2

    goto :goto_1

    :cond_4
    const-string v8, ""

    :goto_1
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 576
    if-eqz p2, :cond_5

    move-object/from16 v8, p2

    goto :goto_2

    :cond_5
    const-string v8, ""

    :goto_2
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 577
    if-eqz p3, :cond_6

    move-object/from16 v8, p3

    goto :goto_3

    :cond_6
    const-string v8, ""

    :goto_3
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 582
    :goto_4
    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v1, :cond_7

    .line 583
    nop

    .line 584
    nop

    .line 585
    const/16 v12, 0x64

    move-wide v12, v8

    const/16 v14, 0x64

    const/4 v15, 0x1

    goto :goto_7

    .line 587
    :cond_7
    cmp-long v12, p10, v8

    if-lez v12, :cond_8

    const-wide/16 v12, 0x64

    mul-long v12, v12, p8

    div-long v12, v12, p10

    long-to-int v13, v12

    goto :goto_5

    :cond_8
    const/4 v13, 0x5

    .line 588
    :goto_5
    if-ge v13, v11, :cond_9

    const/4 v13, 0x1

    .line 589
    :cond_9
    const/16 v12, 0x63

    if-le v13, v12, :cond_a

    goto :goto_6

    :cond_a
    move v12, v13

    .line 590
    :goto_6
    nop

    .line 591
    nop

    .line 592
    move v14, v12

    const/4 v15, 0x0

    move-wide/from16 v12, p8

    .line 595
    :goto_7
    move-wide/from16 v16, v8

    move/from16 v8, p5

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 596
    invoke-static {v10, v4}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 597
    nop

    .line 598
    nop

    .line 599
    nop

    .line 601
    if-eqz v1, :cond_b

    if-lez v0, :cond_b

    add-int/2addr v4, v11

    if-ge v4, v0, :cond_b

    .line 602
    nop

    .line 603
    nop

    .line 604
    nop

    .line 605
    move v9, v4

    move-wide/from16 v10, v16

    const/4 v0, 0x0

    const/4 v1, 0x0

    goto :goto_8

    .line 608
    :cond_b
    move-wide v10, v12

    move v0, v14

    :goto_8
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 610
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 611
    move/from16 p5, v1

    const-string v1, "key"

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 612
    const-string v1, "series"

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 613
    const-string v1, "season"

    if-eqz p2, :cond_c

    move-object/from16 v19, v7

    move-object/from16 v7, p2

    goto :goto_9

    :cond_c
    const-string v18, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v19, v7

    move-object/from16 v7, v18

    :goto_9
    :try_start_1
    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 614
    const-string v1, "title"

    if-eqz p3, :cond_d

    move-object/from16 v7, p3

    goto :goto_a

    :cond_d
    const-string v7, ""

    :goto_a
    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 615
    const-string v1, "pos"

    invoke-virtual {v3, v1, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 616
    const-string v1, "dur"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    cmp-long v7, p10, v16

    if-lez v7, :cond_e

    move-wide/from16 p8, v12

    move-wide/from16 v12, p10

    goto :goto_b

    :cond_e
    move-wide/from16 p8, v12

    move-wide/from16 v12, v16

    :goto_b
    :try_start_2
    invoke-virtual {v3, v1, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 617
    const-string v1, "pro"

    invoke-virtual {v3, v1, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 618
    const-string v1, "watched"

    invoke-virtual {v3, v1, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 619
    const-string v1, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v3, v1, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 620
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 621
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 622
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v1, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 625
    :cond_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 626
    const-string v3, "name"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 627
    const-string v3, "season_pos"

    invoke-virtual {v1, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 628
    const-string v3, "episode_pos"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 629
    const-string v3, "season_name"

    if-eqz p2, :cond_10

    move-object/from16 v5, p2

    goto :goto_c

    :cond_10
    const-string v5, ""

    :goto_c
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 630
    const-string v3, "episode_title"

    if-eqz p3, :cond_11

    move-object/from16 v5, p3

    goto :goto_d

    :cond_11
    const-string v5, ""

    :goto_d
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 631
    const-string v3, "pos"

    invoke-virtual {v1, v3, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 632
    const-string v3, "pro"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 633
    const-string v0, "in_progress"

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 634
    const-string v0, "watched"

    move/from16 v10, p5

    invoke-virtual {v1, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 635
    const-string v0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v1, v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 636
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 637
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 639
    goto :goto_f

    .line 638
    :catchall_0
    move-exception v0

    goto :goto_f

    :catchall_1
    move-exception v0

    goto :goto_e

    :catchall_2
    move-exception v0

    move-object/from16 v19, v7

    :goto_e
    move-wide/from16 p8, v12

    .line 640
    :goto_f
    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 644
    :try_start_4
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    move-object/from16 v3, p0

    :try_start_5
    invoke-direct {v0, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 645
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceSeriesResumeModel()Ljava/util/List;

    move-result-object v1

    .line 646
    if-nez v1, :cond_12

    .line 647
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 649
    :cond_12
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 650
    :goto_10
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    .line 651
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/ResumeModel;

    .line 652
    if-eqz v5, :cond_13

    invoke-virtual {v5}, Lcom/flextv/livestore/models/ResumeModel;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_13

    invoke-virtual {v5}, Lcom/flextv/livestore/models/ResumeModel;->getName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v7, v19

    invoke-virtual {v5, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 653
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_11

    .line 652
    :cond_13
    move-object/from16 v7, v19

    .line 655
    :cond_14
    :goto_11
    move-object/from16 v19, v7

    goto :goto_10

    .line 656
    :cond_15
    move-object/from16 v7, v19

    new-instance v4, Lcom/flextv/livestore/models/ResumeModel;

    invoke-direct {v4}, Lcom/flextv/livestore/models/ResumeModel;-><init>()V

    .line 657
    invoke-virtual {v4, v7}, Lcom/flextv/livestore/models/ResumeModel;->setName(Ljava/lang/String;)V

    .line 658
    move-wide/from16 v5, p8

    invoke-virtual {v4, v5, v6}, Lcom/flextv/livestore/models/ResumeModel;->setLast_position(J)V

    .line 659
    invoke-virtual {v4, v14}, Lcom/flextv/livestore/models/ResumeModel;->setPro(I)V

    .line 660
    const/4 v5, 0x0

    invoke-interface {v1, v5, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 661
    invoke-virtual {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceSeriesResumeModel(Ljava/util/List;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 663
    goto :goto_12

    .line 662
    :catchall_3
    move-exception v0

    goto :goto_12

    :catchall_4
    move-exception v0

    move-object/from16 v3, p0

    .line 665
    :goto_12
    const/4 v1, 0x1

    invoke-static {v3, v2, v1, v8, v9}, Lcom/iboupdate/WatchProgressManager;->updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 666
    return-void

    .line 640
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    throw v0

    .line 558
    :cond_16
    :goto_13
    return-void
.end method

.method public static saveMovieState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .locals 19

    .line 344
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    if-eqz v1, :cond_a

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 347
    :cond_0
    invoke-static {v1}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 348
    invoke-static {v3}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 349
    if-nez p2, :cond_1

    const-string v2, ""

    move-object v4, v2

    goto :goto_0

    :cond_1
    move-object/from16 v4, p2

    .line 350
    :goto_0
    const/4 v9, 0x1

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v10, p7

    invoke-static/range {v5 .. v10}, Lcom/iboupdate/WatchProgressManager;->isFinished(JJZZ)Z

    move-result v11

    .line 352
    if-nez v11, :cond_2

    const-wide/16 v5, 0x1388

    cmp-long v2, p3, v5

    if-gez v2, :cond_2

    .line 354
    return-void

    .line 362
    :cond_2
    const/4 v10, 0x0

    const/4 v2, 0x1

    const-wide/16 v5, 0x0

    if-eqz v11, :cond_3

    .line 363
    nop

    .line 364
    nop

    .line 365
    nop

    .line 366
    const/16 v7, 0x64

    move-wide v7, v5

    move-wide v12, v7

    const/4 v5, 0x0

    const/16 v6, 0x64

    goto :goto_3

    .line 368
    :cond_3
    cmp-long v7, p5, v5

    if-lez v7, :cond_4

    const-wide/16 v7, 0x64

    mul-long v7, v7, p3

    div-long v7, v7, p5

    long-to-int v8, v7

    goto :goto_1

    :cond_4
    const/4 v8, 0x5

    .line 369
    :goto_1
    if-ge v8, v2, :cond_5

    const/4 v8, 0x1

    .line 370
    :cond_5
    const/16 v7, 0x63

    if-le v8, v7, :cond_6

    goto :goto_2

    :cond_6
    move v7, v8

    .line 371
    :goto_2
    nop

    .line 372
    nop

    .line 373
    nop

    .line 374
    move-wide v12, v5

    move v6, v7

    const/4 v2, 0x0

    const/4 v5, 0x1

    move-wide/from16 v7, p3

    .line 377
    :goto_3
    sget-object v9, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v9

    .line 379
    :try_start_0
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 380
    const-string v15, "name"

    invoke-virtual {v14, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 381
    const-string v15, "tmdb"

    invoke-virtual {v14, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 382
    const-string v15, "pos"

    invoke-virtual {v14, v15, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 383
    const-string v15, "dur"

    cmp-long v16, p5, v12

    if-lez v16, :cond_7

    move-wide/from16 v12, p5

    :cond_7
    invoke-virtual {v14, v15, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 384
    const-string v12, "pro"

    invoke-virtual {v14, v12, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 385
    const-string v12, "watched"

    invoke-virtual {v14, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 386
    const-string v2, "in_progress"

    invoke-virtual {v14, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 387
    const-string v2, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v14, v2, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 388
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 389
    invoke-static {v1}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 391
    goto :goto_4

    .line 390
    :catchall_0
    move-exception v0

    .line 392
    :goto_4
    :try_start_1
    monitor-exit v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 395
    :try_start_2
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v2

    .line 396
    if-eqz v2, :cond_8

    .line 397
    new-instance v9, Lcom/iboupdate/WatchProgressManager$3;

    invoke-direct {v9, v1}, Lcom/iboupdate/WatchProgressManager$3;-><init>(Landroid/content/Context;)V

    move-wide/from16 v17, v7

    move v8, v6

    move-wide/from16 v6, v17

    invoke-virtual/range {v2 .. v9}, Lcom/flextv/livestore/helper/RealmController;->addPositionToMovies(Ljava/lang/String;Ljava/lang/String;ZJILcom/flextv/livestore/helper/RealmChangeItemListener;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 413
    :cond_8
    goto :goto_5

    .line 412
    :catchall_1
    move-exception v0

    .line 415
    :goto_5
    if-eqz v11, :cond_9

    if-eqz p7, :cond_9

    .line 417
    :try_start_3
    const-string v0, "Filme marcado como assistido \u2713"

    invoke-static {v1, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 419
    goto :goto_6

    .line 418
    :catchall_2
    move-exception v0

    .line 421
    :cond_9
    :goto_6
    return-void

    .line 392
    :catchall_3
    move-exception v0

    :try_start_4
    monitor-exit v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    throw v0

    .line 345
    :cond_a
    :goto_7
    return-void
.end method

.method private static stylePill(Landroid/widget/TextView;ILjava/lang/String;)V
    .locals 3

    .line 814
    if-nez p0, :cond_0

    return-void

    .line 815
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->density(Landroid/content/Context;)F

    move-result v0

    .line 816
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 817
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 818
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 819
    const/high16 p1, 0x40c00000    # 6.0f

    mul-float p1, p1, v0

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 820
    const/high16 p1, 0x3f800000    # 1.0f

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v0, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v1, p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 821
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 822
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 823
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 824
    invoke-virtual {p0}, Landroid/widget/TextView;->bringToFront()V

    .line 825
    return-void
.end method

.method public static syncRealmProgress(Landroid/content/Context;Z)V
    .locals 20

    .line 242
    if-nez p0, :cond_0

    return-void

    .line 243
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 245
    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v0

    .line 246
    if-nez v0, :cond_1

    return-void

    .line 247
    :cond_1
    const/4 v8, 0x0

    if-eqz p1, :cond_d

    .line 248
    sget-object v9, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 249
    :try_start_1
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v10

    .line 250
    if-nez v10, :cond_2

    monitor-exit v9

    return-void

    .line 251
    :cond_2
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 252
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 253
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 254
    if-nez v1, :cond_3

    goto :goto_0

    .line 255
    :cond_3
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 256
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    .line 257
    :cond_4
    const-string v3, "in_progress"

    invoke-virtual {v1, v3, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 258
    const-string v4, "watched"

    invoke-virtual {v1, v4, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 259
    const-string v5, "pos"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    .line 260
    const-string v5, "pro"

    invoke-virtual {v1, v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 261
    const-string v13, "tmdb"

    const-string v14, ""

    invoke-virtual {v1, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 262
    invoke-virtual {v0, v2}, Lcom/flextv/livestore/helper/RealmController;->getMovieByName(Ljava/lang/String;)Lcom/flextv/livestore/models/MovieModel;

    move-result-object v13

    .line 263
    if-eqz v13, :cond_b

    .line 264
    invoke-virtual {v13}, Lcom/flextv/livestore/models/MovieModel;->isIs_recent()Z

    move-result v14

    const/16 v15, 0x64

    if-ne v14, v3, :cond_8

    if-eqz v3, :cond_5

    .line 265
    invoke-virtual {v13}, Lcom/flextv/livestore/models/MovieModel;->getTime()J

    move-result-wide v16

    cmp-long v14, v16, v11

    if-nez v14, :cond_8

    :cond_5
    if-eqz v4, :cond_6

    .line 266
    invoke-virtual {v13}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result v14

    if-ne v14, v15, :cond_8

    :cond_6
    if-eqz v3, :cond_7

    .line 267
    invoke-virtual {v13}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result v13

    if-eq v13, v5, :cond_7

    goto :goto_1

    :cond_7
    const/4 v13, 0x0

    goto :goto_2

    :cond_8
    :goto_1
    const/4 v13, 0x1

    .line 268
    :goto_2
    if-eqz v13, :cond_b

    .line 269
    if-eqz v3, :cond_9

    move-wide v6, v11

    :cond_9
    if-eqz v4, :cond_a

    const/16 v5, 0x64

    :cond_a
    move-wide/from16 v18, v6

    move v6, v5

    move-wide/from16 v4, v18

    new-instance v7, Lcom/iboupdate/WatchProgressManager$1;

    invoke-direct {v7}, Lcom/iboupdate/WatchProgressManager$1;-><init>()V

    move-object/from16 v18, v2

    move-object v2, v1

    move-object/from16 v1, v18

    invoke-virtual/range {v0 .. v7}, Lcom/flextv/livestore/helper/RealmController;->addPositionToMovies(Ljava/lang/String;Ljava/lang/String;ZJILcom/flextv/livestore/helper/RealmChangeItemListener;)V

    .line 277
    :cond_b
    goto/16 :goto_0

    .line 278
    :cond_c
    monitor-exit v9

    goto/16 :goto_4

    :catchall_0
    move-exception v0

    monitor-exit v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0

    .line 280
    :cond_d
    sget-object v6, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 281
    :try_start_3
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 282
    if-nez v7, :cond_e

    monitor-exit v6

    return-void

    .line 283
    :cond_e
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 284
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 285
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 286
    if-nez v1, :cond_f

    goto :goto_3

    .line 287
    :cond_f
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 288
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_10

    goto :goto_3

    .line 289
    :cond_10
    const-string v3, "in_progress"

    invoke-virtual {v1, v3, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 290
    const-string v4, "season_pos"

    invoke-virtual {v1, v4, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 291
    const-string v5, "episode_pos"

    invoke-virtual {v1, v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 292
    invoke-virtual {v0, v2}, Lcom/flextv/livestore/helper/RealmController;->getSeriesByName(Ljava/lang/String;)Lcom/flextv/livestore/models/SeriesModel;

    move-result-object v5

    .line 293
    if-eqz v5, :cond_12

    .line 294
    invoke-virtual {v5}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v9

    if-ne v9, v3, :cond_11

    invoke-virtual {v5}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v9

    if-ne v9, v4, :cond_11

    invoke-virtual {v5}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result v5

    if-eq v5, v1, :cond_12

    .line 295
    :cond_11
    new-instance v5, Lcom/iboupdate/WatchProgressManager$2;

    invoke-direct {v5}, Lcom/iboupdate/WatchProgressManager$2;-><init>()V

    move/from16 v18, v4

    move v4, v1

    move-object v1, v2

    move v2, v3

    move/from16 v3, v18

    invoke-virtual/range {v0 .. v5}, Lcom/flextv/livestore/helper/RealmController;->addToRecentSeries(Ljava/lang/String;ZIILcom/flextv/livestore/helper/RealmChangeItemListener;)V

    .line 302
    :cond_12
    goto :goto_3

    .line 303
    :cond_13
    monitor-exit v6

    .line 306
    :goto_4
    goto :goto_5

    .line 303
    :catchall_1
    move-exception v0

    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 305
    :catchall_2
    move-exception v0

    .line 307
    :goto_5
    return-void
.end method

.method private static updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V
    .locals 6

    .line 671
    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v0

    .line 672
    if-eqz v0, :cond_0

    .line 673
    new-instance v5, Lcom/iboupdate/WatchProgressManager$4;

    invoke-direct {v5, p0}, Lcom/iboupdate/WatchProgressManager$4;-><init>(Landroid/content/Context;)V

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/flextv/livestore/helper/RealmController;->addToRecentSeries(Ljava/lang/String;ZIILcom/flextv/livestore/helper/RealmChangeItemListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 689
    :cond_0
    goto :goto_0

    .line 688
    :catchall_0
    move-exception v0

    .line 690
    :goto_0
    return-void
.end method

.method private static updateSessionMetadata(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 1071
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    if-nez v0, :cond_0

    return-void

    .line 1073
    :cond_0
    :try_start_0
    new-instance v0, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v0}, Landroid/media/MediaMetadata$Builder;-><init>()V

    const-string v1, "android.media.metadata.TITLE"

    .line 1074
    invoke-virtual {v0, v1, p0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    .line 1075
    invoke-virtual {v0, v1, p0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    const-string v0, "android.media.metadata.ARTIST"

    .line 1076
    invoke-virtual {p0, v0, p1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    .line 1077
    invoke-virtual {p0, v0, p1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    .line 1078
    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-lez p1, :cond_1

    .line 1079
    const-string p1, "android.media.metadata.DURATION"

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaMetadata$Builder;->putLong(Ljava/lang/String;J)Landroid/media/MediaMetadata$Builder;

    .line 1081
    :cond_1
    if-eqz p4, :cond_2

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2

    .line 1082
    const-string p1, "android.media.metadata.ART_URI"

    invoke-virtual {p0, p1, p4}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 1083
    const-string p1, "android.media.metadata.ALBUM_ART_URI"

    invoke-virtual {p0, p1, p4}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 1085
    :cond_2
    if-eqz p5, :cond_3

    .line 1086
    const-string p1, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, p1, p5}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    .line 1087
    const-string p1, "android.media.metadata.ART"

    invoke-virtual {p0, p1, p5}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    .line 1089
    :cond_3
    sget-object p1, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {p0}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1091
    goto :goto_0

    .line 1090
    :catchall_0
    move-exception p0

    .line 1092
    :goto_0
    return-void
.end method
