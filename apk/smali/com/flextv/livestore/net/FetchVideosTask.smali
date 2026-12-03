.class public Lcom/flextv/livestore/net/FetchVideosTask;
.super Lcom/flextv/livestore/net/NetworkTask;
.source "FetchVideosTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flextv/livestore/net/NetworkTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lcom/flextv/livestore/models/MovieModel;",
        ">;>;"
    }
.end annotation


# instance fields
.field private command:Lcom/flextv/livestore/net/LoadVideosCommand;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/flextv/livestore/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/flextv/livestore/net/LoadVideosCommand;

    invoke-direct {v0}, Lcom/flextv/livestore/net/LoadVideosCommand;-><init>()V

    iput-object v0, p0, Lcom/flextv/livestore/net/FetchVideosTask;->command:Lcom/flextv/livestore/net/LoadVideosCommand;

    .line 2
    invoke-virtual {v0}, Lcom/flextv/livestore/net/LoadVideosCommand;->execute()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public final onPreExecute()V
    .locals 0

    return-void
.end method
