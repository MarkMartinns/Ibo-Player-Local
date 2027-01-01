.class Lcom/iboupdate/WatchProgressManager$5;
.super Ljava/lang/Object;
.source "WatchProgressManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/WatchProgressManager;->publishMediaSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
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

.field final synthetic val$mediaId:Ljava/lang/String;

.field final synthetic val$mediaUri:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1092
    iput-object p1, p0, Lcom/iboupdate/WatchProgressManager$5;->val$artUrl:Ljava/lang/String;

    iput p2, p0, Lcom/iboupdate/WatchProgressManager$5;->val$gen:I

    iput-object p3, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanTitle:Ljava/lang/String;

    iput-object p4, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanSub:Ljava/lang/String;

    iput-wide p5, p0, Lcom/iboupdate/WatchProgressManager$5;->val$durMs:J

    iput-object p7, p0, Lcom/iboupdate/WatchProgressManager$5;->val$mediaId:Ljava/lang/String;

    iput-object p8, p0, Lcom/iboupdate/WatchProgressManager$5;->val$mediaUri:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1095
    iget-object v0, p0, Lcom/iboupdate/WatchProgressManager$5;->val$artUrl:Ljava/lang/String;

    invoke-static {v0}, Lcom/iboupdate/WatchProgressManager;->access$000(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 1096
    if-eqz v6, :cond_0

    iget v0, p0, Lcom/iboupdate/WatchProgressManager$5;->val$gen:I

    invoke-static {}, Lcom/iboupdate/WatchProgressManager;->access$100()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 1097
    const-class v0, Lcom/iboupdate/WatchProgressManager;

    monitor-enter v0

    .line 1098
    :try_start_0
    invoke-static {v6}, Lcom/iboupdate/WatchProgressManager;->access$202(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1099
    iget-object v1, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/iboupdate/WatchProgressManager$5;->val$cleanSub:Ljava/lang/String;

    iget-wide v3, p0, Lcom/iboupdate/WatchProgressManager$5;->val$durMs:J

    iget-object v5, p0, Lcom/iboupdate/WatchProgressManager$5;->val$artUrl:Ljava/lang/String;

    iget-object v7, p0, Lcom/iboupdate/WatchProgressManager$5;->val$mediaId:Ljava/lang/String;

    iget-object v8, p0, Lcom/iboupdate/WatchProgressManager$5;->val$mediaUri:Ljava/lang/String;

    invoke-static/range {v1 .. v8}, Lcom/iboupdate/WatchProgressManager;->access$300(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)V

    .line 1100
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 1102
    :cond_0
    :goto_0
    return-void
.end method
