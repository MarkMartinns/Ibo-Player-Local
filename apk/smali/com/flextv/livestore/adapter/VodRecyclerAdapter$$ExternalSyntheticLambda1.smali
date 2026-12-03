.class public final synthetic Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field public final synthetic f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;II)V
    .locals 0

    iput p4, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->$r8$classId:I

    iput-object p1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    iput-object p2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    iput p3, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 3

    iget v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/SeasonRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    check-cast v1, Lcom/flextv/livestore/adapter/SeasonRecyclerAdapter$XCSeasonViewHolder;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/flextv/livestore/adapter/SeasonRecyclerAdapter;->$r8$lambda$OxjGNT2tl0JsDiS1-YScwlSofAk(Lcom/flextv/livestore/adapter/SeasonRecyclerAdapter;Lcom/flextv/livestore/adapter/SeasonRecyclerAdapter$XCSeasonViewHolder;ILandroid/view/View;Z)V

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    check-cast v1, Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter$ChannelHolder;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter;->$r8$lambda$IgYJDI1_tBA62N5Hnw3_G-qwmbw(Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter;Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter$ChannelHolder;ILandroid/view/View;Z)V

    return-void

    :pswitch_2
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/DateRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    check-cast v1, Lcom/flextv/livestore/adapter/DateRecyclerAdapter$XCDateViewHolder;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/flextv/livestore/adapter/DateRecyclerAdapter;->$r8$lambda$V6deZ2nuwTReW7idk1LP3Uz5uHk(Lcom/flextv/livestore/adapter/DateRecyclerAdapter;Lcom/flextv/livestore/adapter/DateRecyclerAdapter$XCDateViewHolder;ILandroid/view/View;Z)V

    return-void

    :pswitch_3
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    check-cast v1, Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter$ChannelHolder;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter;->$r8$lambda$H5wj0WTme5g_Td-aqVmt02Rmp78(Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter;Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter$ChannelHolder;ILandroid/view/View;Z)V

    return-void

    :pswitch_4
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    check-cast v1, Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter$CategoryHolder;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter;->$r8$lambda$iFX1U9yZkXDccSNvS5FRzqu7Rvk(Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter;Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter$CategoryHolder;ILandroid/view/View;Z)V

    return-void

    :pswitch_5
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    check-cast v1, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$VodViewHolder;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/flextv/livestore/adapter/VodRecyclerAdapter;->$r8$lambda$QPzrODgqUGqNrW0sfVjdnp-BDxo(Lcom/flextv/livestore/adapter/VodRecyclerAdapter;Lcom/flextv/livestore/adapter/VodRecyclerAdapter$VodViewHolder;ILandroid/view/View;Z)V

    return-void

    :goto_0
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    check-cast v1, Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter$VodViewHolder;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda1;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter;->$r8$lambda$F0hXpIWnua5VbtABtdg1GAZMAx4(Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter;Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter$VodViewHolder;ILandroid/view/View;Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
