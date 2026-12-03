.class public final synthetic Lcom/flextv/livestore/remote/GetSubtitleDataRequest$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/volley/Response$Listener;
.implements Lcom/android/volley/Response$ErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/flextv/livestore/remote/GetSubtitleDataRequest;


# direct methods
.method public synthetic constructor <init>(Lcom/flextv/livestore/remote/GetSubtitleDataRequest;)V
    .locals 0

    iput-object p1, p0, Lcom/flextv/livestore/remote/GetSubtitleDataRequest$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/remote/GetSubtitleDataRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/remote/GetSubtitleDataRequest$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/remote/GetSubtitleDataRequest;

    invoke-static {v0, p1}, Lcom/flextv/livestore/remote/GetSubtitleDataRequest;->$r8$lambda$kj-32A8_2Lc004dcZ0knXOqTiPk(Lcom/flextv/livestore/remote/GetSubtitleDataRequest;Lcom/android/volley/VolleyError;)V

    return-void
.end method

.method public final onResponse(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/remote/GetSubtitleDataRequest$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/remote/GetSubtitleDataRequest;

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/flextv/livestore/remote/GetSubtitleDataRequest;->$r8$lambda$WtRsrbPl6ppxTRHX7m8lc-o4mOE(Lcom/flextv/livestore/remote/GetSubtitleDataRequest;Lorg/json/JSONObject;)V

    return-void
.end method
