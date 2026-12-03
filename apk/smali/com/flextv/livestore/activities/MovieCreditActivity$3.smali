.class Lcom/flextv/livestore/activities/MovieCreditActivity$3;
.super Ljava/lang/Object;
.source "MovieCreditActivity.java"

# interfaces
.implements Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter$ItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/flextv/livestore/activities/MovieCreditActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lcom/flextv/livestore/activities/MovieCreditActivity;


# direct methods
.method public constructor <init>(Lcom/flextv/livestore/activities/MovieCreditActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/flextv/livestore/activities/MovieCreditActivity$3;->this$0:Lcom/flextv/livestore/activities/MovieCreditActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusPosition(Lcom/flextv/livestore/models/MovieCreditModel;I)V
    .locals 0

    iget-object p2, p0, Lcom/flextv/livestore/activities/MovieCreditActivity$3;->this$0:Lcom/flextv/livestore/activities/MovieCreditActivity;

    invoke-static {p2, p1}, Lcom/flextv/livestore/activities/MovieCreditActivity;->access$100(Lcom/flextv/livestore/activities/MovieCreditActivity;Lcom/flextv/livestore/models/MovieCreditModel;)V

    return-void
.end method

.method public onItemClick(Lcom/flextv/livestore/models/MovieCreditModel;I)V
    .locals 0

    iget-object p2, p0, Lcom/flextv/livestore/activities/MovieCreditActivity$3;->this$0:Lcom/flextv/livestore/activities/MovieCreditActivity;

    invoke-static {p2, p1}, Lcom/flextv/livestore/activities/MovieCreditActivity;->access$100(Lcom/flextv/livestore/activities/MovieCreditActivity;Lcom/flextv/livestore/models/MovieCreditModel;)V

    return-void
.end method
