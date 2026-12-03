.class Lcom/iboupdate/StandalonePlaylistActivity$3;
.super Ljava/lang/Object;
.source "StandalonePlaylistActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandalonePlaylistActivity;->setupRecycler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Lcom/flextv/livestore/models/AppInfoModel$UrlModel;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Boolean;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iboupdate/StandalonePlaylistActivity;


# direct methods
.method constructor <init>(Lcom/iboupdate/StandalonePlaylistActivity;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 191
    check-cast p1, Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/iboupdate/StandalonePlaylistActivity$3;->invoke(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Lcom/flextv/livestore/models/AppInfoModel$UrlModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;
    .locals 1

    .line 194
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 195
    const/4 p3, -0x1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    .line 196
    :goto_0
    if-nez p1, :cond_1

    .line 198
    iget-object p1, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    const/4 p2, 0x1

    invoke-static {p1, p3, p2}, Lcom/iboupdate/StandalonePlaylistActivity;->access$000(Lcom/iboupdate/StandalonePlaylistActivity;IZ)V

    goto :goto_1

    .line 200
    :cond_1
    iget-object p3, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    iput-object p1, p3, Lcom/iboupdate/StandalonePlaylistActivity;->selectedModel:Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    .line 201
    iget-object p3, p0, Lcom/iboupdate/StandalonePlaylistActivity$3;->this$0:Lcom/iboupdate/StandalonePlaylistActivity;

    invoke-static {p3, p1, p2}, Lcom/iboupdate/StandalonePlaylistActivity;->access$100(Lcom/iboupdate/StandalonePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;I)V

    .line 204
    :cond_2
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
