.class public final synthetic Lcom/flextv/livestore/activities/mobile/LiveMobileActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;
.implements Lcom/flextv/livestore/dlgfragment/LiveSearchDlgFragment$SelectCurrentChannelListener;
.implements Lcom/flextv/livestore/helper/RealmChangeItemListener;


# instance fields
.field public final synthetic f$0:Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;

    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-static {v0, p1}, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;->$r8$lambda$Yobmr7MakffYJM_PFoWZWyYFjp8(Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public final onItemChanged()V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;

    invoke-static {v0}, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;->$r8$lambda$H12dY3oqmXrHXah5hx3XS4V5t8c(Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;)V

    return-void
.end method

.method public final onSelectCurrentChannel(Lcom/flextv/livestore/models/EPGChannel;)V
    .locals 1

    iget-object v0, p0, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity$$ExternalSyntheticLambda0;->f$0:Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;

    invoke-static {v0, p1}, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;->$r8$lambda$MKgtMHVBjo00_-FTDGh_OuRrZIM(Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;Lcom/flextv/livestore/models/EPGChannel;)V

    return-void
.end method
