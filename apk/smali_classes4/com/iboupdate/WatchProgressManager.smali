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

.field private static sEpisodes:Lorg/json/JSONObject;

.field private static sLoaded:Z

.field private static sMovies:Lorg/json/JSONObject;

.field private static sSeries:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    .line 49
    const/4 v0, 0x0

    sput-boolean v0, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    .line 50
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 51
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 52
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decorateEpisodeRow(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 5

    .line 879
    if-nez p0, :cond_0

    return-void

    .line 881
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p5

    .line 882
    const/4 v0, 0x0

    invoke-static {p5, p1, p2, p3, v0}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 883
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

    .line 884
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

    .line 885
    :goto_1
    const-wide/16 v2, 0x0

    if-eqz p1, :cond_4

    const-string v4, "pos"

    invoke-virtual {p1, v4, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 887
    :cond_4
    const-string p1, "ibo_ep_badge"

    const v4, 0x7f0b01dd

    invoke-static {p0, p1, v4, p2}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 888
    if-eqz p5, :cond_5

    .line 889
    const-string p1, "\u2713 Assistido"

    const p2, -0x19ef467f

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 890
    if-eqz p4, :cond_a

    .line 891
    invoke-virtual {p4, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 892
    invoke-virtual {p4, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 893
    nop

    .line 894
    const p0, -0xef467f

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 897
    :cond_5
    if-lez v1, :cond_8

    .line 898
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

    .line 899
    const p2, -0x1923ebdc

    invoke-static {p0, p2, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 900
    if-eqz p4, :cond_7

    .line 901
    invoke-virtual {p4, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 902
    invoke-virtual {p4, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 903
    nop

    .line 904
    const p0, -0x23ebdc

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 907
    :cond_7
    goto :goto_3

    .line 908
    :cond_8
    const/16 p1, 0x8

    if-eqz p0, :cond_9

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 909
    :cond_9
    if-eqz p4, :cond_a

    invoke-virtual {p4, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 912
    :cond_a
    :goto_3
    goto :goto_4

    .line 911
    :catch_0
    move-exception p0

    .line 913
    :goto_4
    return-void
.end method

.method public static decorateMovieCard(Landroid/view/View;Lcom/flextv/livestore/models/MovieModel;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 3

    .line 809
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 811
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 812
    invoke-static {p3, p1}, Lcom/iboupdate/WatchProgressManager;->isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z

    move-result v0

    .line 813
    invoke-static {p3, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I

    move-result p1

    .line 815
    const-string p3, "ibo_watch_badge"

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, p3, v2, v1}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 816
    if-eqz v0, :cond_1

    .line 817
    const-string p1, "\u2713 Assistido"

    const p3, -0x19ef467f

    invoke-static {p0, p3, p1}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    .line 818
    if-eqz p2, :cond_4

    .line 819
    const/16 p0, 0x64

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 820
    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 821
    nop

    .line 822
    const p0, -0xef467f

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 825
    :cond_1
    if-lez p1, :cond_2

    .line 826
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

    .line 827
    if-eqz p2, :cond_4

    .line 828
    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 829
    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 830
    nop

    .line 831
    const p0, -0x23ebdc

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 835
    :cond_2
    const/16 p1, 0x8

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 836
    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 839
    :cond_4
    :goto_0
    goto :goto_1

    .line 838
    :catch_0
    move-exception p0

    .line 840
    :goto_1
    return-void

    .line 809
    :cond_5
    :goto_2
    return-void
.end method

.method public static decorateMovieInfo(Landroid/app/Activity;Lcom/flextv/livestore/models/MovieModel;Landroid/widget/TextView;)V
    .locals 6

    .line 916
    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 918
    :cond_0
    const v0, 0x1020002

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 919
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_1

    .line 920
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    .line 921
    :goto_0
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z

    move-result v1

    .line 922
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieResumePosition(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)J

    move-result-wide v3

    .line 923
    invoke-static {p0, p1}, Lcom/iboupdate/WatchProgressManager;->getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I

    move-result p0

    .line 925
    if-eqz v0, :cond_2

    const-string p1, "ibo_info_badge"

    const v2, 0x7f0b01dd

    const/4 v5, 0x1

    invoke-static {v0, p1, v2, v5}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    .line 926
    :cond_2
    if-eqz v1, :cond_4

    .line 927
    if-eqz p2, :cond_3

    const-string p0, "Assistir novamente"

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 928
    :cond_3
    const-string p0, "\u2713 Assistido"

    const p1, -0x19ef467f

    invoke-static {v2, p1, p0}, Lcom/iboupdate/WatchProgressManager;->stylePill(Landroid/widget/TextView;ILjava/lang/String;)V

    goto :goto_1

    .line 929
    :cond_4
    const-wide/16 v0, 0x1388

    cmp-long p1, v3, v0

    if-ltz p1, :cond_6

    .line 930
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

    .line 931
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

    .line 933
    :cond_6
    if-eqz v2, :cond_7

    const/16 p0, 0x8

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 936
    :cond_7
    :goto_1
    goto :goto_2

    .line 935
    :catch_0
    move-exception p0

    .line 937
    :goto_2
    return-void

    .line 916
    :cond_8
    :goto_3
    return-void
.end method

.method public static decorateSeriesCard(Landroid/view/View;Lcom/flextv/livestore/models/SeriesModel;Landroid/widget/TextView;)V
    .locals 4

    .line 843
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 845
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 846
    invoke-static {p2}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 847
    nop

    .line 848
    sget-object p2, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 849
    :try_start_1
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 850
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 851
    :try_start_2
    const-string p2, "ibo_watch_badge"

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, p2, v2, v1}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p0

    .line 852
    const p2, -0x19f15a17

    if-eqz v0, :cond_2

    const-string v3, "in_progress"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 853
    const-string p1, "season_pos"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, v1

    .line 854
    const-string v3, "episode_pos"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    add-int/2addr v3, v1

    .line 855
    const-string v1, "watched"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 856
    if-eqz v0, :cond_1

    .line 857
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

    .line 859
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

    .line 861
    :goto_0
    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 862
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v0

    add-int/2addr v0, v1

    .line 863
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result p1

    add-int/2addr p1, v1

    .line 864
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

    .line 865
    goto :goto_1

    .line 866
    :cond_3
    if-eqz p0, :cond_4

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 869
    :cond_4
    :goto_1
    goto :goto_2

    .line 850
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 868
    :catch_0
    move-exception p0

    .line 870
    :goto_2
    return-void

    .line 843
    :cond_5
    :goto_3
    return-void
.end method

.method public static decorateSeriesInfo(Landroid/app/Activity;Lcom/flextv/livestore/models/SeriesModel;Landroid/widget/TextView;)V
    .locals 7

    .line 940
    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 942
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 943
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 944
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 945
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v1

    .line 946
    :goto_0
    nop

    .line 947
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 948
    :try_start_1
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 949
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 950
    const/4 v0, 0x1

    if-eqz p0, :cond_2

    :try_start_2
    const-string v1, "ibo_info_badge"

    const v4, 0x7f0b01dd

    invoke-static {p0, v1, v4, v0}, Lcom/iboupdate/WatchProgressManager;->getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    .line 951
    :cond_2
    const p0, -0x19f15a17

    if-eqz v3, :cond_7

    const-string v4, "in_progress"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 952
    const-string p1, "season_pos"

    invoke-virtual {v3, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr p1, v0

    .line 953
    const-string v4, "episode_pos"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v0

    .line 954
    const-string v0, "pos"

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v0, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 955
    const-string v0, "watched"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 956
    if-eqz v0, :cond_4

    .line 957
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

    .line 958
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

    .line 960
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

    .line 961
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

    .line 962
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

    .line 964
    :goto_2
    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 965
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v2

    add-int/2addr v2, v0

    .line 966
    invoke-virtual {p1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result p1

    add-int/2addr p1, v0

    .line 967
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

    .line 968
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

    .line 969
    goto :goto_3

    .line 970
    :cond_9
    if-eqz v1, :cond_a

    const/16 p0, 0x8

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 973
    :cond_a
    :goto_3
    goto :goto_4

    .line 949
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 972
    :catch_0
    move-exception p0

    .line 974
    :goto_4
    return-void

    .line 940
    :cond_b
    :goto_5
    return-void
.end method

.method private static density(Landroid/content/Context;)F
    .locals 2

    .line 735
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 736
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 738
    :cond_0
    goto :goto_0

    .line 737
    :catch_0
    move-exception p0

    .line 739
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

    .line 202
    if-nez p1, :cond_0

    .line 203
    return-void

    .line 206
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->getContinueCategoryTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 207
    nop

    .line 208
    nop

    .line 209
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "resume_id"

    if-ge v2, v3, :cond_2

    .line 210
    :try_start_1
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flextv/livestore/models/CategoryModel;

    .line 211
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/flextv/livestore/models/CategoryModel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 212
    nop

    .line 213
    nop

    .line 214
    goto :goto_1

    .line 209
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 217
    :goto_1
    if-eqz v3, :cond_3

    .line 218
    invoke-virtual {v3, v0}, Lcom/flextv/livestore/models/CategoryModel;->setName(Ljava/lang/String;)V

    .line 219
    if-lez v2, :cond_4

    .line 220
    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 221
    invoke-interface {p1, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_2

    .line 224
    :cond_3
    new-instance v2, Lcom/flextv/livestore/models/CategoryModel;

    invoke-direct {v2, v4, v0}, Lcom/flextv/livestore/models/CategoryModel;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 227
    :cond_4
    :goto_2
    invoke-static {p0, p2}, Lcom/iboupdate/WatchProgressManager;->syncRealmProgress(Landroid/content/Context;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 229
    goto :goto_3

    .line 228
    :catch_0
    move-exception p0

    .line 230
    :goto_3
    return-void
.end method

.method private static ensureLoaded(Landroid/content/Context;)V
    .locals 6

    .line 55
    sget-boolean v0, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    if-nez v0, :cond_5

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 58
    :cond_0
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-boolean v1, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    if-eqz v1, :cond_1

    .line 60
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 63
    :cond_1
    const/4 v1, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v2, "ibo_watch_progress_v1"

    .line 64
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 65
    const-string v2, "movies_json"

    const-string v3, "{}"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 66
    const-string v3, "episodes_json"

    const-string v4, "{}"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 67
    const-string v4, "series_json"

    const-string v5, "{}"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 68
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

    .line 69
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

    .line 70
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
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    goto :goto_3

    .line 71
    :catch_0
    move-exception p0

    .line 72
    :try_start_2
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 73
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 74
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 76
    :goto_3
    sput-boolean v1, Lcom/iboupdate/WatchProgressManager;->sLoaded:Z

    .line 77
    monitor-exit v0

    .line 78
    return-void

    .line 77
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 56
    :cond_5
    :goto_4
    return-void
.end method

.method private static epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 102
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

    .line 106
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    .line 107
    :cond_0
    if-nez p1, :cond_1

    move-object p1, v0

    .line 108
    :cond_1
    if-nez p2, :cond_2

    move-object p2, v0

    .line 109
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

.method private static findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 675
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 676
    sget-object p0, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 677
    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/iboupdate/WatchProgressManager;->epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 678
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 679
    if-eqz v0, :cond_0

    monitor-exit p0

    return-object v0

    .line 680
    :cond_0
    if-eqz p4, :cond_1

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 681
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-static {p4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p4

    .line 682
    if-eqz p4, :cond_1

    monitor-exit p0

    return-object p4

    .line 684
    :cond_1
    invoke-static {p1, p2, p3}, Lcom/iboupdate/WatchProgressManager;->epLegacyKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 685
    sget-object p2, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 686
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public static formatTime(J)Ljava/lang/String;
    .locals 12

    .line 136
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    const-string p0, "00:00"

    return-object p0

    .line 137
    :cond_0
    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 138
    const-wide/16 v2, 0xe10

    div-long v4, p0, v2

    .line 139
    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    .line 140
    rem-long/2addr p0, v6

    .line 141
    const-string v6, ":"

    const-string v7, "0"

    const-string v8, ""

    const-wide/16 v9, 0xa

    cmp-long v11, v4, v0

    if-lez v11, :cond_3

    .line 142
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

    .line 144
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

    .line 149
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 150
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Continue Watching"

    return-object p0

    .line 151
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Seguir viendo"

    return-object p0

    .line 152
    :cond_1
    const-string v0, "fr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Continuer \u00e0 regarder"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 154
    :cond_2
    goto :goto_0

    .line 153
    :catch_0
    move-exception p0

    .line 155
    :goto_0
    const-string p0, "Continuar assistindo"

    return-object p0
.end method

.method public static getEpisodeProgress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 716
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 717
    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 718
    if-eqz p0, :cond_2

    .line 719
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p0, 0x64

    return p0

    .line 720
    :cond_1
    const-string p1, "pro"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 722
    :cond_2
    return v0
.end method

.method public static getEpisodeResumePosition(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 4

    .line 691
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 692
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 693
    const-wide/16 p2, 0x1388

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 694
    const-string p0, "watched"

    invoke-virtual {p1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    return-wide v0

    .line 695
    :cond_1
    const-string p0, "pos"

    invoke-virtual {p1, p0, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p0

    .line 696
    cmp-long p4, p0, p2

    if-ltz p4, :cond_2

    move-wide v0, p0

    :cond_2
    return-wide v0

    .line 699
    :cond_3
    :try_start_0
    new-instance p1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 700
    invoke-virtual {p1}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceSeriesResumeModel()Ljava/util/List;

    move-result-object p0

    .line 701
    if-eqz p0, :cond_7

    if-eqz p4, :cond_7

    .line 702
    nop

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_7

    .line 703
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/flextv/livestore/models/ResumeModel;

    .line 704
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 705
    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getPro()I

    move-result p0

    const/16 p4, 0x5c

    if-lt p0, p4, :cond_4

    return-wide v0

    .line 706
    :cond_4
    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getLast_position()J

    move-result-wide v2

    cmp-long p0, v2, p2

    if-ltz p0, :cond_5

    invoke-virtual {p1}, Lcom/flextv/livestore/models/ResumeModel;->getLast_position()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    return-wide v0

    .line 702
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 711
    :cond_7
    goto :goto_1

    .line 710
    :catch_0
    move-exception p0

    .line 712
    :goto_1
    return-wide v0
.end method

.method public static getMovieProgress(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)I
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
    if-eqz p0, :cond_2

    .line 457
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    monitor-exit v1

    const/16 p0, 0x64

    return p0

    .line 458
    :cond_1
    const-string p1, "pro"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    monitor-exit v1

    return p0

    .line 460
    :cond_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 461
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result p0

    return p0

    .line 460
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

.method public static getMovieResumePosition(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)J
    .locals 7

    .line 413
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_0

    .line 414
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 415
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 416
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 417
    :try_start_0
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 418
    const-wide/16 v3, 0x1388

    if-eqz p0, :cond_3

    .line 419
    const-string p1, "watched"

    const/4 v5, 0x0

    invoke-virtual {p0, p1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 420
    monitor-exit v2

    return-wide v0

    .line 422
    :cond_1
    const-string p1, "pos"

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p0

    .line 423
    cmp-long v5, p0, v3

    if-ltz v5, :cond_2

    .line 424
    monitor-exit v2

    return-wide p0

    .line 426
    :cond_2
    monitor-exit v2

    return-wide v0

    .line 428
    :cond_3
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 429
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getTime()J

    move-result-wide v5

    .line 430
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result p0

    .line 431
    cmp-long p1, v5, v3

    if-ltz p1, :cond_4

    const/16 p1, 0x5c

    if-ge p0, p1, :cond_4

    .line 432
    return-wide v5

    .line 434
    :cond_4
    return-wide v0

    .line 428
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 413
    :cond_5
    :goto_0
    return-wide v0
.end method

.method private static getOrCreateBadge(Landroid/view/View;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 4

    .line 743
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 744
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 745
    instance-of v2, v0, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 746
    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 748
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 749
    if-nez v0, :cond_2

    return-object v1

    .line 750
    :cond_2
    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->density(Landroid/content/Context;)F

    move-result v1

    .line 752
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 753
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 754
    const/4 p1, -0x1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 755
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    invoke-virtual {v2, p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 756
    const/4 p1, 0x2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, p1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 757
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 758
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 759
    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 760
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 761
    const/high16 v0, 0x40a00000    # 5.0f

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 762
    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 763
    invoke-virtual {v2, v0, v3, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 764
    nop

    .line 765
    const/high16 v0, 0x41000000    # 8.0f

    mul-float v0, v0, v1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setElevation(F)V

    .line 768
    check-cast p0, Landroid/view/ViewGroup;

    .line 769
    instance-of v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_5

    .line 770
    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    .line 772
    if-lez p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    .line 773
    :goto_0
    if-eqz p3, :cond_4

    .line 774
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    .line 775
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    goto :goto_1

    .line 777
    :cond_4
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    .line 778
    iput p2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    .line 780
    :goto_1
    const/high16 p1, 0x40800000    # 4.0f

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 781
    iput p1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topMargin:I

    .line 782
    iput p1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomMargin:I

    .line 783
    iput p1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->rightMargin:I

    .line 784
    nop

    .line 785
    invoke-virtual {v0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->setMarginEnd(I)V

    .line 787
    invoke-virtual {p0, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 788
    goto :goto_2

    .line 789
    :cond_5
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 791
    :goto_2
    return-object v2
.end method

.method public static getResumeMessage(Landroid/content/Context;J)Ljava/lang/String;
    .locals 1

    .line 169
    const-string v0, ")?"

    invoke-static {p1, p2}, Lcom/iboupdate/WatchProgressManager;->formatTime(J)Ljava/lang/String;

    move-result-object p1

    .line 171
    :try_start_0
    new-instance p2, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {p2, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 172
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

    .line 173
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
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 175
    :cond_1
    goto :goto_0

    .line 174
    :catch_0
    move-exception p0

    .line 176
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

    .line 191
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 192
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Start over"

    return-object p0

    .line 193
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Desde el inicio"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 195
    :cond_1
    goto :goto_0

    .line 194
    :catch_0
    move-exception p0

    .line 196
    :goto_0
    const-string p0, "Do in\u00edcio"

    return-object p0
.end method

.method public static getResumeTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 160
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 161
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Continue watching"

    return-object p0

    .line 162
    :cond_0
    const-string v0, "es"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Continuar reproducci\u00f3n"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 164
    :cond_1
    goto :goto_0

    .line 163
    :catch_0
    move-exception p0

    .line 165
    :goto_0
    const-string p0, "Continuar reprodu\u00e7\u00e3o"

    return-object p0
.end method

.method public static getResumeYesText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 181
    const-string v0, "Continuar"

    :try_start_0
    new-instance v1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 182
    const-string v1, "en"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "Continue"

    return-object p0

    .line 183
    :cond_0
    const-string v1, "es"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    return-object v0

    .line 185
    :cond_1
    goto :goto_0

    .line 184
    :catch_0
    move-exception p0

    .line 186
    :goto_0
    return-object v0
.end method

.method public static isEpisodeWatched(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 726
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 727
    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lcom/iboupdate/WatchProgressManager;->findEpisodeObj(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 728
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

    .line 113
    const/4 v0, 0x1

    if-eqz p5, :cond_0

    .line 114
    return v0

    .line 116
    :cond_0
    const-wide/16 v1, 0x0

    const/4 p5, 0x0

    cmp-long v3, p2, v1

    if-gtz v3, :cond_1

    .line 117
    return p5

    .line 119
    :cond_1
    const-wide/16 v1, 0x64

    mul-long v1, v1, p0

    div-long/2addr v1, p2

    long-to-int v2, v1

    .line 120
    const/16 v1, 0x5c

    if-lt v2, v1, :cond_2

    .line 121
    return v0

    .line 123
    :cond_2
    sub-long p0, p2, p0

    .line 124
    if-eqz p4, :cond_3

    const-wide/32 v1, 0x124f80

    cmp-long v3, p2, v1

    if-ltz v3, :cond_3

    const-wide/32 v1, 0xafc8

    cmp-long v3, p0, v1

    if-gtz v3, :cond_3

    .line 125
    return v0

    .line 127
    :cond_3
    if-nez p4, :cond_4

    const-wide/32 v1, 0x2bf20

    cmp-long p4, p2, v1

    if-ltz p4, :cond_4

    const-wide/16 p2, 0x3a98

    cmp-long p4, p0, p2

    if-gtz p4, :cond_4

    .line 128
    return v0

    .line 130
    :cond_4
    return p5
.end method

.method public static isMovieWatched(Landroid/content/Context;Lcom/flextv/livestore/models/MovieModel;)Z
    .locals 3

    .line 438
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 439
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 440
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 441
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 442
    :try_start_0
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 443
    if-eqz p0, :cond_1

    .line 444
    const-string p1, "watched"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 446
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 447
    invoke-virtual {p1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result p0

    const/16 p1, 0x64

    if-lt p0, p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 446
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 438
    :cond_3
    :goto_0
    return v0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 97
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 98
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onEpisodeStarted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7

    .line 473
    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_4

    .line 476
    :cond_0
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 477
    invoke-static {p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 478
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 480
    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 481
    if-nez v4, :cond_1

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 482
    :cond_1
    const-string v5, "name"

    invoke-virtual {v4, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 483
    const-string v5, "season_pos"

    invoke-static {v3, p4}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 484
    const-string v5, "episode_pos"

    invoke-static {v3, p5}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 485
    const-string v5, "season_name"

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    const-string p2, ""

    :goto_0
    invoke-virtual {v4, v5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 486
    const-string p2, "episode_title"

    if-eqz p3, :cond_3

    goto :goto_1

    :cond_3
    const-string p3, ""

    :goto_1
    invoke-virtual {v4, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 487
    const-string p2, "in_progress"

    invoke-virtual {v4, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 488
    const-string p2, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, p2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 489
    sget-object p2, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {p2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 490
    invoke-static {p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 492
    goto :goto_2

    .line 493
    :catchall_0
    move-exception p0

    goto :goto_3

    .line 491
    :catch_0
    move-exception p2

    .line 493
    :goto_2
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 494
    invoke-static {v3, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {v3, p5}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {p0, p1, v2, p2, p3}, Lcom/iboupdate/WatchProgressManager;->updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 495
    return-void

    .line 493
    :goto_3
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 474
    :cond_4
    :goto_4
    return-void
.end method

.method public static onMoviePlayerRelease(Landroid/content/Context;Lcom/google/android/exoplayer2/ExoPlayer;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 11

    .line 308
    if-eqz p0, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 311
    :cond_0
    nop

    .line 312
    nop

    .line 313
    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 315
    :try_start_0
    invoke-interface {p1}, Lcom/google/android/exoplayer2/ExoPlayer;->getCurrentPosition()J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 316
    :try_start_1
    invoke-interface {p1}, Lcom/google/android/exoplayer2/ExoPlayer;->getDuration()J

    move-result-wide v1

    .line 317
    if-nez p4, :cond_1

    invoke-interface {p1}, Lcom/google/android/exoplayer2/ExoPlayer;->getPlaybackState()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v5, 0x4

    if-ne v0, v5, :cond_1

    .line 318
    const/4 v0, 0x1

    goto :goto_0

    .line 321
    :cond_1
    move v0, p4

    :goto_0
    move v8, v0

    move-wide v6, v1

    move-wide v4, v3

    goto :goto_2

    .line 320
    :catch_0
    move-exception v0

    move-wide v9, v1

    move-wide v1, v3

    move-wide v3, v9

    goto :goto_1

    :catch_1
    move-exception v0

    move-wide v3, v1

    :goto_1
    move v8, p4

    move-wide v6, v3

    move-wide v4, v1

    goto :goto_2

    .line 313
    :cond_2
    move v8, p4

    move-wide v4, v1

    move-wide v6, v4

    .line 323
    :goto_2
    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v1 .. v8}, Lcom/iboupdate/WatchProgressManager;->saveMovieState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJZ)V

    .line 324
    return-void

    .line 309
    :cond_3
    :goto_3
    return-void
.end method

.method public static onSeriesPlayerRelease(Landroid/content/Context;Lcom/google/android/exoplayer2/ExoPlayer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)V
    .locals 16

    .line 508
    if-eqz p0, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 511
    :cond_0
    nop

    .line 512
    nop

    .line 513
    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 515
    :try_start_0
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/ExoPlayer;->getCurrentPosition()J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 516
    :try_start_1
    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/ExoPlayer;->getDuration()J

    move-result-wide v1

    .line 517
    if-nez p9, :cond_1

    invoke-interface/range {p1 .. p1}, Lcom/google/android/exoplayer2/ExoPlayer;->getPlaybackState()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v5, 0x4

    if-ne v0, v5, :cond_1

    .line 518
    const/4 v0, 0x1

    goto :goto_0

    .line 521
    :cond_1
    move/from16 v0, p9

    :goto_0
    move v13, v0

    move-wide v11, v1

    move-wide v9, v3

    goto :goto_2

    .line 520
    :catch_0
    move-exception v0

    move-wide v14, v1

    move-wide v1, v3

    move-wide v3, v14

    goto :goto_1

    :catch_1
    move-exception v0

    move-wide v3, v1

    :goto_1
    move/from16 v13, p9

    move-wide v9, v1

    move-wide v11, v3

    goto :goto_2

    .line 513
    :cond_2
    move/from16 v13, p9

    move-wide v9, v1

    move-wide v11, v9

    .line 523
    :goto_2
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static/range {v1 .. v13}, Lcom/iboupdate/WatchProgressManager;->saveEpisodeState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJZ)V

    .line 525
    return-void

    .line 509
    :cond_3
    :goto_3
    return-void
.end method

.method private static persist(Landroid/content/Context;)V
    .locals 2

    .line 81
    if-nez p0, :cond_0

    .line 82
    return-void

    .line 85
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "ibo_watch_progress_v1"

    .line 86
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 87
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "movies_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    .line 88
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "episodes_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    .line 89
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "series_json"

    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    .line 90
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 91
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    goto :goto_0

    .line 92
    :catch_0
    move-exception p0

    .line 94
    :goto_0
    return-void
.end method

.method public static saveEpisodeState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIJJZ)V
    .locals 20

    .line 539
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

    goto/16 :goto_14

    .line 542
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 543
    const/4 v8, 0x0

    move-wide/from16 v4, p8

    move-wide/from16 v6, p10

    move/from16 v9, p12

    invoke-static/range {v4 .. v9}, Lcom/iboupdate/WatchProgressManager;->isFinished(JJZZ)Z

    move-result v4

    .line 545
    if-nez v4, :cond_1

    const-wide/16 v5, 0x1388

    cmp-long v7, p8, v5

    if-gez v7, :cond_1

    .line 547
    move-object/from16 p7, p0

    move-object/from16 p8, p1

    move-object/from16 p9, p2

    move-object/from16 p10, p3

    move/from16 p11, p5

    move/from16 p12, p6

    invoke-static/range {p7 .. p12}, Lcom/iboupdate/WatchProgressManager;->onEpisodeStarted(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 548
    return-void

    .line 551
    :cond_1
    invoke-static/range {p1 .. p3}, Lcom/iboupdate/WatchProgressManager;->epKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 552
    if-eqz p4, :cond_2

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    .line 553
    invoke-static/range {p4 .. p4}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 554
    :cond_2
    invoke-static/range {p1 .. p3}, Lcom/iboupdate/WatchProgressManager;->epLegacyKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 555
    :goto_0
    if-eqz p4, :cond_3

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3

    .line 556
    move-object/from16 v7, p4

    goto :goto_4

    .line 557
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

    .line 558
    if-eqz p2, :cond_5

    move-object/from16 v8, p2

    goto :goto_2

    :cond_5
    const-string v8, ""

    :goto_2
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 559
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

    .line 564
    :goto_4
    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v4, :cond_7

    .line 565
    nop

    .line 566
    nop

    .line 567
    const/16 v12, 0x64

    move-wide v12, v8

    const/16 v14, 0x64

    const/4 v15, 0x1

    goto :goto_7

    .line 569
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

    .line 570
    :goto_5
    if-ge v13, v11, :cond_9

    const/4 v13, 0x1

    .line 571
    :cond_9
    const/16 v12, 0x63

    if-le v13, v12, :cond_a

    goto :goto_6

    :cond_a
    move v12, v13

    .line 572
    :goto_6
    nop

    .line 573
    nop

    .line 574
    move v14, v12

    const/4 v15, 0x0

    move-wide/from16 v12, p8

    .line 577
    :goto_7
    move/from16 v8, p5

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 578
    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 579
    nop

    .line 580
    nop

    .line 581
    nop

    .line 583
    if-eqz v4, :cond_b

    if-lez v3, :cond_b

    add-int/2addr v0, v11

    if-ge v0, v3, :cond_b

    .line 584
    nop

    .line 585
    nop

    .line 586
    nop

    .line 587
    move v9, v0

    const/4 v0, 0x0

    const/4 v4, 0x0

    const-wide/16 v10, 0x0

    goto :goto_8

    .line 590
    :cond_b
    move-wide v10, v12

    move v0, v14

    :goto_8
    sget-object v3, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 592
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 593
    move/from16 p5, v4

    const-string v4, "key"

    invoke-virtual {v1, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 594
    const-string v4, "series"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 595
    const-string v4, "season"

    if-eqz p2, :cond_c

    move-object/from16 v19, v7

    move-object/from16 v7, p2

    goto :goto_9

    :cond_c
    const-string v18, ""
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v19, v7

    move-object/from16 v7, v18

    :goto_9
    :try_start_1
    invoke-virtual {v1, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 596
    const-string v4, "title"

    if-eqz p3, :cond_d

    move-object/from16 v7, p3

    goto :goto_a

    :cond_d
    const-string v7, ""

    :goto_a
    invoke-virtual {v1, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 597
    const-string v4, "pos"

    invoke-virtual {v1, v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 598
    const-string v4, "dur"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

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

    .line 599
    const-string v4, "pro"

    invoke-virtual {v1, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 600
    const-string v4, "watched"

    invoke-virtual {v1, v4, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 601
    const-string v4, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v1, v4, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 602
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 603
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 604
    sget-object v4, Lcom/iboupdate/WatchProgressManager;->sEpisodes:Lorg/json/JSONObject;

    invoke-virtual {v4, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 607
    :cond_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 608
    const-string v4, "name"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 609
    const-string v4, "season_pos"

    invoke-virtual {v1, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 610
    const-string v4, "episode_pos"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 611
    const-string v4, "season_name"

    if-eqz p2, :cond_10

    move-object/from16 v5, p2

    goto :goto_c

    :cond_10
    const-string v5, ""

    :goto_c
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 612
    const-string v4, "episode_title"

    if-eqz p3, :cond_11

    move-object/from16 v5, p3

    goto :goto_d

    :cond_11
    const-string v5, ""

    :goto_d
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 613
    const-string v4, "pos"

    invoke-virtual {v1, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 614
    const-string v4, "pro"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 615
    const-string v0, "in_progress"

    const/4 v4, 0x1

    invoke-virtual {v1, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 616
    const-string v0, "watched"

    move/from16 v4, p5

    invoke-virtual {v1, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 617
    const-string v0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 618
    sget-object v0, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-static/range {p1 .. p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 619
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 621
    goto :goto_f

    .line 620
    :catch_0
    move-exception v0

    goto :goto_f

    :catch_1
    move-exception v0

    goto :goto_e

    .line 622
    :catchall_0
    move-exception v0

    goto/16 :goto_13

    .line 620
    :catch_2
    move-exception v0

    move-object/from16 v19, v7

    :goto_e
    move-wide/from16 p8, v12

    .line 622
    :goto_f
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 626
    :try_start_4
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object/from16 v1, p0

    :try_start_5
    invoke-direct {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 627
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceSeriesResumeModel()Ljava/util/List;

    move-result-object v3

    .line 628
    if-nez v3, :cond_12

    .line 629
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 631
    :cond_12
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 632
    :goto_10
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    .line 633
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flextv/livestore/models/ResumeModel;

    .line 634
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

    .line 635
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_11

    .line 634
    :cond_13
    move-object/from16 v7, v19

    .line 637
    :cond_14
    :goto_11
    move-object/from16 v19, v7

    goto :goto_10

    .line 638
    :cond_15
    move-object/from16 v7, v19

    new-instance v4, Lcom/flextv/livestore/models/ResumeModel;

    invoke-direct {v4}, Lcom/flextv/livestore/models/ResumeModel;-><init>()V

    .line 639
    invoke-virtual {v4, v7}, Lcom/flextv/livestore/models/ResumeModel;->setName(Ljava/lang/String;)V

    .line 640
    move-wide/from16 v5, p8

    invoke-virtual {v4, v5, v6}, Lcom/flextv/livestore/models/ResumeModel;->setLast_position(J)V

    .line 641
    invoke-virtual {v4, v14}, Lcom/flextv/livestore/models/ResumeModel;->setPro(I)V

    .line 642
    const/4 v5, 0x0

    invoke-interface {v3, v5, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 643
    invoke-virtual {v0, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceSeriesResumeModel(Ljava/util/List;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 645
    goto :goto_12

    .line 644
    :catch_3
    move-exception v0

    goto :goto_12

    :catch_4
    move-exception v0

    move-object/from16 v1, p0

    .line 647
    :goto_12
    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v8, v9}, Lcom/iboupdate/WatchProgressManager;->updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 648
    return-void

    .line 622
    :goto_13
    :try_start_6
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0

    .line 540
    :cond_16
    :goto_14
    return-void
.end method

.method public static saveMovieState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .locals 17

    .line 333
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    if-eqz v1, :cond_a

    if-eqz v3, :cond_a

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 336
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 337
    invoke-static/range {p1 .. p1}, Lcom/iboupdate/WatchProgressManager;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 338
    if-nez p2, :cond_1

    const-string v2, ""

    move-object v10, v2

    goto :goto_0

    :cond_1
    move-object/from16 v10, p2

    .line 339
    :goto_0
    const/4 v8, 0x1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move/from16 v9, p7

    invoke-static/range {v4 .. v9}, Lcom/iboupdate/WatchProgressManager;->isFinished(JJZZ)Z

    move-result v11

    .line 341
    if-nez v11, :cond_2

    const-wide/16 v4, 0x1388

    cmp-long v2, p3, v4

    if-gez v2, :cond_2

    .line 343
    return-void

    .line 351
    :cond_2
    const/4 v12, 0x0

    const/4 v2, 0x1

    const-wide/16 v4, 0x0

    if-eqz v11, :cond_3

    .line 352
    nop

    .line 353
    nop

    .line 354
    nop

    .line 355
    const/16 v6, 0x64

    move-wide v7, v4

    const/4 v6, 0x0

    const/16 v9, 0x64

    goto :goto_2

    .line 357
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

    .line 358
    :goto_1
    if-ge v7, v2, :cond_5

    const/4 v7, 0x1

    .line 359
    :cond_5
    const/16 v6, 0x63

    if-le v7, v6, :cond_6

    const/16 v7, 0x63

    .line 360
    :cond_6
    nop

    .line 361
    nop

    .line 362
    nop

    .line 363
    move v9, v7

    const/4 v2, 0x0

    const/4 v6, 0x1

    move-wide/from16 v7, p3

    .line 366
    :goto_2
    sget-object v13, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v13

    .line 368
    :try_start_0
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 369
    const-string v15, "name"

    invoke-virtual {v14, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 370
    const-string v15, "tmdb"

    invoke-virtual {v14, v15, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 371
    const-string v15, "pos"

    invoke-virtual {v14, v15, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 372
    const-string v15, "dur"

    cmp-long v16, p5, v4

    if-lez v16, :cond_7

    move-wide/from16 v4, p5

    :cond_7
    invoke-virtual {v14, v15, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 373
    const-string v4, "pro"

    invoke-virtual {v14, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 374
    const-string v4, "watched"

    invoke-virtual {v14, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 375
    const-string v2, "in_progress"

    invoke-virtual {v14, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 376
    const-string v2, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v14, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 377
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 378
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->persist(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 380
    goto :goto_3

    .line 381
    :catchall_0
    move-exception v0

    goto :goto_6

    .line 379
    :catch_0
    move-exception v0

    .line 381
    :goto_3
    :try_start_1
    monitor-exit v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 384
    :try_start_2
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v2

    .line 385
    if-eqz v2, :cond_8

    .line 386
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
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 402
    :cond_8
    goto :goto_4

    .line 401
    :catch_1
    move-exception v0

    .line 404
    :goto_4
    if-eqz v11, :cond_9

    if-eqz p7, :cond_9

    .line 406
    :try_start_3
    const-string v0, "Filme marcado como assistido \u2713"

    invoke-static {v1, v0, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 408
    goto :goto_5

    .line 407
    :catch_2
    move-exception v0

    .line 410
    :cond_9
    :goto_5
    return-void

    .line 381
    :goto_6
    :try_start_4
    monitor-exit v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    .line 334
    :cond_a
    :goto_7
    return-void
.end method

.method private static stylePill(Landroid/widget/TextView;ILjava/lang/String;)V
    .locals 3

    .line 795
    if-nez p0, :cond_0

    return-void

    .line 796
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->density(Landroid/content/Context;)F

    move-result v0

    .line 797
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 798
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 799
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 800
    const/high16 p1, 0x40c00000    # 6.0f

    mul-float p1, p1, v0

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 801
    const/high16 p1, 0x3f800000    # 1.0f

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v0, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v1, p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 802
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 803
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 804
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 805
    invoke-virtual {p0}, Landroid/widget/TextView;->bringToFront()V

    .line 806
    return-void
.end method

.method public static syncRealmProgress(Landroid/content/Context;Z)V
    .locals 18

    .line 233
    if-nez p0, :cond_0

    return-void

    .line 234
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/iboupdate/WatchProgressManager;->ensureLoaded(Landroid/content/Context;)V

    .line 236
    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v0

    .line 237
    if-nez v0, :cond_1

    return-void

    .line 238
    :cond_1
    const/4 v9, 0x0

    if-eqz p1, :cond_d

    .line 239
    sget-object v10, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    :try_start_1
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v11

    .line 241
    if-nez v11, :cond_2

    monitor-exit v10

    return-void

    .line 242
    :cond_2
    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 243
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 244
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sMovies:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 245
    if-nez v1, :cond_3

    goto :goto_0

    .line 246
    :cond_3
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 247
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    .line 248
    :cond_4
    const-string v3, "in_progress"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 249
    const-string v3, "watched"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 250
    const-string v5, "pos"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 251
    const-string v5, "pro"

    invoke-virtual {v1, v5, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 252
    const-string v8, "tmdb"

    const-string v14, ""

    invoke-virtual {v1, v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 253
    invoke-virtual {v0, v2}, Lcom/flextv/livestore/helper/RealmController;->getMovieByName(Ljava/lang/String;)Lcom/flextv/livestore/models/MovieModel;

    move-result-object v1

    .line 254
    if-eqz v1, :cond_b

    .line 255
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->isIs_recent()Z

    move-result v14

    const/16 v15, 0x64

    if-ne v14, v4, :cond_8

    if-eqz v4, :cond_5

    .line 256
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getTime()J

    move-result-wide v16

    cmp-long v14, v16, v12

    if-nez v14, :cond_8

    :cond_5
    if-eqz v3, :cond_6

    .line 257
    invoke-virtual {v1}, Lcom/flextv/livestore/models/MovieModel;->getPro()I

    move-result v14

    if-ne v14, v15, :cond_8

    :cond_6
    if-eqz v4, :cond_7

    .line 258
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

    .line 259
    :goto_2
    if-eqz v1, :cond_b

    .line 260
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

    .line 268
    :cond_b
    goto/16 :goto_0

    .line 269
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

    .line 271
    :cond_d
    sget-object v7, Lcom/iboupdate/WatchProgressManager;->LOCK:Ljava/lang/Object;

    monitor-enter v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 272
    :try_start_3
    sget-object v1, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    .line 273
    if-nez v8, :cond_e

    monitor-exit v7

    return-void

    .line 274
    :cond_e
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 275
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 276
    sget-object v2, Lcom/iboupdate/WatchProgressManager;->sSeries:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 277
    if-nez v1, :cond_f

    goto :goto_4

    .line 278
    :cond_f
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 279
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_10

    goto :goto_4

    .line 280
    :cond_10
    const-string v3, "in_progress"

    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 281
    const-string v4, "season_pos"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 282
    const-string v5, "episode_pos"

    invoke-virtual {v1, v5, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 283
    invoke-virtual {v0, v2}, Lcom/flextv/livestore/helper/RealmController;->getSeriesByName(Ljava/lang/String;)Lcom/flextv/livestore/models/SeriesModel;

    move-result-object v1

    .line 284
    if-eqz v1, :cond_12

    .line 285
    invoke-virtual {v1}, Lcom/flextv/livestore/models/SeriesModel;->isIs_recent()Z

    move-result v6

    if-ne v6, v3, :cond_11

    invoke-virtual {v1}, Lcom/flextv/livestore/models/SeriesModel;->getSeason_pos()I

    move-result v6

    if-ne v6, v4, :cond_11

    invoke-virtual {v1}, Lcom/flextv/livestore/models/SeriesModel;->getEpisode_pos()I

    move-result v1

    if-eq v1, v5, :cond_12

    .line 286
    :cond_11
    new-instance v6, Lcom/iboupdate/WatchProgressManager$2;

    invoke-direct {v6}, Lcom/iboupdate/WatchProgressManager$2;-><init>()V

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Lcom/flextv/livestore/helper/RealmController;->addToRecentSeries(Ljava/lang/String;ZIILcom/flextv/livestore/helper/RealmChangeItemListener;)V

    .line 293
    :cond_12
    goto :goto_4

    .line 294
    :cond_13
    monitor-exit v7

    .line 297
    :goto_5
    goto :goto_6

    .line 294
    :catchall_1
    move-exception v0

    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 296
    :catch_0
    move-exception v0

    .line 298
    :goto_6
    return-void
.end method

.method private static updateSeriesInRealm(Landroid/content/Context;Ljava/lang/String;ZII)V
    .locals 6

    .line 653
    :try_start_0
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v0

    .line 654
    if-eqz v0, :cond_0

    .line 655
    new-instance v5, Lcom/iboupdate/WatchProgressManager$4;

    invoke-direct {v5, p0}, Lcom/iboupdate/WatchProgressManager$4;-><init>(Landroid/content/Context;)V

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/flextv/livestore/helper/RealmController;->addToRecentSeries(Ljava/lang/String;ZIILcom/flextv/livestore/helper/RealmChangeItemListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 671
    :cond_0
    goto :goto_0

    .line 670
    :catch_0
    move-exception p0

    .line 672
    :goto_0
    return-void
.end method
