.class Lcom/iboupdate/WatchProgressManager$3;
.super Ljava/lang/Object;
.source "WatchProgressManager.java"

# interfaces
.implements Lcom/flextv/livestore/helper/RealmChangeItemListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/WatchProgressManager;->saveMovieState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 387
    iput-object p1, p0, Lcom/iboupdate/WatchProgressManager$3;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChanged()V
    .locals 2

    .line 391
    :try_start_0
    new-instance v0, Lcom/flextv/livestore/helper/PreferenceHelper;

    iget-object v1, p0, Lcom/iboupdate/WatchProgressManager$3;->val$ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;-><init>(Landroid/content/Context;)V

    .line 392
    invoke-static {}, Lcom/flextv/livestore/helper/RealmController;->with()Lcom/flextv/livestore/helper/RealmController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flextv/livestore/helper/RealmController;->getResumeMovies()Ljava/util/List;

    move-result-object v1

    .line 393
    if-eqz v1, :cond_0

    .line 394
    invoke-virtual {v0, v1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceResumeModel(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 397
    :cond_0
    goto :goto_0

    .line 396
    :catch_0
    move-exception v0

    .line 398
    :goto_0
    return-void
.end method
