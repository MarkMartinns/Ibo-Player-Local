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

    .line 29
    const/4 v0, 0x0

    sput-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;
    .locals 7

    .line 32
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-direct {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 33
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceAppInfo()Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v1

    .line 34
    nop

    .line 36
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 38
    nop

    .line 56
    const-class v4, Lcom/flextv/livestore/models/AppInfoModel;

    const-string v5, "{\"mac_registered\":true,\"is_google_pay\":true,\"is_trial\":0,\"expire_date\":\"2099-12-31\",\"mac_address\":\"PLAYER-LOCAL\",\"device_key\":\"INDEPENDENTE\",\"pin\":\"0000\",\"parent_control\":\"0000\",\"parent_synced\":1,\"price\":\"0\",\"app_version\":\"4.4\",\"apk_link\":\"\",\"home_url1\":\"\",\"home_url2\":\"\",\"theme\":\"1\",\"urls\":[]}"

    invoke-virtual {v1, v5, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flextv/livestore/models/AppInfoModel;

    .line 57
    const/4 v4, 0x1

    goto :goto_0

    .line 36
    :cond_0
    const/4 v4, 0x0

    .line 60
    :goto_0
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    .line 61
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getExpiredDate()Ljava/lang/String;

    move-result-object v5

    const-string v6, "2034-03-26"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 62
    :cond_1
    const-string v4, "2099-12-31"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setExpiredDate(Ljava/lang/String;)V

    .line 63
    const/4 v4, 0x1

    .line 65
    :cond_2
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->isIs_google_pay()Z

    move-result v5

    if-nez v5, :cond_3

    .line 66
    invoke-virtual {v1, v2}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_google_pay(Z)V

    .line 67
    const/4 v4, 0x1

    .line 69
    :cond_3
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getIs_trial()I

    move-result v5

    if-eqz v5, :cond_4

    .line 70
    invoke-virtual {v1, v3}, Lcom/flextv/livestore/models/AppInfoModel;->setIs_trial(I)V

    .line 71
    const/4 v4, 0x1

    .line 73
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

    .line 74
    :cond_5
    const-string v4, "1"

    invoke-virtual {v1, v4}, Lcom/flextv/livestore/models/AppInfoModel;->setTheme(Ljava/lang/String;)V

    .line 75
    const/4 v4, 0x1

    .line 78
    :cond_6
    invoke-virtual {v1}, Lcom/flextv/livestore/models/AppInfoModel;->getLanguageModels()Ljava/util/List;

    move-result-object v5

    .line 79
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

    .line 80
    :goto_2
    if-eqz v5, :cond_9

    .line 81
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->loadBundledLanguages(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 82
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_9

    .line 83
    invoke-virtual {v1, p0}, Lcom/flextv/livestore/models/AppInfoModel;->setLanguageModels(Ljava/util/List;)V

    .line 84
    goto :goto_3

    .line 88
    :cond_9
    move v2, v4

    :goto_3
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceLanguageCode()Ljava/lang/String;

    move-result-object p0

    .line 89
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_b

    .line 90
    :cond_a
    const-string p0, "pt"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceLanguageCode(Ljava/lang/String;)V

    .line 92
    :cond_b
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceMacAddress()Ljava/lang/String;

    move-result-object p0

    .line 93
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_d

    .line 94
    :cond_c
    const-string p0, "PLAYER-LOCAL"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceMacAddress(Ljava/lang/String;)V

    .line 96
    :cond_d
    invoke-virtual {v0}, Lcom/flextv/livestore/helper/PreferenceHelper;->getSharedPreferenceDeviceKey()Ljava/lang/String;

    move-result-object p0

    .line 97
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_f

    .line 98
    :cond_e
    const-string p0, "INDEPENDENTE"

    invoke-virtual {v0, p0}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceDeviceKey(Ljava/lang/String;)V

    .line 101
    :cond_f
    if-eqz v2, :cond_10

    .line 102
    invoke-virtual {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceAppInfo(Lcom/flextv/livestore/models/AppInfoModel;)V

    .line 103
    invoke-virtual {v0, v3}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceFirstLunch(Z)V

    .line 105
    :try_start_0
    invoke-static {v1}, Lcom/flextv/livestore/utils/Utils;->saveToFile(Lcom/flextv/livestore/models/AppInfoModel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    goto :goto_4

    .line 106
    :catch_0
    move-exception p0

    .line 109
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

    .line 113
    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 114
    sget-object p0, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;

    return-object p0

    .line 116
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 117
    nop

    .line 118
    nop

    .line 120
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

    .line 121
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 124
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 125
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 127
    :cond_1
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 128
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v4, [Lcom/flextv/livestore/models/LanguageModel;

    invoke-virtual {v3, v1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/flextv/livestore/models/LanguageModel;

    .line 129
    if-eqz v1, :cond_2

    array-length v3, v1

    if-lez v3, :cond_2

    .line 130
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 131
    :try_start_3
    sput-object v3, Lcom/iboupdate/StandaloneHelper;->sCachedLanguages:Ljava/util/List;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v0, v3

    goto :goto_1

    .line 133
    :catch_0
    move-exception v1

    move-object v0, v3

    goto :goto_4

    .line 137
    :cond_2
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 139
    goto :goto_2

    .line 138
    :catch_1
    move-exception v1

    .line 141
    :goto_2
    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    .line 142
    :catch_2
    move-exception p0

    .line 144
    goto :goto_7

    .line 143
    :cond_3
    :goto_3
    goto :goto_7

    .line 133
    :catch_3
    move-exception v1

    goto :goto_4

    .line 136
    :catchall_0
    move-exception v0

    goto :goto_8

    .line 133
    :catch_4
    move-exception v2

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_4

    .line 136
    :catchall_1
    move-exception v0

    move-object p0, v1

    goto :goto_8

    .line 133
    :catch_5
    move-exception p0

    move-object v2, v1

    move-object v1, p0

    move-object p0, v2

    .line 134
    :goto_4
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 137
    if-eqz v2, :cond_4

    :try_start_7
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_5

    .line 138
    :catch_6
    move-exception v1

    goto :goto_6

    .line 139
    :cond_4
    :goto_5
    nop

    .line 141
    :goto_6
    if-eqz p0, :cond_3

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_3

    .line 145
    :goto_7
    return-object v0

    .line 136
    :catchall_2
    move-exception v0

    move-object v1, v2

    .line 137
    :goto_8
    if-eqz v1, :cond_5

    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_9

    .line 138
    :catch_7
    move-exception v1

    goto :goto_a

    .line 139
    :cond_5
    :goto_9
    nop

    .line 141
    :goto_a
    if-eqz p0, :cond_6

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_b

    .line 142
    :catch_8
    move-exception p0

    goto :goto_c

    .line 143
    :cond_6
    :goto_b
    nop

    .line 144
    :goto_c
    throw v0
.end method

.method public static normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 149
    const-string v0, ""

    if-nez p0, :cond_0

    .line 150
    return-object v0

    .line 152
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 153
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 154
    return-object v0

    .line 156
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 157
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 161
    :cond_2
    :goto_0
    const-string v0, "//get.php?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 162
    const-string v1, "/get.php?"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 166
    :cond_3
    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 167
    if-lez v1, :cond_a

    const-string v2, "username="

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    const-string v3, "password="

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 168
    const/4 v4, 0x0

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 169
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 170
    const-string v6, "&"

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 171
    nop

    .line 172
    nop

    .line 173
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 174
    const/4 v7, 0x0

    move-object v8, v7

    const/4 v9, 0x0

    :goto_1
    array-length v10, v1

    if-ge v9, v10, :cond_8

    .line 175
    aget-object v10, v1, v9

    .line 176
    if-eqz v10, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_4

    goto :goto_2

    .line 177
    :cond_4
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .line 178
    if-nez v7, :cond_5

    invoke-virtual {v11, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 179
    move-object v7, v10

    goto :goto_2

    .line 180
    :cond_5
    if-nez v8, :cond_6

    invoke-virtual {v11, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 181
    move-object v8, v10

    goto :goto_2

    .line 183
    :cond_6
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    :cond_7
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 186
    :cond_8
    if-eqz v7, :cond_a

    if-eqz v8, :cond_a

    .line 187
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 188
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

    .line 189
    nop

    :goto_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_9

    .line 190
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 192
    :cond_9
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 195
    :cond_a
    return-object p0
.end method

.method public static saveLocalParentPin(Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;Ljava/lang/String;)V
    .locals 2

    .line 297
    if-nez p0, :cond_0

    .line 298
    return-void

    .line 301
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 302
    const-string v0, "status"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 303
    const/16 v0, 0xbb8

    invoke-virtual {p0, p1, v0}, Lcom/flextv/livestore/dlgfragment/ParentControlDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 306
    goto :goto_0

    .line 304
    :catch_0
    move-exception p0

    .line 305
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 307
    :goto_0
    return-void
.end method

.method public static saveLocalPlaylist(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 263
    if-nez p0, :cond_0

    .line 264
    return-void

    .line 267
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    .line 268
    if-eqz v0, :cond_2

    .line 269
    iget-object v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    if-nez v1, :cond_1

    .line 270
    invoke-static {v0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    .line 272
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    if-nez v0, :cond_2

    .line 273
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->appInfoModel:Lcom/flextv/livestore/models/AppInfoModel;

    invoke-virtual {v0}, Lcom/flextv/livestore/models/AppInfoModel;->getResult()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->urlModelList:Ljava/util/List;

    .line 276
    :cond_2
    nop

    .line 277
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

    .line 278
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

    .line 280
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

    .line 281
    :goto_0
    invoke-static {p3}, Lcom/iboupdate/StandaloneHelper;->normalizePlaylistUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 283
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 284
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    const-string p1, "name"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 286
    const-string p1, "url"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 287
    const/16 p1, 0x3e8

    invoke-virtual {p0, v0, p1}, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->OnGetResponseResult(Lorg/json/JSONObject;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 293
    goto :goto_1

    .line 288
    :catch_0
    move-exception p1

    .line 289
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 290
    iget-object p2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->context:Landroid/content/Context;

    if-eqz p2, :cond_6

    .line 291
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

    .line 294
    :cond_6
    :goto_1
    return-void
.end method

.method public static showThemePicker(Landroidx/fragment/app/FragmentActivity;)V
    .locals 10

    .line 310
    const-string v0, "fragment_theme_picker"

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 314
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/iboupdate/StandaloneHelper;->ensureAppInfo(Landroid/content/Context;)Lcom/flextv/livestore/models/AppInfoModel;

    move-result-object v2

    .line 315
    invoke-virtual {v2}, Lcom/flextv/livestore/models/AppInfoModel;->getTheme()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 316
    nop

    .line 318
    const/16 v4, 0x1a

    const/4 v5, 0x1

    :try_start_1
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 319
    if-lt v3, v5, :cond_1

    if-gt v3, v4, :cond_1

    .line 320
    sub-int/2addr v3, v5

    goto :goto_0

    .line 323
    :cond_1
    const/4 v3, 0x0

    :goto_0
    goto :goto_1

    .line 322
    :catch_0
    move-exception v3

    const/4 v3, 0x0

    .line 325
    :goto_1
    :try_start_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 326
    const/4 v7, 0x1

    :goto_2
    if-gt v7, v4, :cond_4

    .line 327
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

    .line 328
    :goto_3
    add-int/lit8 v9, v7, -0x1

    if-ne v9, v3, :cond_3

    .line 329
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u2713"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 331
    :cond_3
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 334
    :cond_4
    const-string v4, "Selecione o tema (1 - 26)"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 336
    :try_start_3
    invoke-static {p0}, Lcom/flextv/livestore/helper/GetSharedInfo;->getWordModel(Landroid/content/Context;)Lcom/flextv/livestore/models/WordModels;

    move-result-object v5

    .line 337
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

    .line 338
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

    .line 341
    :cond_5
    goto :goto_4

    .line 340
    :catch_1
    move-exception v5

    .line 343
    :goto_4
    :try_start_4
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v5

    .line 344
    invoke-virtual {v5, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 345
    return-void

    .line 347
    :cond_6
    new-instance v7, Lcom/iboupdate/StandaloneHelper$1;

    invoke-direct {v7, v2, p0}, Lcom/iboupdate/StandaloneHelper$1;-><init>(Lcom/flextv/livestore/models/AppInfoModel;Landroidx/fragment/app/FragmentActivity;)V

    invoke-static {p0, v6, v4, v3, v7}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->newInstance(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;ILcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment$ItemPositionListener;)Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;

    move-result-object v2

    .line 371
    invoke-virtual {v2, v5, v0}, Lcom/flextv/livestore/dlgfragment/ExternalPlayerDlgFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 375
    goto :goto_5

    .line 372
    :catch_2
    move-exception v0

    .line 373
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 374
    const-string v0, "Erro ao abrir seletor de temas"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 376
    :goto_5
    return-void

    .line 311
    :cond_7
    :goto_6
    return-void
.end method

.method public static syncAddPlaylistTabUi(Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;)V
    .locals 4

    .line 199
    if-nez p0, :cond_0

    .line 200
    return-void

    .line 203
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_mac_address:Landroid/widget/TextView;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_mac_address:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 204
    :cond_1
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->txt_mac_address:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->txt_mac_address:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 206
    :cond_2
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 207
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 208
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 209
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    .line 210
    :cond_3
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    const-string v2, "Xtream Codes"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 212
    :cond_4
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_xc:Landroid/widget/Button;

    iget-boolean v2, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setSelected(Z)V

    .line 214
    :cond_5
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    const/4 v2, 0x1

    if-eqz v0, :cond_9

    .line 215
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 216
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 217
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 218
    :cond_6
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add_m3u:Landroid/widget/Button;

    const-string v3, "Link M3U"

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 220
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

    .line 222
    :cond_9
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    if-eqz v0, :cond_a

    .line 223
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 224
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 225
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 226
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 227
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_name:Landroid/widget/EditText;

    const-string v3, "Minha Lista"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 229
    :cond_a
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 230
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 231
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->str_url:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 232
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    .line 233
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

    .line 236
    :cond_d
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    if-eqz v0, :cond_f

    .line 237
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 238
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 239
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 240
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 241
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_url:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->is_xc:Z

    if-eqz v1, :cond_e

    .line 242
    const-string v1, "http://servidor:8080"

    goto :goto_2

    .line 243
    :cond_e
    const-string v1, "http://servidor:8080/get.php?username=...&password=..."

    .line 241
    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 245
    :cond_f
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_username:Landroid/widget/EditText;

    if-eqz v0, :cond_10

    .line 246
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_username:Landroid/widget/EditText;

    const-string v1, "Usu\u00e1rio"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 248
    :cond_10
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_password:Landroid/widget/EditText;

    if-eqz v0, :cond_11

    .line 249
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->et_password:Landroid/widget/EditText;

    const-string v1, "Senha"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 251
    :cond_11
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    if-eqz v0, :cond_13

    .line 252
    iget-object v0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 253
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_13

    .line 254
    :cond_12
    iget-object p0, p0, Lcom/flextv/livestore/dlgfragment/AddPlaylistDlgFragment;->btn_add:Landroid/widget/Button;

    const-string v0, "Adicionar Playlist"

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 258
    :cond_13
    goto :goto_3

    .line 257
    :catch_0
    move-exception p0

    .line 259
    :goto_3
    return-void
.end method
