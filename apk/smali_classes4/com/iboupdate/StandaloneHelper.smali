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

    .line 26
    const/4 v0, 0x0

    sput-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;
    .locals 7

    .line 29
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 30
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceAppInfo()Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v1

    .line 31
    nop

    .line 33
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 35
    nop

    .line 53
    const-class v4, Lcom/flextv/livestore/models/AppInfoModel;

    const-string v5, "{\"mac_registered\":true,\"is_google_pay\":true,\"is_trial\":0,\"expire_date\":\"2099-12-31\",\"mac_address\":\"PLAYER-LOCAL\",\"device_key\":\"INDEPENDENTE\",\"pin\":\"0000\",\"parent_control\":\"0000\",\"parent_synced\":1,\"price\":\"0\",\"app_version\":\"4.2\",\"apk_link\":\"\",\"home_url1\":\"\",\"home_url2\":\"\",\"theme\":\"1\",\"urls\":[]}"

    invoke-virtual {v1, v5, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flextv/livestore/models/AppInfoModel;

    .line 54
    const/4 v4, 0x1

    goto :goto_0

    .line 33
    :cond_0
    const/4 v4, 0x0

    .line 57
    :goto_0
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    .line 58
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    const-string v6, "2034-03-26"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 59
    :cond_1
    const-string v4, "2099-12-31"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setExpiredDate(Ljava/lang/String;)V

    .line 60
    const/4 v4, 0x1

    .line 62
    :cond_2
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->isIs_google_pay()Z

    move-result v5

    if-nez v5, :cond_3

    .line 63
    invoke-virtual {v1, v2}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_google_pay(Z)V

    .line 64
    const/4 v4, 0x1

    .line 66
    :cond_3
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getIs_trial()I

    move-result v5

    if-eqz v5, :cond_4

    .line 67
    invoke-virtual {v1, v3}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_trial(I)V

    .line 68
    const/4 v4, 0x1

    .line 70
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

    .line 71
    :cond_5
    const-string v4, "1"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setTheme(Ljava/lang/String;)V

    .line 72
    const/4 v4, 0x1

    .line 75
    :cond_6
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getLanguageModels()Ljava/util/List;

    move-result-object v5

    .line 76
    if-eqz v5, :cond_7

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_8

    .line 77
    :cond_7
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->loadBundledLanguages(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 78
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_8

    .line 79
    invoke-virtual {v1, p0}, Lcom/flextv/livestore/models/AppInfoModel;->setLanguageModels(Ljava/util/List;)V

    .line 80
    goto :goto_1

    .line 84
    :cond_8
    move v2, v4

    :goto_1
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 85
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_a

    .line 86
    :cond_9
    const-string p0, "pt"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceLanguageCode(Ljava/lang/String;)V

    .line 88
    :cond_a
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceMacAddress()Ljava/lang/String;

    move-result-object p0

    .line 89
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_c

    .line 90
    :cond_b
    const-string p0, "PLAYER-LOCAL"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceMacAddress(Ljava/lang/String;)V

    .line 92
    :cond_c
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceDeviceKey()Ljava/lang/String;

    move-result-object p0

    .line 93
    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_e

    .line 94
    :cond_d
    const-string p0, "INDEPENDENTE"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceDeviceKey(Ljava/lang/String;)V

    .line 97
    :cond_e
    if-eqz v2, :cond_f

    .line 98
    invoke-virtual {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V

    .line 99
    invoke-virtual {v0, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceFirstLunch(Z)V

    .line 101
    :try_start_0
    invoke-static {v1}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    goto :goto_2

    .line 102
    :catch_0
    move-exception p0

    .line 105
    :cond_f
    :goto_2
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

    .line 109
    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 110
    sget-object p0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-object p0

    .line 112
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 113
    nop

    .line 114
    nop

    .line 116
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

    .line 117
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 120
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 121
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 123
    :cond_1
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 124
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v4, [Lcom/flextv/livestore/models/LanguageModel;

    invoke-virtual {v3, v1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/flextv/livestore/models/LanguageModel;

    .line 125
    if-eqz v1, :cond_2

    array-length v3, v1

    if-lez v3, :cond_2

    .line 126
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 127
    :try_start_3
    sput-object v3, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v0, v3

    goto :goto_1

    .line 129
    :catch_0
    move-exception v1

    move-object v0, v3

    goto :goto_4

    .line 133
    :cond_2
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 135
    goto :goto_2

    .line 134
    :catch_1
    move-exception v1

    .line 137
    :goto_2
    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    .line 138
    :catch_2
    move-exception p0

    .line 140
    goto :goto_7

    .line 139
    :cond_3
    :goto_3
    goto :goto_7

    .line 129
    :catch_3
    move-exception v1

    goto :goto_4

    .line 132
    :catchall_0
    move-exception v0

    goto :goto_8

    .line 129
    :catch_4
    move-exception v2

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_4

    .line 132
    :catchall_1
    move-exception v0

    move-object p0, v1

    goto :goto_8

    .line 129
    :catch_5
    move-exception p0

    move-object v2, v1

    move-object v1, p0

    move-object p0, v2

    .line 130
    :goto_4
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 133
    if-eqz v2, :cond_4

    :try_start_7
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_5

    .line 134
    :catch_6
    move-exception v1

    goto :goto_6

    .line 135
    :cond_4
    :goto_5
    nop

    .line 137
    :goto_6
    if-eqz p0, :cond_3

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_3

    .line 141
    :goto_7
    return-object v0

    .line 132
    :catchall_2
    move-exception v0

    move-object v1, v2

    .line 133
    :goto_8
    if-eqz v1, :cond_5

    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_9

    .line 134
    :catch_7
    move-exception v1

    goto :goto_a

    .line 135
    :cond_5
    :goto_9
    nop

    .line 137
    :goto_a
    if-eqz p0, :cond_6

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_b

    .line 138
    :catch_8
    move-exception p0

    goto :goto_c

    .line 139
    :cond_6
    :goto_b
    nop

    .line 140
    :goto_c
    throw v0
.end method

.method public static normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 145
    const-string v0, ""

    if-nez p0, :cond_0

    .line 146
    return-object v0

    .line 148
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 149
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 150
    return-object v0

    .line 152
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 153
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 157
    :cond_2
    const-string v0, "//get.php?"

    const-string v1, "/get.php?"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 158
    return-object p0
.end method

.method public static saveLocalParentPin(Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;Ljava/lang/String;)V
    .locals 2

    .line 197
    if-nez p0, :cond_0

    .line 198
    return-void

    .line 201
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 202
    const-string v0, "status"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 203
    const/16 v0, 0xbb8

    invoke-virtual {p0, p1, v0}, Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 206
    goto :goto_0

    .line 204
    :catch_0
    move-exception p0

    .line 205
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 207
    :goto_0
    return-void
.end method

.method public static saveLocalPlaylist(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 163
    if-nez p0, :cond_0

    .line 164
    return-void

    .line 167
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    .line 168
    if-eqz v0, :cond_2

    .line 169
    iget-object v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    if-nez v1, :cond_1

    .line 170
    invoke-static {v0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    .line 172
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    if-nez v0, :cond_2

    .line 173
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0}, Lcom/flextv/livestore/models/AppInfoModel;->getResult()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    .line 176
    :cond_2
    nop

    .line 177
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

    .line 178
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

    .line 180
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

    .line 181
    :goto_0
    invoke-static {p3}, Lcom/iboupdate/StandaloneHelper;->normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 183
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 184
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    const-string p1, "name"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 186
    const-string p1, "url"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 187
    const/16 p1, 0x3e8

    invoke-virtual {p0, v0, p1}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    goto :goto_1

    .line 188
    :catch_0
    move-exception p1

    .line 189
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 190
    iget-object p2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    if-eqz p2, :cond_6

    .line 191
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

    .line 194
    :cond_6
    :goto_1
    return-void
.end method

.method public static showThemePicker(Landroidx/fragment/app/FragmentActivity;)V
    .locals 9

    .line 210
    const-string v0, "fragment_theme_picker"

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    .line 214
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v2

    .line 215
    invoke-virtual {v2}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 216
    nop

    .line 218
    const/16 v4, 0x1a

    const/4 v5, 0x1

    :try_start_1
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 219
    if-lt v3, v5, :cond_1

    if-gt v3, v4, :cond_1

    .line 220
    sub-int/2addr v3, v5

    goto :goto_0

    .line 223
    :cond_1
    const/4 v3, 0x0

    :goto_0
    goto :goto_1

    .line 222
    :catch_0
    move-exception v3

    const/4 v3, 0x0

    .line 225
    :goto_1
    :try_start_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 226
    nop

    :goto_2
    if-gt v5, v4, :cond_2

    .line 227
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Tema "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 230
    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v4

    .line 231
    invoke-virtual {v4, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 232
    return-void

    .line 234
    :cond_3
    const-string v5, "Escolher Tema (1 a 26)"

    new-instance v7, Lcom/iboupdate/StandaloneHelper$1;

    invoke-direct {v7, v2, p0}, Lcom/iboupdate/StandaloneHelper$1;-><init>(Lcom/flextv/livestore/models/AppInfoModel;Landroidx/fragment/app/FragmentActivity;)V

    invoke-static {p0, v6, v5, v3, v7}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->newInstance(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;ILcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment$ItemPositionListener;)Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;

    move-result-object v2

    .line 258
    invoke-virtual {v2, v4, v0}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 262
    goto :goto_3

    .line 259
    :catch_1
    move-exception v0

    .line 260
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 261
    const-string v0, "Erro ao abrir seletor de temas"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 263
    :goto_3
    return-void

    .line 211
    :cond_4
    :goto_4
    return-void
.end method
