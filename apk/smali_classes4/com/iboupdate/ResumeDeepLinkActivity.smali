.class public Lcom/iboupdate/ResumeDeepLinkActivity;
.super Landroid/app/Activity;
.source "ResumeDeepLinkActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private episodeListMatches(ILjava/lang/String;)Z
    .locals 5

    .line 138
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v1, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getSharedPreferenceEpisodeModels"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 140
    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 141
    instance-of v2, v1, Ljava/util/List;

    if-nez v2, :cond_0

    return v0

    .line 142
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 143
    if-ltz p1, :cond_6

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lt p1, v2, :cond_1

    goto :goto_2

    .line 144
    :cond_1
    const/4 v2, 0x1

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 145
    :cond_2
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 146
    if-nez p1, :cond_3

    return v0

    .line 147
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getTitle"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 148
    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 149
    if-eqz p1, :cond_4

    .line 150
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    nop

    .line 149
    :goto_0
    return v0

    .line 144
    :cond_5
    :goto_1
    return v2

    .line 143
    :cond_6
    :goto_2
    return v0

    .line 151
    :catchall_0
    move-exception p1

    .line 152
    return v0
.end method

.method private static extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 168
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 169
    :catchall_0
    move-exception p0

    .line 170
    const/4 p0, 0x0

    return-object p0
.end method

