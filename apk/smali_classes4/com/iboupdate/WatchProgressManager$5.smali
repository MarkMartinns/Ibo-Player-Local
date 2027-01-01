.class Lcom/iboupdate/WatchProgressManager$5;
.super Ljava/lang/Object;
.source "WatchProgressManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$artUrl:Ljava/lang/String;

.field final synthetic val$cleanSub:Ljava/lang/String;

.field final synthetic val$cleanTitle:Ljava/lang/String;

.field final synthetic val$durMs:J

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1052
    iput-object p1, p0, Lcom/iboupdate/WatchProgressManager$5;->val$artUrl:Ljava/lang/String;

    iput p2, p0, Lcom/iboupdate/WatchProgressManager$5;->val$gen:I

    iput-object p3, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanTitle:Ljava/lang/String;

    iput-object p4, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanSub:Ljava/lang/String;

    iput-wide p5, p0, Lcom/iboupdate/WatchProgressManager$5;->val$durMs:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1055
    iget-object v0, p0, Lcom/iboupdate/WatchProgressManager$5;->val$artUrl:Ljava/lang/String;

    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->access$000(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 1056
    if-eqz v6, :cond_0

    iget v0, p0, Lcom/iboupdate/WatchProgressManager$5;->val$gen:I

    invoke-static {}, Lcom/iboupdate/WatchProgressManager;->access$100()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 1057
    const-class v7, Lcom/iboupdate/WatchProgressManager;

    monitor-enter v7

    .line 1058
    :try_start_0
    invoke-static {v6}, Lcom/iboupdate/WatchProgressManager;->access$202(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1059
    iget-object v1, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanSub:Ljava/lang/String;

    iget-wide v3, p0, Lcom/iboupdate/WatchProgressManager$5;->val$durMs:J

    iget-object v5, p0, Lcom/iboupdate/WatchProgressManager$5;->val$artUrl:Ljava/lang/String;

    invoke-static/range {v1 .. v6}, Lcom/iboupdate/WatchProgressManager;->access$300(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 1060
    monitor-exit v7

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 1062
    :cond_0
    :goto_0
    return-void
.end method
