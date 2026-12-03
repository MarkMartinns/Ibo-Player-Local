.class public Lcom/iboupdate/StandaloneHelper;
.super Ljava/lang/Object;
.source "StandaloneHelper.java"


# static fields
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

    .line 28
    const/4 v0, 0x0

    sput-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;
    .locals 7

    .line 31
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 32
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceAppInfo()Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v1

    .line 33
    nop

    .line 35
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 37
    nop

    .line 55
    const-class v4, Lcom/flextv/livestore/models/AppInfoModel;

    const-string v5, "{\"mac_registered\":true,\"is_google_pay\":true,\"is_trial\":0,\"expire_date\":\"2099-12-31\",\"mac_address\":\"PLAYER-LOCAL\",\"device_key\":\"INDEPENDENTE\",\"pin\":\"0000\",\"parent_control\":\"0000\",\"parent_synced\":1,\"price\":\"0\",\"app_version\":\"4.3\",\"apk_link\":\"\",\"home_url1\":\"\",\"home_url2\":\"\",\"theme\":\"1\",\"urls\":[]}"

    invoke-virtual {v1, v5, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flextv/livestore/models/AppInfoModel;

    .line 56
    const/4 v4, 0x1

    goto :goto_0

    .line 35
    :cond_0
    const/4 v4, 0x0

    .line 59
    :goto_0
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    .line 60
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    const-string v6, "2034-03-26"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 61
    :cond_1
    const-string v4, "2099-12-31"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setExpiredDate(Ljava/lang/String;)V

    .line 62
    const/4 v4, 0x1

    .line 64
    :cond_2
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->isIs_google_pay()Z

    move-result v5

    if-nez v5, :cond_3

    .line 65
    invoke-virtual {v1, v2}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_google_pay(Z)V

    .line 66
    const/4 v4, 0x1

    .line 68
    :cond_3
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getIs_trial()I

    move-result v5

    if-eqz v5, :cond_4

    .line 69
    invoke-virtual {v1, v3}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_trial(I)V

    .line 70
    const/4 v4, 0x1

    .line 72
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

    .line 73
    :cond_5
    const-string v4, "1"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setTheme(Ljava/lang/String;)V

    .line 74
    const/4 v4, 0x1

    .line 77
    :cond_6
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getLanguageModels()Ljava/util/List;

    move-result-object v5

    .line 78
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

    .line 79
    :goto_2
    if-eqz v5, :cond_9

    .line 80
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->loadBundledLanguages(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 81
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_9

    .line 82
    invoke-virtual {v1, p0}, Lcom/flextv/livestore/models/AppInfoModel;->setLanguageModels(Ljava/util/List;)V

    .line 83
    goto :goto_3

    .line 87
    :cond_9
    move v2, v4

    :goto_3
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 88
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_b

    .line 89
    :cond_a
    const-string p0, "pt"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceLanguageCode(Ljava/lang/String;)V

    .line 91
    :cond_b
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceMacAddress()Ljava/lang/String;

    move-result-object p0

    .line 92
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_d

    .line 93
    :cond_c
    const-string p0, "PLAYER-LOCAL"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceMacAddress(Ljava/lang/String;)V

    .line 95
    :cond_d
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceDeviceKey()Ljava/lang/String;

    move-result-object p0

    .line 96
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_f

    .line 97
    :cond_e
    const-string p0, "INDEPENDENTE"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceDeviceKey(Ljava/lang/String;)V

    .line 100
    :cond_f
    if-eqz v2, :cond_10

    .line 101
    invoke-virtual {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V

    .line 102
    invoke-virtual {v0, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceFirstLunch(Z)V

    .line 104
    :try_start_0
    invoke-static {v1}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    goto :goto_4

    .line 105
    :catch_0
    move-exception p0

    .line 108
    :cond_10
    :goto_4
    return-object v1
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

    .line 112
    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 113
    sget-object p0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-object p0

    .line 115
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 116
    nop

    .line 117
    nop

    .line 119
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

    .line 120
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 121
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 123
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 124
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 126
    :cond_1
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 127
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v4, [Lcom/flextv/livestore/models/LanguageModel;

    invoke-virtual {v3, v1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/flextv/livestore/models/LanguageModel;

    .line 128
    if-eqz v1, :cond_2

    array-length v3, v1

    if-lez v3, :cond_2

    .line 129
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 130
    :try_start_3
    sput-object v3, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v0, v3

    goto :goto_1

    .line 132
    :catch_0
    move-exception v1

    move-object v0, v3

    goto :goto_4

    .line 136
    :cond_2
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 138
    goto :goto_2

    .line 137
    :catch_1
    move-exception v1

    .line 140
    :goto_2
    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    .line 141
    :catch_2
    move-exception p0

    .line 143
    goto :goto_7

    .line 142
    :cond_3
    :goto_3
    goto :goto_7

    .line 132
    :catch_3
    move-exception v1

    goto :goto_4

    .line 135
    :catchall_0
    move-exception v0

    goto :goto_8

    .line 132
    :catch_4
    move-exception v2

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_4

    .line 135
    :catchall_1
    move-exception v0

    move-object p0, v1

    goto :goto_8

    .line 132
    :catch_5
    move-exception p0

    move-object v2, v1

    move-object v1, p0

    move-object p0, v2

    .line 133
    :goto_4
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 136
    if-eqz v2, :cond_4

    :try_start_7
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_5

    .line 137
    :catch_6
    move-exception v1

    goto :goto_6

    .line 138
    :cond_4
    :goto_5
    nop

    .line 140
    :goto_6
    if-eqz p0, :cond_3

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_3

    .line 144
    :goto_7
    return-object v0

    .line 135
    :catchall_2
    move-exception v0

    move-object v1, v2

    .line 136
    :goto_8
    if-eqz v1, :cond_5

    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_9

    .line 137
    :catch_7
    move-exception v1

    goto :goto_a

    .line 138
    :cond_5
    :goto_9
    nop

    .line 140
    :goto_a
    if-eqz p0, :cond_6

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_b

    .line 141
    :catch_8
    move-exception p0

    goto :goto_c

    .line 142
    :cond_6
    :goto_b
    nop

    .line 143
    :goto_c
    throw v0
.end method

.method public static normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 148
    const-string v0, ""

    if-nez p0, :cond_0

    .line 149
    return-object v0

    .line 151
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 152
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 153
    return-object v0

    .line 155
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 156
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 160
    :cond_2
    const-string v0, "//get.php?"

    const-string v1, "/get.php?"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 161
    return-object p0
.end method

.method public static saveLocalParentPin(Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;Ljava/lang/String;)V
    .locals 2

    .line 200
    if-nez p0, :cond_0

    .line 201
    return-void

    .line 204
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 205
    const-string v0, "status"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 206
    const/16 v0, 0xbb8

    invoke-virtual {p0, p1, v0}, Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 209
    goto :goto_0

    .line 207
    :catch_0
    move-exception p0

    .line 208
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 210
    :goto_0
    return-void
.end method

.method public static saveLocalPlaylist(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 166
    if-nez p0, :cond_0

    .line 167
    return-void

    .line 170
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    .line 171
    if-eqz v0, :cond_2

    .line 172
    iget-object v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    if-nez v1, :cond_1

    .line 173
    invoke-static {v0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    .line 175
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    if-nez v0, :cond_2

    .line 176
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0}, Lcom/flextv/livestore/models/AppInfoModel;->getResult()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    .line 179
    :cond_2
    nop

    .line 180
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

    .line 181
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

    .line 183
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

    .line 184
    :goto_0
    invoke-static {p3}, Lcom/iboupdate/StandaloneHelper;->normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 186
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 187
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 188
    const-string p1, "name"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    const-string p1, "url"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    const/16 p1, 0x3e8

    invoke-virtual {p0, v0, p1}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    goto :goto_1

    .line 191
    :catch_0
    move-exception p1

    .line 192
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 193
    iget-object p2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    if-eqz p2, :cond_6

    .line 194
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

    .line 197
    :cond_6
    :goto_1
    return-void
.end method

.method public static showThemePicker(Landroidx/fragment/app/FragmentActivity;)V
    .locals 10

    .line 213
    const-string v0, "fragment_theme_picker"

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 217
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v2

    .line 218
    invoke-virtual {v2}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 219
    nop

    .line 221
    const/16 v4, 0x1a

    const/4 v5, 0x1

    :try_start_1
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 222
    if-lt v3, v5, :cond_1

    if-gt v3, v4, :cond_1

    .line 223
    sub-int/2addr v3, v5

    goto :goto_0

    .line 226
    :cond_1
    const/4 v3, 0x0

    :goto_0
    goto :goto_1

    .line 225
    :catch_0
    move-exception v3

    const/4 v3, 0x0

    .line 228
    :goto_1
    :try_start_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 229
    const/4 v7, 0x1

    :goto_2
    if-gt v7, v4, :cond_4

    .line 230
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

    .line 231
    :goto_3
    add-int/lit8 v9, v7, -0x1

    if-ne v9, v3, :cond_3

    .line 232
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u2713"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 234
    :cond_3
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 237
    :cond_4
    const-string v4, "Selecione o tema (1 - 26)"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 239
    :try_start_3
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->getWordModel(Landroid/content/Context;)Lcom/flextv/livestore/models/WordModels;

    move-result-object v5

    .line 240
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

    .line 241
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

    .line 244
    :cond_5
    goto :goto_4

    .line 243
    :catch_1
    move-exception v5

    .line 246
    :goto_4
    :try_start_4
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v5

    .line 247
    invoke-virtual {v5, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 248
    return-void

    .line 250
    :cond_6
    new-instance v7, Lcom/iboupdate/StandaloneHelper$1;

    invoke-direct {v7, v2, p0}, Lcom/iboupdate/StandaloneHelper$1;-><init>(Lcom/flextv/livestore/models/AppInfoModel;Landroidx/fragment/app/FragmentActivity;)V

    invoke-static {p0, v6, v4, v3, v7}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->newInstance(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;ILcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment$ItemPositionListener;)Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;

    move-result-object v2

    .line 274
    invoke-virtual {v2, v5, v0}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 278
    goto :goto_5

    .line 275
    :catch_2
    move-exception v0

    .line 276
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 277
    const-string v0, "Erro ao abrir seletor de temas"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 279
    :goto_5
    return-void

    .line 214
    :cond_7
    :goto_6
    return-void
.end method