.method private static first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 183
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method private handle(Landroid/content/Intent;)V
    .locals 4

    .line 36
    if-nez p1, :cond_0

    .line 37
    :try_start_0
    invoke-direct {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->openHome()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    invoke-virtual {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->finish()V

    .line 38
    return-void

    .line 40
    :cond_0
    :try_start_1
    const-string v0, "kind"

    invoke-static {p1, v0}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 41
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 42
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    if-eqz v1, :cond_2

    .line 43
    invoke-virtual {v1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    .line 44
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    const/4 v0, 0x0

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 46
    :cond_2
    const-string v2, "movie"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 47
    invoke-direct {p0, p1, v1}, Lcom/iboupdate/ResumeDeepLinkActivity;->openMovie(Landroid/content/Intent;Landroid/net/Uri;)V

    goto :goto_0

    .line 48
    :cond_3
    const-string v2, "series"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 49
    invoke-direct {p0, p1, v1}, Lcom/iboupdate/ResumeDeepLinkActivity;->openSeries(Landroid/content/Intent;Landroid/net/Uri;)V

    goto :goto_0

    .line 51
    :cond_4
    invoke-direct {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->openHome()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 53
    :catchall_0
    move-exception p1

    .line 54
    :try_start_2
    invoke-direct {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->openHome()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 56
    :goto_0
    invoke-virtual {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->finish()V

    .line 57
    nop

    .line 58
    return-void

    .line 56
    :catchall_1
    move-exception p1

    invoke-virtual {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->finish()V

    .line 57
    throw p1
.end method

.method private isM3u()Z
    .locals 1

    .line 130
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceISM3U()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 131
    :catchall_0
    move-exception v0

    .line 132
    const/4 v0, 0x0

    return v0
.end method

.method private openHome()V
    .locals 3

    .line 158
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 159
    invoke-virtual {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.flextv.livestore.MainActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 161
    invoke-virtual {p0, v0}, Lcom/iboupdate/ResumeDeepLinkActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    goto :goto_0

    .line 162
    :catchall_0
    move-exception v0

    .line 164
    :goto_0
    return-void
.end method

.method private openMovie(Landroid/content/Intent;Landroid/net/Uri;)V
    .locals 12

    .line 61
    const-string v0, "name"

    invoke-static {p1, v0}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/iboupdate/ResumeDeepLinkActivity;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 62
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 66
    :cond_0
    const-string v2, "stream_id"

    invoke-static {p1, v2}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v2}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 67
    const-string v4, "tmdb_id"

    invoke-static {p1, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p2, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/iboupdate/ResumeDeepLinkActivity;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 68
    const-string v6, "category_name"

    invoke-static {p1, v6}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p2, v6}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/iboupdate/ResumeDeepLinkActivity;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 69
    const-string v8, "pos"

    invoke-static {p2, v8}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide/16 v8, 0x0

    invoke-static {p2, v8, v9}, Lcom/iboupdate/ResumeDeepLinkActivity;->parseLong(Ljava/lang/String;J)J

    move-result-wide v8

    const-string p2, "resume_position_ms"

    invoke-virtual {p1, p2, v8, v9}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v8

    .line 71
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->isTVDevice(Landroid/content/Context;)Z

    move-result p1

    .line 72
    new-instance v10, Landroid/content/Intent;

    invoke-direct {v10}, Landroid/content/Intent;-><init>()V

    .line 73
    invoke-virtual {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    if-eqz p1, :cond_1

    .line 74
    const-string p1, "com.flextv.livestore.activities.MoviePlayerActivity"

    goto :goto_0

    .line 75
    :cond_1
    const-string p1, "com.flextv.livestore.activities.mobile.MovieMobilePlayer"

    .line 73
    :goto_0
    invoke-virtual {v10, v11, p1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 77
    invoke-virtual {v10, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 78
    const-string p1, ""

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, p1

    :goto_1
    invoke-virtual {v10, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    move-object v5, p1

    :goto_2
    invoke-virtual {v10, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    const-string v0, "description"

    invoke-virtual {v10, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    if-eqz v7, :cond_4

    goto :goto_3

    :cond_4
    move-object v7, p1

    :goto_3
    invoke-virtual {v10, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    const-string p1, "ibo_deep_link"

    const/4 v0, 0x1

    invoke-virtual {v10, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 83
    invoke-virtual {v10, p2, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 84
    const/high16 p1, 0x4000000

    invoke-virtual {v10, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 85
    invoke-virtual {p0, v10}, Lcom/iboupdate/ResumeDeepLinkActivity;->startActivity(Landroid/content/Intent;)V

    .line 86
    return-void

    .line 63
    :cond_5
    :goto_4
    invoke-direct {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->openHome()V

    .line 64
    return-void
.end method

.method private openSeries(Landroid/content/Intent;Landroid/net/Uri;)V
    .locals 12

    .line 89
    const-string v0, "series_name"

    invoke-static {p1, v0}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/iboupdate/ResumeDeepLinkActivity;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 90
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 94
    :cond_0
    const-string v2, "season_name"

    invoke-static {p1, v2}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v2}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 95
    const-string v4, "episode_title"

    invoke-static {p1, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->extra(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p2, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 96
    nop

    .line 97
    const-string v5, "season_pos"

    invoke-static {p2, v5}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide/16 v7, 0x0

    invoke-static {v6, v7, v8}, Lcom/iboupdate/ResumeDeepLinkActivity;->parseLong(Ljava/lang/String;J)J

    move-result-wide v9

    long-to-int v6, v9

    .line 96
    invoke-virtual {p1, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 98
    nop

    .line 99
    const-string v9, "episode_pos"

    invoke-static {p2, v9}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v7, v8}, Lcom/iboupdate/ResumeDeepLinkActivity;->parseLong(Ljava/lang/String;J)J

    move-result-wide v9

    long-to-int v10, v9

    .line 98
    const-string v9, "position"

    invoke-virtual {p1, v9, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v10

    .line 100
    const/4 v11, 0x0

    if-gez v6, :cond_1

    const/4 v6, 0x0

    .line 101
    :cond_1
    if-gez v10, :cond_2

    const/4 v10, 0x0

    .line 102
    :cond_2
    const-string v11, "pos"

    invoke-static {p2, v11}, Lcom/iboupdate/ResumeDeepLinkActivity;->query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v7, v8}, Lcom/iboupdate/ResumeDeepLinkActivity;->parseLong(Ljava/lang/String;J)J

    move-result-wide v7

    const-string p2, "resume_position_ms"

    invoke-virtual {p1, p2, v7, v8}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v7

    .line 107
    invoke-direct {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->isM3u()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0, v10, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->episodeListMatches(ILjava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 108
    invoke-direct {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->openHome()V

    .line 109
    return-void

    .line 112
    :cond_3
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->isTVDevice(Landroid/content/Context;)Z

    move-result p1

    .line 113
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 114
    invoke-virtual {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    if-eqz p1, :cond_4

    .line 115
    const-string p1, "com.flextv.livestore.activities.SeriesPlayerActivity"

    goto :goto_0

    .line 116
    :cond_4
    const-string p1, "com.flextv.livestore.activities.mobile.SeriesMobilePlayer"

    .line 114
    :goto_0
    invoke-virtual {v4, v11, p1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    invoke-virtual {v4, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 118
    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 119
    invoke-virtual {v4, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 120
    const-string p1, ""

    if-eqz v3, :cond_5

    goto :goto_1

    :cond_5
    move-object v3, p1

    :goto_1
    invoke-virtual {v4, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 121
    const-string v0, "tmdb_id"

    invoke-virtual {v4, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 122
    const-string p1, "ibo_deep_link"

    const/4 v0, 0x1

    invoke-virtual {v4, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 123
    invoke-virtual {v4, p2, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 124
    const/high16 p1, 0x4000000

    invoke-virtual {v4, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 125
    invoke-virtual {p0, v4}, Lcom/iboupdate/ResumeDeepLinkActivity;->startActivity(Landroid/content/Intent;)V

    .line 126
    return-void

    .line 91
    :cond_6
    :goto_2
    invoke-direct {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->openHome()V

    .line 92
    return-void
.end method

.method private static parseLong(Ljava/lang/String;J)J
    .locals 0

    .line 188
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 189
    :catchall_0
    move-exception p0

    .line 190
    return-wide p1

    .line 188
    :cond_0
    :goto_0
    return-wide p1
.end method

.method private static query(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 176
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 177
    :catchall_0
    move-exception p0

    .line 178
    return-object v0

    .line 176
    :cond_0
    :goto_0
    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 23
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-virtual {p0}, Lcom/iboupdate/ResumeDeepLinkActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iboupdate/ResumeDeepLinkActivity;->handle(Landroid/content/Intent;)V

    .line 25
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 29
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 30
    invoke-virtual {p0, p1}, Lcom/iboupdate/ResumeDeepLinkActivity;->setIntent(Landroid/content/Intent;)V

    .line 31
    invoke-direct {p0, p1}, Lcom/iboupdate/ResumeDeepLinkActivity;->handle(Landroid/content/Intent;)V

    .line 32
    return-void
.end method
