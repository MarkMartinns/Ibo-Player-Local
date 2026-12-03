.class Lcom/iboupdate/GithubUpdater$1;
.super Ljava/lang/Object;
.source "GithubUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/GithubUpdater;->checkForUpdate(Landroidx/fragment/app/FragmentActivity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$appContext:Landroid/content/Context;

.field final synthetic val$isManual:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Landroidx/fragment/app/FragmentActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 147
    iput-object p1, p0, Lcom/iboupdate/GithubUpdater$1;->val$appContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/iboupdate/GithubUpdater$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iput-boolean p3, p0, Lcom/iboupdate/GithubUpdater$1;->val$isManual:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    .line 151
    move-object/from16 v1, p0

    const-string v0, "assets"

    const-string v2, "tag_name"

    const-string v3, "N\u00e3o foi poss\u00edvel verificar atualiza\u00e7\u00f5es agora."

    const/4 v4, 0x0

    :try_start_0
    iget-object v5, v1, Lcom/iboupdate/GithubUpdater$1;->val$appContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    iget-object v6, v1, Lcom/iboupdate/GithubUpdater$1;->val$appContext:Landroid/content/Context;

    .line 152
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    .line 153
    iget v6, v5, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 154
    iget-object v7, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v7, :cond_0

    iget-object v5, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v5, "1.0"

    .line 156
    :goto_0
    iget-object v7, v1, Lcom/iboupdate/GithubUpdater$1;->val$appContext:Landroid/content/Context;

    invoke-static {v7, v6}, Lcom/iboupdate/GithubUpdater;->getUpdateInfoUrl(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    .line 157
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v8, :cond_1

    .line 241
    invoke-static {v4}, Lcom/iboupdate/GithubUpdater;->access$502(Z)Z

    .line 158
    return-void

    .line 161
    :cond_1
    :try_start_1
    invoke-static {v7, v6}, Lcom/iboupdate/GithubUpdater;->access$000(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 162
    if-eqz v7, :cond_13

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_2

    goto/16 :goto_b

    .line 167
    :cond_2
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 168
    nop

    .line 169
    nop

    .line 170
    nop

    .line 171
    nop

    .line 174
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v9, "notes"

    const-string v10, "versionName"

    const-string v11, "versionCode"

    const-string v12, ""

    if-eqz v7, :cond_f

    :try_start_2
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f

    .line 175
    invoke-virtual {v8, v2, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 176
    const-string v7, "body"

    invoke-virtual {v8, v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 177
    const-string v13, "v"

    invoke-virtual {v2, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_4

    const-string v13, "V"

    invoke-virtual {v2, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_3

    goto :goto_1

    :cond_3
    move-object v13, v2

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v13, 0x1

    invoke-virtual {v2, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v13

    .line 179
    :goto_2
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 180
    nop

    .line 181
    if-eqz v0, :cond_9

    .line 182
    move-object v14, v12

    move-object v15, v14

    const/4 v8, 0x0

    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v8, v4, :cond_8

    .line 183
    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 184
    if-nez v4, :cond_5

    move-object/from16 v16, v0

    move-object/from16 v17, v7

    goto :goto_4

    .line 185
    :cond_5
    move-object/from16 v16, v0

    const-string v0, "name"

    invoke-virtual {v4, v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 186
    move-object/from16 v17, v7

    const-string v7, "browser_download_url"

    invoke-virtual {v4, v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 187
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v18, v4

    const-string v4, ".apk"

    invoke-virtual {v7, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6

    .line 188
    move-object/from16 v15, v18

    goto :goto_4

    .line 189
    :cond_6
    const-string v4, "version.json"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 190
    move-object/from16 v14, v18

    .line 182
    :cond_7
    :goto_4
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, v16

    move-object/from16 v7, v17

    const/4 v4, 0x0

    goto :goto_3

    :cond_8
    move-object/from16 v17, v7

    goto :goto_5

    .line 181
    :cond_9
    move-object/from16 v17, v7

    move-object v14, v12

    move-object v15, v14

    .line 194
    :goto_5
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-lez v0, :cond_d

    .line 196
    :try_start_3
    invoke-static {v14, v6}, Lcom/iboupdate/GithubUpdater;->access$000(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 197
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_c

    .line 198
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 199
    const/4 v7, 0x0

    invoke-virtual {v4, v11, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 200
    :try_start_4
    invoke-virtual {v4, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 201
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_a

    move-object v13, v0

    .line 202
    :cond_a
    invoke-virtual {v4, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-lez v4, :cond_b

    move-object v7, v0

    goto :goto_6

    :cond_b
    move-object/from16 v7, v17

    goto :goto_6

    .line 205
    :catch_0
    move-exception v0

    goto :goto_7

    .line 206
    :cond_c
    move-object/from16 v7, v17

    const/4 v8, 0x0

    :goto_6
    goto :goto_8

    .line 205
    :catch_1
    move-exception v0

    const/4 v8, 0x0

    :goto_7
    move-object/from16 v7, v17

    goto :goto_8

    .line 194
    :cond_d
    move-object/from16 v7, v17

    const/4 v8, 0x0

    .line 208
    :goto_8
    if-gtz v8, :cond_e

    .line 209
    :try_start_5
    invoke-static {v2, v7}, Lcom/iboupdate/GithubUpdater;->access$200(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 211
    :cond_e
    goto :goto_9

    .line 213
    :cond_f
    const/4 v2, 0x0

    invoke-virtual {v8, v11, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 214
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v10, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 215
    const-string v2, "apk_url"

    invoke-virtual {v8, v2, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 216
    invoke-virtual {v8, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move v8, v0

    .line 219
    :goto_9
    nop

    .line 220
    if-eqz v15, :cond_10

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_10
    move-object v0, v12

    .line 221
    :goto_a
    if-eqz v7, :cond_11

    move-object v12, v7

    .line 223
    :cond_11
    if-le v8, v6, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_12

    .line 224
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/iboupdate/GithubUpdater$1$1;

    invoke-direct {v4, v1, v13, v12, v0}, Lcom/iboupdate/GithubUpdater$1$1;-><init>(Lcom/iboupdate/GithubUpdater$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_c

    .line 234
    :cond_12
    iget-object v0, v1, Lcom/iboupdate/GithubUpdater$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-boolean v2, v1, Lcom/iboupdate/GithubUpdater$1;->val$isManual:Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "O aplicativo j\u00e1 est\u00e1 atualizado (v"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v2, v4}, Lcom/iboupdate/GithubUpdater;->access$100(Landroid/app/Activity;ZLjava/lang/String;)V

    goto :goto_c

    .line 163
    :cond_13
    :goto_b
    iget-object v0, v1, Lcom/iboupdate/GithubUpdater$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-boolean v2, v1, Lcom/iboupdate/GithubUpdater$1;->val$isManual:Z

    invoke-static {v0, v2, v3}, Lcom/iboupdate/GithubUpdater;->access$100(Landroid/app/Activity;ZLjava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 241
    const/4 v2, 0x0

    invoke-static {v2}, Lcom/iboupdate/GithubUpdater;->access$502(Z)Z

    .line 164
    return-void

    .line 241
    :catchall_0
    move-exception v0

    goto :goto_d

    .line 237
    :catch_2
    move-exception v0

    .line 238
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 239
    iget-object v0, v1, Lcom/iboupdate/GithubUpdater$1;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-boolean v2, v1, Lcom/iboupdate/GithubUpdater$1;->val$isManual:Z

    invoke-static {v0, v2, v3}, Lcom/iboupdate/GithubUpdater;->access$100(Landroid/app/Activity;ZLjava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 241
    :goto_c
    const/4 v2, 0x0

    invoke-static {v2}, Lcom/iboupdate/GithubUpdater;->access$502(Z)Z

    .line 242
    nop

    .line 243
    return-void

    .line 241
    :goto_d
    const/4 v2, 0x0

    invoke-static {v2}, Lcom/iboupdate/GithubUpdater;->access$502(Z)Z

    .line 242
    throw v0
.end method
