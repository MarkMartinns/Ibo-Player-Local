.class public final synthetic Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;ILjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    iput p2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iput p4, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    iput-object p2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    iput p3, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/RecyclerVodHomeAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/MovieModel;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/RecyclerVodHomeAdapter;->$r8$lambda$xvavaHMTtIG8xy3c8luTo0NnB10(Lcom/flextv/livestore/adapter/RecyclerVodHomeAdapter;Lcom/flextv/livestore/models/MovieModel;ILandroid/view/View;)V

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/CategoryModel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter;->$r8$lambda$sLqSJJMu6rBS78w_cj--HiuT4o0(Lcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter;ILcom/flextv/livestore/models/CategoryModel;Landroid/view/View;)V

    return-void

    :pswitch_2
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/SeriesModel;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter;->$r8$lambda$3VBbiL8Nf0OGE8vDt41L9gLYvhY(Lcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter;Lcom/flextv/livestore/models/SeriesModel;ILandroid/view/View;)V

    return-void

    :pswitch_3
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/EPGChannel;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter;->$r8$lambda$eQMyOW5LjEXR6ZAV6IljoU1AzQc(Lcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter;Lcom/flextv/livestore/models/EPGChannel;ILandroid/view/View;)V

    return-void

    :pswitch_4
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/EPGChannel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter;->$r8$lambda$9XDYmIQApLFpjcKJ8zp8K-vLKFE(Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter;ILcom/flextv/livestore/models/EPGChannel;Landroid/view/View;)V

    return-void

    :pswitch_5
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/CategoryModel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter;->$r8$lambda$o_4syw1BJtE266mdeOAi6mUy2cI(Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter;ILcom/flextv/livestore/models/CategoryModel;Landroid/view/View;)V

    return-void

    :pswitch_6
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/ProgramRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/CatchUpEpg;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/ProgramRecyclerAdapter;->$r8$lambda$0R5UNT636hH5XOur6cFGr-uwgcE(Lcom/flextv/livestore/adapter/ProgramRecyclerAdapter;Lcom/flextv/livestore/models/CatchUpEpg;ILandroid/view/View;)V

    return-void

    :pswitch_7
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/PlayEpisodeRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/EpisodeModel;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/PlayEpisodeRecyclerAdapter;->$r8$lambda$FHPVxpf95YKLGPj739zi4X2xNHU(Lcom/flextv/livestore/adapter/PlayEpisodeRecyclerAdapter;Lcom/flextv/livestore/models/EpisodeModel;ILandroid/view/View;)V

    return-void

    :pswitch_8
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter;->$r8$lambda$3KUMpfqlZNXaHLbJ1pqJ3X5rGto(Lcom/flextv/livestore/adapter/MyChannelRecyclerAdapter;Ljava/lang/String;ILandroid/view/View;)V

    return-void

    :pswitch_9
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/MovieCreditModel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter;->$r8$lambda$4qn0aQ-LqcANbj7cycnozyysLNc(Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter;ILcom/flextv/livestore/models/MovieCreditModel;Landroid/view/View;)V

    return-void

    :pswitch_a
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/EpisodeRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/EpisodeModel;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/EpisodeRecyclerAdapter;->$r8$lambda$Uig1X3lBycOSPz1QQBoKdl9YHFI(Lcom/flextv/livestore/adapter/EpisodeRecyclerAdapter;Lcom/flextv/livestore/models/EpisodeModel;ILandroid/view/View;)V

    return-void

    :pswitch_b
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/EpisodeModel;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter;->$r8$lambda$wYweVQsBoFffyEBi9VG4a6Jisug(Lcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter;Lcom/flextv/livestore/models/EpisodeModel;ILandroid/view/View;)V

    return-void

    :pswitch_c
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/DateRecyclerAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/CatchupModel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/DateRecyclerAdapter;->$r8$lambda$xKXKrtA_oAZ1BGojUMbjDu7tVHI(Lcom/flextv/livestore/adapter/DateRecyclerAdapter;ILcom/flextv/livestore/models/CatchupModel;Landroid/view/View;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter;

    iget-object v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v1, Lcom/flextv/livestore/models/CastModel;

    iget v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/CastRecyclerAdapter;->$r8$lambda$xnY1Xzdp1OZD35rLTVkjMbxvz54(Lcom/flextv/livestore/adapter/CastRecyclerAdapter;Lcom/flextv/livestore/models/CastModel;ILandroid/view/View;)V

    return-void

    :pswitch_e
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/EPGChannel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter;->$r8$lambda$ZVP0bfOUhJHVQDbxay_DormLY2Q(Lcom/flextv/livestore/adapter/AddChannelRecyclerAdapter;ILcom/flextv/livestore/models/EPGChannel;Landroid/view/View;)V

    return-void

    :pswitch_f
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter;->$r8$lambda$UnF74r0zmD_B9Koc1fzXJNBaq_8(Lcom/flextv/livestore/adapter/AddCategoryRecyclerAdapter;ILjava/lang/String;Landroid/view/View;)V

    return-void

    :pswitch_10
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/MovieModel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/VodRecyclerAdapter;->$r8$lambda$2JqtSdbiLzWwxVSoMWdtRv1A3m0(Lcom/flextv/livestore/adapter/VodRecyclerAdapter;ILcom/flextv/livestore/models/MovieModel;Landroid/view/View;)V

    return-void

    :goto_0
    iget-object v0, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    check-cast v0, Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter;

    iget v1, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/flextv/livestore/adapter/VodRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    check-cast v2, Lcom/flextv/livestore/models/SeriesModel;

    invoke-static {v0, v1, v2, p1}, Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter;->$r8$lambda$2uvdjPe5ObnaTB7BW_I9gRRw7tE(Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter;ILcom/flextv/livestore/models/SeriesModel;Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
