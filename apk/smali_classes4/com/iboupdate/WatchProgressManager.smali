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

    .line 60
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    .line 61
    const/4 v0, 0x0

    sput-boolean v0, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    .line 62
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 63
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 64
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 1022
    const/4 v1, 0x0

    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    .line 1023
    sput-object v1, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    .line 1024
    sput v0, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 46
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->fetchArtBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()I
    .locals 1

    .line 46
    sget v0, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    return v0
.end method

.method static synthetic access$202(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 46
    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-static/range {p0 .. p7}, Lcom/iboupdate/WatchProgressManager;->updateSessionMetadata(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static buildEpSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1027
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IBO Player Pro"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1028
    const-string v1, " \u2022 "

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1029
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1031
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_1

    .line 1032
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1034
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decorateEpisodeRow(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 5

    .line 922
    if-nez p0, :cond_0

    return-void

    .line 924
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p5

    .line 925
    const/4 v0, 0x0

    invoke-static {p5, p1, p2, p3, v0}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 926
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

    .line 927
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

    .line 928
    :goto_1
    const-wide/16 v2, 0x0

    if-eqz p1, :cond_4

    const-string v4, "pos"

    invoke-virtual {p1, v4, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 930
    :cond_4
    const-string p1, "ibo_ep_badge"

    const v4, 0x7f0b01dd

    invoke-static {p0, p1, v4, p2}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 931
    if-eqz p5, :cond_5

    .line 932
    const-string p1, "\u2713 Assistido"

    const p2, -0x19ef467f

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 933
    if-eqz p4, :cond_a

    .line 934
    invoke-virtual {p4, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 935
    invoke-virtual {p4, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 936
    nop

    .line 937
    const p0, -0xef467f

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 940
    :cond_5
    if-lez v1, :cond_8

    .line 941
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

    .line 942
    const p2, -0x1923ebdc

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 943
    if-eqz p4, :cond_7

    .line 944
    invoke-virtual {p4, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 945
    invoke-virtual {p4, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 946
    nop

    .line 947
    const p0, -0x23ebdc

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 950
    :cond_7
    goto :goto_3

    .line 951
    :cond_8
    const/16 p1, 0x8

    if-eqz p0, :cond_9

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 952
    :cond_9
    if-eqz p4, :cond_a

    invoke-virtual {p4, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 955
    :cond_a
    :goto_3
    goto :goto_4

    .line 954
    :catchall_0
    move-exception p0

    .line 956
    :goto_4
    return-void
.end method

.method public static decorateMovieCard(Landroid/view/View;Lcom/flextv/livestore/models/MovieModel;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 3

    .line 852
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 854
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 855
    invoke-static {p3, p1}, Lcom/iboupdate/WatchProgressManager;->isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z

    move-result v0

    .line 856
    invoke-static {p3, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I

    move-result p1

    .line 858
    const-string p3, "ibo_watch_badge"

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, p3, v2, v1}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 859
    if-eqz v0, :cond_1

    .line 860
    const-string p1, "\u2713 Assistido"

    const p3, -0x19ef467f

    invoke-static {p0, p3, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 861
    if-eqz p2, :cond_4

    .line 862
    const/16 p0, 0x64

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 863
    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 864
    nop

    .line 865
    const p0, -0xef467f

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 868
    :cond_1
    if-lez p1, :cond_2

    .line 869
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

    .line 870
    if-eqz p2, :cond_4

    .line 871
    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 872
    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 873
    nop

    .line 874
    const p0, -0x23ebdc

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 878
    :cond_2
    const/16 p1, 0x8

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 879
    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 882
    :cond_4
    :goto_0
    goto :goto_1

    .line 881
    :catchall_0
    move-exception p0

    .line 883
    :goto_1
    return-void

    .line 852
    :cond_5
    :goto_2
    return-void
.end method

.method public static decorateMovieInfo(Landroid/app/Activity;Lcom/flextv/livestore/models/MovieModel;Landroid/widget/TextView;)V
    .locals 6

    .line 959
    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 961
    :cond_0
    const v0, 0x1020002

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 962
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_1

    .line 963
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    .line 964
    :goto_0
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z

    move-result v1

    .line 965
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieResumePosition(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)J

    move-result-wide v3

    .line 966
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I

    move-result p0

    .line 968
    if-eqz v0, :cond_2

    const-string p1, "ibo_info_badge"

    const v2, 0x7f0b01dd

    const/4 v5, 0x1

    invoke-static {v0, p1, v2, v5}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 969
    :cond_2
    if-eqz v1, :cond_4

    .line 970
    if-eqz p2, :cond_3

    const-string p0, "Assistir novamente"

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 971
    :cond_3
    const-string p0, "\u2713 Assistido"

    const p1, -0x19ef467f

    invoke-static {v2, p1, p0}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_1

    .line 972
    :cond_4
    const-wide/16 v0, 0x1388

    cmp-long p1, v3, v0

    if-ltz p1, :cond_6

    .line 973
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

    .line 974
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

    .line 976
    :cond_6
    if-eqz v2, :cond_7

    const/16 p0, 0x8

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 979
    :cond_7
    :goto_1
    goto :goto_2

    .line 978
    :catchall_0
    move-exception p0

    .line 980
    :goto_2
    return-void

    .line 959
    :cond_8
    :goto_3
    return-void
.end method

.method public static decorateSeriesCard(Landroid/view/View;Lcom/flextv/livestore/models/SeriesModel;Landroid/widget/TextView;)V
    .locals 4

    .line 886
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 888
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 889
    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 890
    nop

    .line 891
    sget-object p2, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 892
    :try_start_1
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 893
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 894
    :try_start_2
    const-string p2, "ibo_watch_badge"

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, p2, v2, v1}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 895
    const p2, -0x19f15a17

    if-eqz v0, :cond_2

    const-string v3, "in_progress"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 896
    const-string p1, "season_pos"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, v1

    .line 897
    const-string v3, "episode_pos"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    add-int/2addr v3, v1

    .line 898
    const-string v1, "watched"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 899
    if-eqz v0, :cond_1

    .line 900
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

    .line 902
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

    .line 904
    :goto_0
    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 905
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v0

    add-int/2addr v0, v1

    .line 906
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result p1

    add-int/2addr p1, v1

    .line 907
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

    .line 908
    goto :goto_1

    .line 909
    :cond_3
    if-eqz p0, :cond_4

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 912
    :cond_4
    :goto_1
    goto :goto_2

    .line 893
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

    .line 911
    :catchall_1
    move-exception p0

    .line 913
    :goto_2
    return-void

    .line 886
    :cond_5
    :goto_3
    return-void
.end method

.method public static decorateSeriesInfo(Landroid/app/Activity;Lcom/flextv/livestore/models/SeriesModel;Landroid/widget/TextView;)V
    .locals 7

    .line 983
    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 985
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 986
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 987
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 988
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v1

    .line 989
    :goto_0
    nop

    .line 990
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 991
    :try_start_1
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 992
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 993
    const/4 v0, 0x1

    if-eqz p0, :cond_2

    :try_start_2
    const-string v1, "ibo_info_badge"

    const v4, 0x7f0b01dd

    invoke-static {p0, v1, v4, v0}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 994
    :cond_2
    const p0, -0x19f15a17

    if-eqz v3, :cond_7

    const-string v4, "in_progress"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 995
    const-string p1, "season_pos"

    invoke-virtual {v3, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, v0

    .line 996
    const-string v4, "episode_pos"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v0

    .line 997
    const-string v0, "pos"

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v0, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 998
    const-string v0, "watched"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 999
    if-eqz v0, :cond_4

    .line 1000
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

    .line 1001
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

    .line 1003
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

    .line 1004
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

    .line 1005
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

    .line 1007
    :goto_2
    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 1008
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v2

    add-int/2addr v2, v0

    .line 1009
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result p1

    add-int/2addr p1, v0

    .line 1010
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

    .line 1011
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

    .line 1012
    goto :goto_3

    .line 1013
    :cond_9
    if-eqz v1, :cond_a

    const/16 p0, 0x8

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1016
    :cond_a
    :goto_3
    goto :goto_4

    .line 992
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

    .line 1015
    :catchall_1
    move-exception p0

    .line 1017
    :goto_4
    return-void

    .line 983
    :cond_b
    :goto_5
    return-void
.end method

.method private static density(Landroid/content/Context;)F
    .locals 2

    .line 777
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 778
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 780
    :cond_0
    goto :goto_0

    .line 779
    :catchall_0
    move-exception p0

    .line 781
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

    .line 214
    if-nez p1, :cond_0

    .line 215
    return-void

    .line 218
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->getContinueCategoryTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 219
    nop

    .line 220
    nop

    .line 221
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "resume_id"

    if-ge v2, v3, :cond_2

    .line 222
    :try_start_1
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flextv/livestore/models/CategoryModel;

    .line 223
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/flextv/livestore/models/CategoryModel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 224
    nop

    .line 225
    nop

    .line 226
    goto :goto_1

    .line 221
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 229
    :goto_1
    if-eqz v3, :cond_3

    .line 230
    invoke-virtual {v3, v0}, Lcom/flextv/livestore/models/CategoryModel;->setName(Ljava/lang/String;)V

    .line 231
    if-lez v2, :cond_4

    .line 232
    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 233
    invoke-interface {p1, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_2

    .line 236
    :cond_3
    new-instance v2, Lcom/flextv/livestore/models/CategoryModel;

    invoke-direct {v2, v4, v0}, Lcom/flextv/livestore/models/CategoryModel;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 239
    :cond_4
    :goto_2
    invoke-static {p0, p2}, Lcom/iboupdate/WatchProgressManager;->syncRealmProgress(Landroid/content/Context;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    goto :goto_3

    .line 240
    :catchall_0
    move-exception p0

    .line 242
    :goto_3
    return-void
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .locals 6

    .line 67
    sget-boolean v0, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    if-nez v0, :cond_5

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 70
    :cond_0
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 71
    :try_start_0
    sget-boolean v1, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    if-eqz v1, :cond_1

    .line 72
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 75
    :cond_1
    const/4 v1, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v2, "ibo_watch_progress_v1"

    .line 76
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 77
    const-string v2, "movies_json"

    const-string v3, "{}"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 78
    const-string v3, "episodes_json"

    const-string v4, "{}"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 79
    const-string v4, "series_json"

    const-string v5, "{}"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 80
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

    .line 81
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

    .line 82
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

    .line 87
    goto :goto_3

    .line 83
    :catchall_0
    move-exception p0

    .line 84
    :try_start_2
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 85
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 86
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 88
    :goto_3
    sput-boolean v1, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    .line 89
    monitor-exit v0

    .line 90
    return-void

    .line 89
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 68
    :cond_5
    :goto_4
    return-void
.end method

.method private static epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 114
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

    .line 118
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    .line 119
    :cond_0
    if-nez p1, :cond_1

    move-object p1, v0

    .line 120
    :cond_1
    if-nez p2, :cond_2

    move-object p2, v0

    .line 121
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

    .line 1225
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 1226
    const/16 v1, 0xfa0

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1227
    const/16 v1, 0x1770

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1228
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1229
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 1230
    if-nez p0, :cond_0

    return-object v0

    .line 1231
    :cond_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1232
    const/4 v2, 0x2

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1233
    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1234
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1235
    return-object v1

    .line 1236
    :catchall_0
    move-exception p0

    .line 1237
    return-object v0
.end method

.method private static findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 717
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 718
    sget-object p0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 719
    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/iboupdate/WatchProgressManager;->epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 720
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 721
    if-eqz v0, :cond_0

    monitor-exit p0

    return-object v0

    .line 722
    :cond_0
    if-eqz p4, :cond_1

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 723
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-static {p4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p4

    .line 724
    if-eqz p4, :cond_1

    monitor-exit p0

    return-object p4

    .line 726
    :cond_1
    invoke-static {p1, p2, p3}, Lcom/iboupdate/WatchProgressManager;->epLegacyKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 727
    sget-object p2, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 728
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public static formatTime(J)Ljava/lang/String;
    .locals 12

    .line 148
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    const-string p0, "00:00"

    return-object p0

    .line 149
    :cond_0
    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 150
    const-wide/16 v2, 0xe10

    div-long v4, p0, v2

    .line 151
    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    .line 152
    rem-long/2addr p0, v6

    .line 153
    const-string v6, ":"

    const-string v7, "0"

    const-string v8, ""

    const-wide/16 v9, 0xa

    cmp-long v11, v4, v0

    if-lez v11, :cond_3

    .line 154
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

    .line 156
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

    .line 161
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 162
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Continue Watching"

    return-object p0

    .line 163
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Seguir viendo"

    return-object p0

    .line 164
    :cond_1
    const-string v0, "fr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Continuer \u00e0 regarder"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 166
    :cond_2
    goto :goto_0

    .line 165
    :catchall_0
    move-exception p0

    .line 167
    :goto_0
    const-string p0, "Continuar assistindo"

    return-object p0
.end method

.method public static getEpisodeProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 758
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 759
    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 760
    if-eqz p0, :cond_2

    .line 761
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p0, 0x64

    return p0

    .line 762
    :cond_1
    const-string p1, "pro"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 764
    :cond_2
    return v0
.end method

.method public static getEpisodeResumePosition(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 4

    .line 733
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 734
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 735
    const-wide/16 p2, 0x1388

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 736
    const-string p0, "watched"

    invoke-virtual {p1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    return-wide v0

    .line 737
    :cond_1
    const-string p0, "pos"

    invoke-virtual {p1, p0, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p0

    .line 738
    cmp-long p4, p0, p2

    if-ltz p4, :cond_2

    move-wide v0, p0

    :cond_2
    return-wide v0

    .line 741
    :cond_3
    :try_start_0
    new-instance p1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 742
    invoke-virtual {p1}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceSeriesResumeModel()Ljava/util/List;

    move-result-object p0

    .line 743
    if-eqz p0, :cond_7

    if-eqz p4, :cond_7

    .line 744
    nop

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_7

    .line 745
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/flextv/livestore/models/ResumeModel;

    .line 746
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 747
    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getPro()I

    move-result p0

    const/16 p4, 0x5c

    if-lt p0, p4, :cond_4

    return-wide v0

    .line 748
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

    .line 744
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 753
    :cond_7
    goto :goto_1

    .line 752
    :catchall_0
    move-exception p0

    .line 754
    :goto_1
    return-wide v0
.end method

.method public static getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I
    .locals 3

    .line 480
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 481
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 482
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 483
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 484
    :try_start_0
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 485
    if-eqz p0, :cond_2

    .line 486
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    monitor-exit v1

    const/16 p0, 0x64

    return p0

    .line 487
    :cond_1
    const-string p1, "pro"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    monitor-exit v1

    return p0

    .line 489
    :cond_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 490
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result p0

    return p0

    .line 489
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 480
    :cond_3
    :goto_0
    return v0
.end method

.method public static getMovieResumePosition(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)J
    .locals 22

    .line 430
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 431
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 432
    nop

    .line 433
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 434
    sget-object v14, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v14

    .line 435
    :try_start_0
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 436
    const-wide/16 v3, 0x1388

    if-eqz v2, :cond_2

    .line 437
    const-string v5, "watched"

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_1

    .line 438
    const-string v5, "pos"

    invoke-virtual {v2, v5, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 439
    cmp-long v2, v5, v3

    if-ltz v2, :cond_1

    move-wide v0, v5

    .line 441
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v15, "IBO Player Pro \u2022 Filme"

    .line 442
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v16

    const-wide/16 v17, 0x0

    const/16 v19, 0x1

    .line 443
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getTmdb_id()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/iboupdate/WatchProgressManager;->movieMediaId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 444
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v8

    .line 445
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getTmdb_id()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v10

    .line 444
    move-wide v11, v0

    invoke-static/range {v7 .. v12}, Lcom/iboupdate/WatchProgressManager;->movieResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v12

    .line 446
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v4

    .line 447
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getTmdb_id()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v6

    .line 446
    move-object/from16 v2, p0

    move-wide v7, v0

    invoke-static/range {v2 .. v8}, Lcom/iboupdate/WatchProgressManager;->movieResumeIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v21

    .line 441
    move-object/from16 v2, p0

    move-object v3, v13

    move-object v4, v15

    move-object/from16 v5, v16

    move-wide v6, v0

    move-wide/from16 v8, v17

    move/from16 v10, v19

    move-object/from16 v11, v20

    move-object/from16 v13, v21

    invoke-static/range {v2 .. v13}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    .line 448
    monitor-exit v14

    return-wide v0

    .line 450
    :cond_2
    monitor-exit v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 451
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getTime()J

    move-result-wide v5

    .line 452
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result v2

    .line 453
    cmp-long v7, v5, v3

    if-ltz v7, :cond_3

    const/16 v3, 0x5c

    if-ge v2, v3, :cond_3

    .line 454
    move-wide v0, v5

    .line 456
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "IBO Player Pro \u2022 Filme"

    .line 457
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_icon()Ljava/lang/String;

    move-result-object v15

    const-wide/16 v16, 0x0

    const/16 v18, 0x1

    .line 458
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getTmdb_id()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/iboupdate/WatchProgressManager;->movieMediaId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 459
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v8

    .line 460
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getTmdb_id()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v10

    .line 459
    move-wide v11, v0

    invoke-static/range {v7 .. v12}, Lcom/iboupdate/WatchProgressManager;->movieResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v12

    .line 461
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getStream_id()Ljava/lang/String;

    move-result-object v4

    .line 462
    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getTmdb_id()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/flextv/livestore/models/MovieModel;->getCategory_name()Ljava/lang/String;

    move-result-object v6

    .line 461
    move-object/from16 v2, p0

    move-wide v7, v0

    invoke-static/range {v2 .. v8}, Lcom/iboupdate/WatchProgressManager;->movieResumeIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v20

    .line 456
    move-object v3, v13

    move-object v4, v14

    move-object v5, v15

    move-wide v6, v0

    move-wide/from16 v8, v16

    move/from16 v10, v18

    move-object/from16 v11, v19

    move-object/from16 v13, v20

    invoke-static/range {v2 .. v13}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    .line 463
    return-wide v0

    .line 450
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 430
    :cond_4
    :goto_0
    return-wide v0
.end method

.method private static getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 4

    .line 785
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 786
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 787
    instance-of v2, v0, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 788
    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 790
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 791
    if-nez v0, :cond_2

    return-object v1

    .line 792
    :cond_2
    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->density(Landroid/content/Context;)F

    move-result v1

    .line 794
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 795
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 796
    const/4 p1, -0x1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 797
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    invoke-virtual {v2, p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 798
    const/4 p1, 0x2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 799
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 800
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 801
    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 802
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 803
    const/high16 v0, 0x40a00000    # 5.0f

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 804
    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 805
    invoke-virtual {v2, v0, v3, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 806
    nop

    .line 807
    const/high16 v0, 0x41000000    # 8.0f

    mul-float v0, v0, v1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setElevation(F)V

    .line 810
    check-cast p0, Landroid/view/ViewGroup;

    .line 811
    instance-of v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_5

    .line 812
    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    .line 814
    if-lez p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    .line 815
    :goto_0
    if-eqz p3, :cond_4

    .line 816
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    .line 817
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    goto :goto_1

    .line 819
    :cond_4
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    .line 820
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    .line 822
    :goto_1
    const/high16 p1, 0x40800000    # 4.0f

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 823
    nop

    .line 824
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 825
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 826
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 827
    nop

    .line 828
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 830
    invoke-virtual {p0, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 831
    goto :goto_2

    .line 832
    :cond_5
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 834
    :goto_2
    return-object v2
.end method

.method public static getResumeMessage(Landroid/content/Context;J)Ljava/lang/String;
    .locals 1

    .line 181
    const-string v0, ")?"

    invoke-static {p1, p2}, Lcom/iboupdate/WatchProgressManager;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    .line 183
    :try_start_0
    new-instance p2, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p2, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 184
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

    .line 185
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

    .line 187
    :cond_1
    goto :goto_0

    .line 186
    :catchall_0
    move-exception p0

    .line 188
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

    .line 203
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 204
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Start over"

    return-object p0

    .line 205
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Desde el inicio"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 207
    :cond_1
    goto :goto_0

    .line 206
    :catchall_0
    move-exception p0

    .line 208
    :goto_0
    const-string p0, "Do in\u00edcio"

    return-object p0
.end method

.method public static getResumeTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 172
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 173
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Continue watching"

    return-object p0

    .line 174
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Continuar reproducci\u00f3n"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 176
    :cond_1
    goto :goto_0

    .line 175
    :catchall_0
    move-exception p0

    .line 177
    :goto_0
    const-string p0, "Continuar reprodu\u00e7\u00e3o"

    return-object p0
.end method

.method public static getResumeYesText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 193
    const-string v0, "Continuar"

    :try_start_0
    new-instance v1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 194
    const-string v1, "en"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "Continue"

    return-object p0

    .line 195
    :cond_0
    const-string v1, "es"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 196
    :catchall_0
    move-exception p0

    .line 198
    return-object v0
.end method

.method public static isEpisodeWatched(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 768
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 769
    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 770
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

    .line 125
    const/4 v0, 0x1

    if-eqz p5, :cond_0

    .line 126
    return v0

    .line 128
    :cond_0
    const-wide/16 v1, 0x0

    const/4 p5, 0x0

    cmp-long v3, p2, v1

    if-gtz v3, :cond_1

    .line 129
    return p5

    .line 131
    :cond_1
    const-wide/16 v1, 0x64

    mul-long v1, v1, p0

    div-long/2addr v1, p2

    long-to-int v2, v1

    .line 132
    const/16 v1, 0x5c

    if-lt v2, v1, :cond_2

    .line 133
    return v0

    .line 135
    :cond_2
    sub-long p0, p2, p0

    .line 136
    if-eqz p4, :cond_3

    const-wide/32 v1, 0x124f80

    cmp-long v3, p2, v1

    if-ltz v3, :cond_3

    const-wide/32 v1, 0xafc8

    cmp-long v3, p0, v1

    if-gtz v3, :cond_3

    .line 137
    return v0

    .line 139
    :cond_3
    if-nez p4, :cond_4

    const-wide/32 v1, 0x2bf20

    cmp-long p4, p2, v1

    if-ltz p4, :cond_4

    const-wide/16 p2, 0x3a98

    cmp-long p4, p0, p2

    if-gtz p4, :cond_4

    .line 140
    return v0

    .line 142
    :cond_4
    return p5
.end method

.method public static isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z
    .locals 3

    .line 467
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 468
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 469
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 470
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 471
    :try_start_0
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 472
    if-eqz p0, :cond_1

    .line 473
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 475
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 476
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result p0

    const/16 p1, 0x64

    if-lt p0, p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 475
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 467
    :cond_3
    :goto_0
    return v0
.end method

.method private static movieMediaId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1152
    const-string v0, "movie:"

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1153
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1155
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_1

    .line 1156
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "movie:tmdb:"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1158
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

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

.method private static movieResumeIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Landroid/content/Intent;
    .locals 2

    .line 1194
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/iboupdate/ResumeDeepLinkActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1195
    invoke-static/range {p1 .. p6}, Lcom/iboupdate/WatchProgressManager;->movieResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1196
    const-string p0, "kind"

    const-string v1, "movie"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1197
    const-string p0, "name"

    invoke-static {p1}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1198
    const-string p0, "stream_id"

    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1199
    const-string p0, "tmdb_id"

    invoke-static {p3}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1200
    const-string p0, "category_name"

    invoke-static {p4}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1201
    const-string p0, "ibo_deep_link"

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1202
    const-wide/16 p0, 0x0

    invoke-static {p0, p1, p5, p6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-string p2, "resume_position_ms"

    invoke-virtual {v0, p2, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1203
    return-object v0
.end method

.method private static movieResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 2

    .line 1168
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "iboplayer"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "resume"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1169
    const-string v1, "movie"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1170
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "name"

    invoke-virtual {v0, v1, p0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1171
    invoke-static {p1}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "stream_id"

    invoke-virtual {p0, v0, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1172
    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "tmdb_id"

    invoke-virtual {p0, p2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1173
    invoke-static {p3}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "category_name"

    invoke-virtual {p0, p2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1174
    const-wide/16 p1, 0x0

    invoke-static {p1, p2, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pos"

    invoke-virtual {p0, p2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1175
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1168
    return-object p0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 109
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 110
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onEpisodeStarted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 22

    .line 502
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v8, p4

    move/from16 v11, p5

    if-eqz v9, :cond_4

    if-eqz v10, :cond_4

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 505
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 506
    invoke-static/range {p1 .. p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 509
    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 510
    if-nez v4, :cond_1

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 511
    :cond_1
    const-string v5, "name"

    invoke-virtual {v4, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 512
    const-string v5, "season_pos"

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 513
    const-string v5, "episode_pos"

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 514
    const-string v5, "season_name"

    if-eqz p2, :cond_2

    move-object/from16 v6, p2

    goto :goto_0

    :cond_2
    const-string v6, ""

    :goto_0
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 515
    const-string v5, "episode_title"

    if-eqz p3, :cond_3

    move-object/from16 v6, p3

    goto :goto_1

    :cond_3
    const-string v6, ""

    :goto_1
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 516
    const-string v5, "in_progress"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 517
    const-string v5, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 518
    sget-object v5, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v5, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 519
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 521
    goto :goto_2

    .line 520
    :catchall_0
    move-exception v0

    .line 522
    :goto_2
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 523
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v9, v10, v2, v0, v1}, Lcom/iboupdate/WatchProgressManager;->updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 524
    invoke-static/range {p2 .. p3}, Lcom/iboupdate/WatchProgressManager;->buildEpSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x1

    .line 526
    invoke-static {v10, v8, v11}, Lcom/iboupdate/WatchProgressManager;->seriesMediaId(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v18

    const-wide/16 v6, 0x0

    .line 527
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/WatchProgressManager;->seriesResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIJ)Ljava/lang/String;

    move-result-object v19

    const-wide/16 v20, 0x0

    .line 528
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-wide/from16 v7, v20

    invoke-static/range {v1 .. v8}, Lcom/iboupdate/WatchProgressManager;->seriesResumeIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIJ)Landroid/content/Intent;

    move-result-object v20

    .line 524
    move-object v3, v0

    move-object v4, v12

    move-wide v5, v13

    move-wide v7, v15

    move/from16 v9, v17

    move-object/from16 v10, v18

    move-object/from16 v11, v19

    move-object/from16 v12, v20

    invoke-static/range {v1 .. v12}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    .line 530
    return-void

    .line 522
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    .line 503
    :cond_4
    :goto_3
    return-void
.end method

.method public static onMoviePlayerRelease(Landroid/content/Context;Lcom/google/android/exoplayer2/ExoPlayer;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 20

    .line 320
    move-object/from16 v9, p2

    if-eqz p0, :cond_3

    if-eqz v9, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 323
    :cond_0
    nop

    .line 324
    nop

    .line 325
    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 327
    nop

    .line 328
    :try_start_0
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getCurrentPosition()J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 329
    :try_start_1
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getDuration()J

    move-result-wide v1

    .line 330
    if-nez p4, :cond_1

    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getPlaybackState()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x4

    if-ne v0, v5, :cond_1

    .line 331
    const/4 v0, 0x1

    goto :goto_0

    .line 334
    :cond_1
    move/from16 v0, p4

    :goto_0
    move v8, v0

    move-wide v12, v1

    move-wide v10, v3

    goto :goto_2

    .line 333
    :catchall_0
    move-exception v0

    move-wide/from16 v18, v1

    move-wide v1, v3

    move-wide/from16 v3, v18

    goto :goto_1

    :catchall_1
    move-exception v0

    move-wide v3, v1

    :goto_1
    move/from16 v8, p4

    move-wide v10, v1

    move-wide v12, v3

    goto :goto_2

    .line 325
    :cond_2
    move/from16 v8, p4

    move-wide v10, v1

    move-wide v12, v10

    .line 336
    :goto_2
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-wide v4, v10

    move-wide v6, v12

    invoke-static/range {v1 .. v8}, Lcom/iboupdate/WatchProgressManager;->saveMovieState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 337
    const-string v0, "IBO Player Pro \u2022 Filme"

    sget-object v8, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    const/4 v14, 0x0

    .line 338
    const-string v1, ""

    move-object/from16 v7, p3

    invoke-static {v1, v7, v9}, Lcom/iboupdate/WatchProgressManager;->movieMediaId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v2, ""

    const-string v4, ""

    .line 339
    move-object/from16 v1, p2

    move-wide v5, v10

    invoke-static/range {v1 .. v6}, Lcom/iboupdate/WatchProgressManager;->movieResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v16

    const-string v3, ""

    const-string v5, ""

    .line 340
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v4, p3

    move-wide v6, v10

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/WatchProgressManager;->movieResumeIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v17

    .line 337
    move-object v3, v0

    move-object v4, v8

    move-wide v5, v10

    move-wide v7, v12

    move v9, v14

    move-object v10, v15

    move-object/from16 v11, v16

    move-object/from16 v12, v17

    invoke-static/range {v1 .. v12}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    .line 341
    return-void

    .line 321
    :cond_3
    :goto_3
    return-void
.end method

.method public static onSeriesPlayerRelease(Landroid/content/Context;Lcom/google/android/exoplayer2/ExoPlayer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)V
    .locals 22

    .line 543
    move-object/from16 v14, p2

    if-eqz p0, :cond_3

    if-eqz v14, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 546
    :cond_0
    nop

    .line 547
    nop

    .line 548
    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 550
    nop

    .line 551
    :try_start_0
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getCurrentPosition()J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 552
    :try_start_1
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getDuration()J

    move-result-wide v1

    .line 553
    if-nez p9, :cond_1

    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/Player;->getPlaybackState()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x4

    if-ne v0, v5, :cond_1

    .line 554
    const/4 v0, 0x1

    goto :goto_0

    .line 557
    :cond_1
    move/from16 v0, p9

    :goto_0
    move v13, v0

    move-wide/from16 v17, v1

    move-wide v15, v3

    goto :goto_2

    .line 556
    :catchall_0
    move-exception v0

    move-wide/from16 v20, v1

    move-wide v1, v3

    move-wide/from16 v3, v20

    goto :goto_1

    :catchall_1
    move-exception v0

    move-wide v3, v1

    :goto_1
    move/from16 v13, p9

    move-wide v15, v1

    move-wide/from16 v17, v3

    goto :goto_2

    .line 548
    :cond_2
    move/from16 v13, p9

    move-wide v15, v1

    move-wide/from16 v17, v15

    .line 559
    :goto_2
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-wide v9, v15

    move-wide/from16 v11, v17

    invoke-static/range {v1 .. v13}, Lcom/iboupdate/WatchProgressManager;->saveEpisodeState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJZ)V

    .line 561
    invoke-static/range {p3 .. p4}, Lcom/iboupdate/WatchProgressManager;->buildEpSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 563
    move/from16 v8, p6

    move/from16 v11, p7

    invoke-static {v14, v8, v11}, Lcom/iboupdate/WatchProgressManager;->seriesMediaId(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v12

    .line 564
    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p6

    move/from16 v5, p7

    move-wide v6, v15

    invoke-static/range {v1 .. v7}, Lcom/iboupdate/WatchProgressManager;->seriesResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIJ)Ljava/lang/String;

    move-result-object v13

    .line 565
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p6

    move/from16 v6, p7

    move-wide v7, v15

    invoke-static/range {v1 .. v8}, Lcom/iboupdate/WatchProgressManager;->seriesResumeIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIJ)Landroid/content/Intent;

    move-result-object v19

    .line 561
    move-object v3, v0

    move-object v4, v9

    move-wide v5, v15

    move-wide/from16 v7, v17

    move v9, v10

    move-object v10, v12

    move-object v11, v13

    move-object/from16 v12, v19

    invoke-static/range {v1 .. v12}, Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    .line 567
    return-void

    .line 544
    :cond_3
    :goto_3
    return-void
.end method

.method private static persist(Landroid/content/Context;)V
    .locals 2

    .line 93
    if-nez p0, :cond_0

    .line 94
    return-void

    .line 97
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "ibo_watch_progress_v1"

    .line 98
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 99
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "movies_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 100
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "episodes_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 101
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "series_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 102
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 103
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    goto :goto_0

    .line 104
    :catchall_0
    move-exception p0

    .line 106
    :goto_0
    return-void
.end method

.method private static declared-synchronized publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
    .locals 15

    move-object/from16 v0, p3

    move-object/from16 v1, p11

    const-class v10, Lcom/iboupdate/WatchProgressManager;

    monitor-enter v10

    .line 1048
    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 1049
    :cond_0
    nop

    .line 1051
    :try_start_1
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    const/4 v3, 0x3

    if-nez v2, :cond_1

    .line 1052
    new-instance v2, Landroid/media/session/MediaSession;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "IboPlayerProSession"

    invoke-direct {v2, v4, v5}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v2, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    .line 1053
    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession;->setFlags(I)V

    .line 1056
    :cond_1
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Landroid/media/session/MediaSession;->setActive(Z)V

    .line 1057
    if-eqz v1, :cond_3

    .line 1061
    const/high16 v2, 0x34000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1064
    nop

    .line 1065
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    const/4 v5, 0x0

    if-lt v2, v4, :cond_2

    const/high16 v2, 0x4000000

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    const/high16 v4, 0x8000000

    or-int/2addr v2, v4

    .line 1066
    nop

    .line 1067
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 1066
    invoke-static {v4, v5, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 1068
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {v2, v1}, Landroid/media/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    .line 1071
    :cond_3
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 1072
    if-eqz p2, :cond_4

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 1073
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_4
    const-string v1, "IBO Player Pro"

    :goto_1
    move-object v12, v1

    .line 1075
    new-instance v1, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v1}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    .line 1076
    const-wide/16 v4, 0x207

    invoke-virtual {v1, v4, v5}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v1

    .line 1080
    if-eqz p8, :cond_5

    goto :goto_2

    :cond_5
    const/4 v3, 0x2

    .line 1081
    :goto_2
    const-wide/16 v4, 0x0

    move-wide/from16 v6, p4

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    if-eqz p8, :cond_6

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    .line 1080
    :goto_3
    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object v1

    .line 1082
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 1084
    const/4 v13, 0x0

    if-eqz v0, :cond_7

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    move-object v6, v1

    goto :goto_4

    :cond_7
    move-object v6, v13

    .line 1085
    :goto_4
    move-object v1, v11

    move-object v2, v12

    move-wide/from16 v3, p6

    move-object/from16 v5, p3

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    invoke-static/range {v1 .. v8}, Lcom/iboupdate/WatchProgressManager;->updateSessionMetadata(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V

    .line 1087
    if-eqz v0, :cond_9

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    .line 1088
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 1089
    sput-object v0, Lcom/iboupdate/WatchProgressManager;->sLastArtUrl:Ljava/lang/String;

    .line 1090
    sput-object v13, Lcom/iboupdate/WatchProgressManager;->sLastArtBmp:Landroid/graphics/Bitmap;

    .line 1091
    sget v1, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    add-int/lit8 v3, v1, 0x1

    sput v3, Lcom/iboupdate/WatchProgressManager;->sArtGen:I

    .line 1092
    new-instance v13, Ljava/lang/Thread;

    new-instance v14, Lcom/iboupdate/WatchProgressManager$5;

    move-object v1, v14

    move-object/from16 v2, p3

    move-object v4, v11

    move-object v5, v12

    move-wide/from16 v6, p6

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    invoke-direct/range {v1 .. v9}, Lcom/iboupdate/WatchProgressManager$5;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    const-string v0, "ibo-media-art"

    invoke-direct {v13, v14, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1103
    invoke-virtual {v13}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1106
    :cond_9
    goto :goto_5

    .line 1105
    :catchall_0
    move-exception v0

    .line 1107
    :goto_5
    monitor-exit v10

    return-void

    .line 1047
    :catchall_1
    move-exception v0

    monitor-exit v10

    throw v0

    .line 1048
    :cond_a
    :goto_6
    monitor-exit v10

    return-void
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1148
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static saveEpisodeState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJZ)V
    .locals 20

    .line 581
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p6

    move/from16 v3, p7

    if-eqz v1, :cond_16

    if-eqz v2, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_13

    .line 584
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 585
    const/4 v8, 0x0

    move-wide/from16 v4, p8

    move-wide/from16 v6, p10

    move/from16 v9, p12

    invoke-static/range {v4 .. v9}, Lcom/iboupdate/WatchProgressManager;->isFinished(JJZZ)Z

    move-result v4

    .line 587
    if-nez v4, :cond_1

    const-wide/16 v5, 0x1388

    cmp-long v7, p8, v5

    if-gez v7, :cond_1

    .line 589
    move-object/from16 p7, p0

    move-object/from16 p8, p1

    move-object/from16 p9, p2

    move-object/from16 p10, p3

    move/from16 p11, p5

    move/from16 p12, p6

    invoke-static/range {p7 .. p12}, Lcom/iboupdate/WatchProgressManager;->onEpisodeStarted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 590
    return-void

    .line 593
    :cond_1
    invoke-static/range {p1 .. p3}, Lcom/iboupdate/WatchProgressManager;->epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 594
    if-eqz p4, :cond_2

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    .line 595
    invoke-static/range {p4 .. p4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 596
    :cond_2
    invoke-static/range {p1 .. p3}, Lcom/iboupdate/WatchProgressManager;->epLegacyKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 597
    :goto_0
    if-eqz p4, :cond_3

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3

    .line 598
    move-object/from16 v7, p4

    goto :goto_4

    .line 599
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

    .line 600
    if-eqz p2, :cond_5

    move-object/from16 v8, p2

    goto :goto_2

    :cond_5
    const-string v8, ""

    :goto_2
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 601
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

    .line 606
    :goto_4
    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v4, :cond_7

    .line 607
    nop

    .line 608
    nop

    .line 609
    const/16 v12, 0x64

    move-wide v12, v8

    const/16 v14, 0x64

    const/4 v15, 0x1

    goto :goto_7

    .line 611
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

    .line 612
    :goto_5
    if-ge v13, v11, :cond_9

    const/4 v13, 0x1

    .line 613
    :cond_9
    const/16 v12, 0x63

    if-le v13, v12, :cond_a

    goto :goto_6

    :cond_a
    move v12, v13

    .line 614
    :goto_6
    nop

    .line 615
    nop

    .line 616
    move v14, v12

    const/4 v15, 0x0

    move-wide/from16 v12, p8

    .line 619
    :goto_7
    move/from16 v8, p5

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 620
    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 621
    nop

    .line 622
    nop

    .line 623
    nop

    .line 625
    if-eqz v4, :cond_b

    if-lez v3, :cond_b

    add-int/2addr v0, v11

    if-ge v0, v3, :cond_b

    .line 626
    nop

    .line 627
    nop

    .line 628
    nop

    .line 629
    move v9, v0

    const/4 v0, 0x0

    const/4 v4, 0x0

    const-wide/16 v10, 0x0

    goto :goto_8

    .line 632
    :cond_b
    move-wide v10, v12

    move v0, v14

    :goto_8
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 634
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 635
    move/from16 p5, v4

    const-string v4, "key"

    invoke-virtual {v1, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 636
    const-string v4, "series"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 637
    const-string v4, "season"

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
    invoke-virtual {v1, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 638
    const-string v4, "title"

    if-eqz p3, :cond_d

    move-object/from16 v7, p3

    goto :goto_a

    :cond_d
    const-string v7, ""

    :goto_a
    invoke-virtual {v1, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 639
    const-string v4, "pos"

    invoke-virtual {v1, v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 640
    const-string v4, "dur"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-wide/16 v16, 0x0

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
    invoke-virtual {v1, v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 641
    const-string v4, "pro"

    invoke-virtual {v1, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 642
    const-string v4, "watched"

    invoke-virtual {v1, v4, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 643
    const-string v4, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v1, v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 644
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 645
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 646
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v4, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 649
    :cond_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 650
    const-string v4, "name"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 651
    const-string v4, "season_pos"

    invoke-virtual {v1, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 652
    const-string v4, "episode_pos"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 653
    const-string v4, "season_name"

    if-eqz p2, :cond_10

    move-object/from16 v5, p2

    goto :goto_c

    :cond_10
    const-string v5, ""

    :goto_c
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 654
    const-string v4, "episode_title"

    if-eqz p3, :cond_11

    move-object/from16 v5, p3

    goto :goto_d

    :cond_11
    const-string v5, ""

    :goto_d
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 655
    const-string v4, "pos"

    invoke-virtual {v1, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 656
    const-string v4, "pro"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 657
    const-string v0, "in_progress"

    const/4 v4, 0x1

    invoke-virtual {v1, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 658
    const-string v0, "watched"

    move/from16 v4, p5

    invoke-virtual {v1, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 659
    const-string v0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 660
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-static/range {p1 .. p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 661
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 663
    goto :goto_f

    .line 662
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

    .line 664
    :goto_f
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 668
    :try_start_4
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    move-object/from16 v1, p0

    :try_start_5
    invoke-direct {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 669
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceSeriesResumeModel()Ljava/util/List;

    move-result-object v3

    .line 670
    if-nez v3, :cond_12

    .line 671
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 673
    :cond_12
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 674
    :goto_10
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    .line 675
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/ResumeModel;

    .line 676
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

    .line 677
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_11

    .line 676
    :cond_13
    move-object/from16 v7, v19

    .line 679
    :cond_14
    :goto_11
    move-object/from16 v19, v7

    goto :goto_10

    .line 680
    :cond_15
    move-object/from16 v7, v19

    new-instance v4, Lcom/flextv/livestore/models/ResumeModel;

    invoke-direct {v4}, Lcom/flextv/livestore/models/ResumeModel;-><init>()V

    .line 681
    invoke-virtual {v4, v7}, Lcom/flextv/livestore/models/ResumeModel;->setName(Ljava/lang/String;)V

    .line 682
    move-wide/from16 v5, p8

    invoke-virtual {v4, v5, v6}, Lcom/flextv/livestore/models/ResumeModel;->setLast_position(J)V

    .line 683
    invoke-virtual {v4, v14}, Lcom/flextv/livestore/models/ResumeModel;->setPro(I)V

    .line 684
    const/4 v5, 0x0

    invoke-interface {v3, v5, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 685
    invoke-virtual {v0, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceSeriesResumeModel(Ljava/util/List;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 687
    goto :goto_12

    .line 686
    :catchall_3
    move-exception v0

    goto :goto_12

    :catchall_4
    move-exception v0

    move-object/from16 v1, p0

    .line 689
    :goto_12
    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v8, v9}, Lcom/iboupdate/WatchProgressManager;->updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 690
    return-void

    .line 664
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    throw v0

    .line 582
    :cond_16
    :goto_13
    return-void
.end method

.method public static saveMovieState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .locals 17

    .line 350
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    if-eqz v1, :cond_a

    if-eqz v3, :cond_a

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 353
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 354
    invoke-static/range {p1 .. p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 355
    if-nez p2, :cond_1

    const-string v2, ""

    move-object v10, v2

    goto :goto_0

    :cond_1
    move-object/from16 v10, p2

    .line 356
    :goto_0
    const/4 v8, 0x1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move/from16 v9, p7

    invoke-static/range {v4 .. v9}, Lcom/iboupdate/WatchProgressManager;->isFinished(JJZZ)Z

    move-result v11

    .line 358
    if-nez v11, :cond_2

    const-wide/16 v4, 0x1388

    cmp-long v2, p3, v4

    if-gez v2, :cond_2

    .line 360
    return-void

    .line 368
    :cond_2
    const/4 v12, 0x0

    const/4 v2, 0x1

    const-wide/16 v4, 0x0

    if-eqz v11, :cond_3

    .line 369
    nop

    .line 370
    nop

    .line 371
    nop

    .line 372
    const/16 v6, 0x64

    move-wide v7, v4

    const/4 v6, 0x0

    const/16 v9, 0x64

    goto :goto_2

    .line 374
    :cond_3
    cmp-long v6, p5, v4

    if-lez v6, :cond_4

    const-wide/16 v6, 0x64

    mul-long v6, v6, p3

    div-long v6, v6, p5

    long-to-int v7, v6

    goto :goto_1

    :cond_4
    const/4 v7, 0x5

    .line 375
    :goto_1
    if-ge v7, v2, :cond_5

    const/4 v7, 0x1

    .line 376
    :cond_5
    const/16 v6, 0x63

    if-le v7, v6, :cond_6

    const/16 v7, 0x63

    .line 377
    :cond_6
    nop

    .line 378
    nop

    .line 379
    nop

    .line 380
    move v9, v7

    const/4 v2, 0x0

    const/4 v6, 0x1

    move-wide/from16 v7, p3

    .line 383
    :goto_2
    sget-object v13, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v13

    .line 385
    :try_start_0
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 386
    const-string v15, "name"

    invoke-virtual {v14, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 387
    const-string v15, "tmdb"

    invoke-virtual {v14, v15, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 388
    const-string v15, "pos"

    invoke-virtual {v14, v15, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 389
    const-string v15, "dur"

    cmp-long v16, p5, v4

    if-lez v16, :cond_7

    move-wide/from16 v4, p5

    :cond_7
    invoke-virtual {v14, v15, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 390
    const-string v4, "pro"

    invoke-virtual {v14, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 391
    const-string v4, "watched"

    invoke-virtual {v14, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 392
    const-string v2, "in_progress"

    invoke-virtual {v14, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 393
    const-string v2, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v14, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 394
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 395
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 397
    goto :goto_3

    .line 396
    :catchall_0
    move-exception v0

    .line 398
    :goto_3
    :try_start_1
    monitor-exit v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 401
    :try_start_2
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v2

    .line 402
    if-eqz v2, :cond_8

    .line 403
    new-instance v0, Lcom/iboupdate/WatchProgressManager$3;

    invoke-direct {v0, v1}, Lcom/iboupdate/WatchProgressManager$3;-><init>(Landroid/content/Context;)V

    move-object/from16 v3, p1

    move-object v4, v10

    move v5, v6

    move-wide v6, v7

    move v8, v9

    move-object v9, v0

    invoke-virtual/range {v2 .. v9}, Lcom/flextv/livestore/helper/RealmController;->addPositionToMovies(Ljava/lang/String;Ljava/lang/String;ZJILcom/flextv/livestore/helper/RealmChangeItemListener;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 419
    :cond_8
    goto :goto_4

    .line 418
    :catchall_1
    move-exception v0

    .line 421
    :goto_4
    if-eqz v11, :cond_9

    if-eqz p7, :cond_9

    .line 423
    :try_start_3
    const-string v0, "Filme marcado como assistido \u2713"

    invoke-static {v1, v0, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 425
    goto :goto_5

    .line 424
    :catchall_2
    move-exception v0

    .line 427
    :cond_9
    :goto_5
    return-void

    .line 398
    :catchall_3
    move-exception v0

    :try_start_4
    monitor-exit v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    throw v0

    .line 351
    :cond_a
    :goto_6
    return-void
.end method

.method private static seriesMediaId(Ljava/lang/String;II)Ljava/lang/String;
    .locals 2

    .line 1162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "series:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "|s"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1163
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|e"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1162
    return-object p0
.end method

.method private static seriesResumeIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIJ)Landroid/content/Intent;
    .locals 2

    .line 1209
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/iboupdate/ResumeDeepLinkActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1210
    invoke-static/range {p1 .. p7}, Lcom/iboupdate/WatchProgressManager;->seriesResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIJ)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1212
    const-string p0, "kind"

    const-string v1, "series"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1213
    const-string p0, "series_name"

    invoke-static {p1}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1214
    const-string p0, "season_name"

    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1215
    const-string p0, "episode_title"

    invoke-static {p3}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1216
    const/4 p0, 0x0

    invoke-static {p0, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    const-string p2, "season_pos"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1217
    const-string p1, "position"

    invoke-static {p0, p5}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1218
    const-string p0, "ibo_deep_link"

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1219
    const-wide/16 p0, 0x0

    invoke-static {p0, p1, p6, p7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-string p2, "resume_position_ms"

    invoke-virtual {v0, p2, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1220
    return-object v0
.end method

.method private static seriesResumeUri(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIJ)Ljava/lang/String;
    .locals 2

    .line 1181
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "iboplayer"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "resume"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1182
    const-string v1, "series"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 1183
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "series_name"

    invoke-virtual {v0, v1, p0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1184
    invoke-static {p1}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "season_name"

    invoke-virtual {p0, v0, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1185
    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "episode_title"

    invoke-virtual {p0, p2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1186
    const/4 p1, 0x0

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "season_pos"

    invoke-virtual {p0, p3, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1187
    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "episode_pos"

    invoke-virtual {p0, p2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1188
    const-wide/16 p1, 0x0

    invoke-static {p1, p2, p5, p6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pos"

    invoke-virtual {p0, p2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    .line 1189
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1181
    return-object p0
.end method

.method private static stylePill(Landroid/widget/TextView;ILjava/lang/String;)V
    .locals 3

    .line 838
    if-nez p0, :cond_0

    return-void

    .line 839
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->density(Landroid/content/Context;)F

    move-result v0

    .line 840
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 841
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 842
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 843
    const/high16 p1, 0x40c00000    # 6.0f

    mul-float p1, p1, v0

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 844
    const/high16 p1, 0x3f800000    # 1.0f

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v0, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v1, p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 845
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 846
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 847
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 848
    invoke-virtual {p0}, Landroid/widget/TextView;->bringToFront()V

    .line 849
    return-void
.end method

.method public static syncRealmProgress(Landroid/content/Context;Z)V
    .locals 18

    .line 245
    if-nez p0, :cond_0

    return-void

    .line 246
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 248
    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v0

    .line 249
    if-nez v0, :cond_1

    return-void

    .line 250
    :cond_1
    const/4 v9, 0x0

    if-eqz p1, :cond_d

    .line 251
    sget-object v10, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 252
    :try_start_1
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v11

    .line 253
    if-nez v11, :cond_2

    monitor-exit v10

    return-void

    .line 254
    :cond_2
    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 255
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 256
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 257
    if-nez v1, :cond_3

    goto :goto_0

    .line 258
    :cond_3
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 259
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    .line 260
    :cond_4
    const-string v3, "in_progress"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 261
    const-string v3, "watched"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 262
    const-string v5, "pos"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 263
    const-string v5, "pro"

    invoke-virtual {v1, v5, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 264
    const-string v8, "tmdb"

    const-string v14, ""

    invoke-virtual {v1, v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 265
    invoke-virtual {v0, v2}, Lcom/flextv/livestore/helper/RealmController;->getMovieByName(Ljava/lang/String;)Lcom/flextv/livestore/models/MovieModel;

    move-result-object v1

    .line 266
    if-eqz v1, :cond_b

    .line 267
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->isIs_recent()Z

    move-result v14

    const/16 v15, 0x64

    if-ne v14, v4, :cond_8

    if-eqz v4, :cond_5

    .line 268
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getTime()J

    move-result-wide v16

    cmp-long v14, v16, v12

    if-nez v14, :cond_8

    :cond_5
    if-eqz v3, :cond_6

    .line 269
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result v14

    if-ne v14, v15, :cond_8

    :cond_6
    if-eqz v4, :cond_7

    .line 270
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result v1

    if-eq v1, v5, :cond_7

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    goto :goto_2

    :cond_8
    :goto_1
    const/4 v1, 0x1

    .line 271
    :goto_2
    if-eqz v1, :cond_b

    .line 272
    if-eqz v4, :cond_9

    move-wide v6, v12

    :cond_9
    if-eqz v3, :cond_a

    goto :goto_3

    :cond_a
    move v15, v5

    :goto_3
    new-instance v12, Lcom/iboupdate/WatchProgressManager$1;

    invoke-direct {v12}, Lcom/iboupdate/WatchProgressManager$1;-><init>()V

    move-object v1, v0

    move-object v3, v8

    move-wide v5, v6

    move v7, v15

    move-object v8, v12

    invoke-virtual/range {v1 .. v8}, Lcom/flextv/livestore/helper/RealmController;->addPositionToMovies(Ljava/lang/String;Ljava/lang/String;ZJILcom/flextv/livestore/helper/RealmChangeItemListener;)V

    .line 280
    :cond_b
    goto/16 :goto_0

    .line 281
    :cond_c
    monitor-exit v10

    goto :goto_5

    :catchall_0
    move-exception v0

    monitor-exit v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0

    .line 283
    :cond_d
    sget-object v7, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 284
    :try_start_3
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    .line 285
    if-nez v8, :cond_e

    monitor-exit v7

    return-void

    .line 286
    :cond_e
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 287
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 288
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 289
    if-nez v1, :cond_f

    goto :goto_4

    .line 290
    :cond_f
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 291
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_10

    goto :goto_4

    .line 292
    :cond_10
    const-string v3, "in_progress"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 293
    const-string v4, "season_pos"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 294
    const-string v5, "episode_pos"

    invoke-virtual {v1, v5, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 295
    invoke-virtual {v0, v2}, Lcom/flextv/livestore/helper/RealmController;->getSeriesByName(Ljava/lang/String;)Lcom/flextv/livestore/models/SeriesModel;

    move-result-object v1

    .line 296
    if-eqz v1, :cond_12

    .line 297
    invoke-virtual {v1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v6

    if-ne v6, v3, :cond_11

    invoke-virtual {v1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v6

    if-ne v6, v4, :cond_11

    invoke-virtual {v1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result v1

    if-eq v1, v5, :cond_12

    .line 298
    :cond_11
    new-instance v6, Lcom/iboupdate/WatchProgressManager$2;

    invoke-direct {v6}, Lcom/iboupdate/WatchProgressManager$2;-><init>()V

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Lcom/flextv/livestore/helper/RealmController;->addToRecentSeries(Ljava/lang/String;ZIILcom/flextv/livestore/helper/RealmChangeItemListener;)V

    .line 305
    :cond_12
    goto :goto_4

    .line 306
    :cond_13
    monitor-exit v7

    .line 309
    :goto_5
    goto :goto_6

    .line 306
    :catchall_1
    move-exception v0

    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 308
    :catchall_2
    move-exception v0

    .line 310
    :goto_6
    return-void
.end method

.method private static updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V
    .locals 6

    .line 695
    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v0

    .line 696
    if-eqz v0, :cond_0

    .line 697
    new-instance v5, Lcom/iboupdate/WatchProgressManager$4;

    invoke-direct {v5, p0}, Lcom/iboupdate/WatchProgressManager$4;-><init>(Landroid/content/Context;)V

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/flextv/livestore/helper/RealmController;->addToRecentSeries(Ljava/lang/String;ZIILcom/flextv/livestore/helper/RealmChangeItemListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 713
    :cond_0
    goto :goto_0

    .line 712
    :catchall_0
    move-exception p0

    .line 714
    :goto_0
    return-void
.end method

.method private static updateSessionMetadata(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1112
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    if-nez v0, :cond_0

    return-void

    .line 1114
    :cond_0
    :try_start_0
    new-instance v0, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v0}, Landroid/media/MediaMetadata$Builder;-><init>()V

    const-string v1, "android.media.metadata.TITLE"

    .line 1115
    invoke-virtual {v0, v1, p0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    .line 1116
    invoke-virtual {v0, v1, p0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    const-string v0, "android.media.metadata.ARTIST"

    .line 1117
    invoke-virtual {p0, v0, p1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    .line 1118
    invoke-virtual {p0, v0, p1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    .line 1119
    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-lez p1, :cond_1

    .line 1120
    const-string p1, "android.media.metadata.DURATION"

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaMetadata$Builder;->putLong(Ljava/lang/String;J)Landroid/media/MediaMetadata$Builder;

    .line 1122
    :cond_1
    if-eqz p6, :cond_2

    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2

    .line 1123
    const-string p1, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p0, p1, p6}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 1125
    :cond_2
    if-eqz p7, :cond_3

    invoke-virtual {p7}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    .line 1126
    const-string p1, "android.media.metadata.MEDIA_URI"

    invoke-virtual {p0, p1, p7}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 1128
    :cond_3
    if-eqz p4, :cond_4

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_4

    .line 1129
    const-string p1, "android.media.metadata.ART_URI"

    invoke-virtual {p0, p1, p4}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 1130
    const-string p1, "android.media.metadata.ALBUM_ART_URI"

    invoke-virtual {p0, p1, p4}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 1132
    :cond_4
    if-eqz p5, :cond_5

    .line 1133
    const-string p1, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, p1, p5}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    .line 1134
    const-string p1, "android.media.metadata.ART"

    invoke-virtual {p0, p1, p5}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    .line 1136
    :cond_5
    sget-object p1, Lcom/iboupdate/WatchProgressManager;->sMediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {p0}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1138
    goto :goto_0

    .line 1137
    :catchall_0
    move-exception p0

    .line 1139
    :goto_0
    return-void
.end method
