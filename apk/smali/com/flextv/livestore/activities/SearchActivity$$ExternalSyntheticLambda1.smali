.class public final synthetic Lcom/flextv/livestore/activities/SearchActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/flextv/livestore/activities/SearchActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/flextv/livestore/activities/SearchActivity;I)V
    .locals 0

    iput p2, p0, Lcom/flextv/livestore/activities/SearchActivity$$ExternalSyntheticLambda1;->$r8$classId:I

    iput-object p1, p0, Lcom/flextv/livestore/activities/SearchActivity$$ExternalSyntheticLambda1;->f$0:Lcom/flextv/livestore/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/flextv/livestore/activities/SearchActivity$$ExternalSyntheticLambda1;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flextv/livestore/activities/SearchActivity$$ExternalSyntheticLambda1;->f$0:Lcom/flextv/livestore/activities/SearchActivity;

    check-cast p1, Lcom/flextv/livestore/models/MovieModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/SearchActivity;->$r8$lambda$evbZpc83waeM76hmuulyk93WGBs(Lcom/flextv/livestore/activities/SearchActivity;Lcom/flextv/livestore/models/MovieModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_1
    iget-object v0, p0, Lcom/flextv/livestore/activities/SearchActivity$$ExternalSyntheticLambda1;->f$0:Lcom/flextv/livestore/activities/SearchActivity;

    check-cast p1, Lcom/flextv/livestore/models/EPGChannel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/SearchActivity;->$r8$lambda$HwefPntTKvrh2EatWf3XgtHBVnI(Lcom/flextv/livestore/activities/SearchActivity;Lcom/flextv/livestore/models/EPGChannel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :goto_0
    iget-object v0, p0, Lcom/flextv/livestore/activities/SearchActivity$$ExternalSyntheticLambda1;->f$0:Lcom/flextv/livestore/activities/SearchActivity;

    check-cast p1, Lcom/flextv/livestore/models/SeriesModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/SearchActivity;->$r8$lambda$thFBuknM4Gb9VeALDkt34fL91XA(Lcom/flextv/livestore/activities/SearchActivity;Lcom/flextv/livestore/models/SeriesModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
