.class public final synthetic Lcom/flextv/livestore/activities/LiveChannelActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;
.implements Lcom/flextv/livestore/dlgfragment/LiveSearchDlgFragment$SelectCurrentChannelListener;
.implements Lcom/flextv/livestore/helper/RealmChangeItemListener;


# instance fields
.field public final synthetic f$0:Lcom/flextv/livestore/activities/LiveChannelActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/flextv/livestore/activities/LiveChannelActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/flextv/livestore/activities/LiveChannelActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/LiveChannelActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveChannelActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/LiveChannelActivity;

    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-static {v0, p1}, Lcom/flextv/livestore/activities/LiveChannelActivity;->$r8$lambda$iWo-LsL4WMCXLWxxtbh5FvuLOgM(Lcom/flextv/livestore/activities/LiveChannelActivity;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public final onItemChanged()V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveChannelActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/LiveChannelActivity;

    invoke-static {v0}, Lcom/flextv/livestore/activities/LiveChannelActivity;->$r8$lambda$pJ0ViEHx-xntMgfGYtoKv-FwBPc(Lcom/flextv/livestore/activities/LiveChannelActivity;)V

    return-void
.end method

.method public final onSelectCurrentChannel(Lcom/flextv/livestore/models/EPGChannel;)V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveChannelActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/LiveChannelActivity;

    invoke-static {v0, p1}, Lcom/flextv/livestore/activities/LiveChannelActivity;->$r8$lambda$C9Naf1vpjmYQntabwSQAt2uAMYE(Lcom/flextv/livestore/activities/LiveChannelActivity;Lcom/flextv/livestore/models/EPGChannel;)V

    return-void
.end method
