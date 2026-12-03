.class public final synthetic Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;II)V
    .locals 0

    .line 1
    iput p5, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    iput-object p2, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    iput p4, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;Ljava/lang/Object;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 2
    iput p5, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    iput-object p2, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iput p3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 7

    iget v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/CategoryModel;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter$LiveHomeViewHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter;->$r8$lambda$_WTImd2dUHzQUMIV6osjy6zOcTU(Lcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter;Lcom/flextv/livestore/models/CategoryModel;ILcom/flextv/livestore/adapter/RecyclerVodCategoryAdapter$LiveHomeViewHolder;Landroid/view/View;Z)V

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/SeriesModel;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter$LiveHomeViewHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter;->$r8$lambda$qkqk_e8RGFqUR9VWI4brc6QHofk(Lcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter;Lcom/flextv/livestore/models/SeriesModel;ILcom/flextv/livestore/adapter/RecyclerSeriesHomeAdapter$LiveHomeViewHolder;Landroid/view/View;Z)V

    return-void

    :pswitch_2
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/EPGChannel;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter$LiveHomeViewHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter;->$r8$lambda$9zoX_wsYyBcRLLVyJ-gnWzZ70mg(Lcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter;Lcom/flextv/livestore/models/EPGChannel;ILcom/flextv/livestore/adapter/RecyclerLiveHomeAdapter$LiveHomeViewHolder;Landroid/view/View;Z)V

    return-void

    :pswitch_3
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter$LiveChannelViewHolder;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/flextv/livestore/models/EPGChannel;

    iget v4, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter;->$r8$lambda$cDVzNLLvT_TvwGVVBqRsefzKU5c(Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter;Lcom/flextv/livestore/adapter/RecyclerLiveChannelAdapter$LiveChannelViewHolder;Lcom/flextv/livestore/models/EPGChannel;ILandroid/view/View;Z)V

    return-void

    :pswitch_4
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter$LiveHomeViewHolder;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/flextv/livestore/models/CategoryModel;

    iget v4, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter;->$r8$lambda$levUosoITEWs1UHOPmxJWz6_14o(Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter;Lcom/flextv/livestore/adapter/RecyclerLiveCategoryAdapter$LiveHomeViewHolder;Lcom/flextv/livestore/models/CategoryModel;ILandroid/view/View;Z)V

    return-void

    :pswitch_5
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/ProgramRecyclerAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/CatchUpEpg;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/ProgramRecyclerAdapter$XCProgramViewHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/ProgramRecyclerAdapter;->$r8$lambda$95y582HNlJv04GmLcOVgdh9rKys(Lcom/flextv/livestore/adapter/ProgramRecyclerAdapter;Lcom/flextv/livestore/models/CatchUpEpg;ILcom/flextv/livestore/adapter/ProgramRecyclerAdapter$XCProgramViewHolder;Landroid/view/View;Z)V

    return-void

    :pswitch_6
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter$VodViewHolder;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/flextv/livestore/models/MovieCreditModel;

    iget v4, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter;->$r8$lambda$j0NdT8anAYFPwQpNNmmZfDKi0pQ(Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter;Lcom/flextv/livestore/adapter/MovieCreditRecyclerAdapter$VodViewHolder;Lcom/flextv/livestore/models/MovieCreditModel;ILandroid/view/View;Z)V

    return-void

    :pswitch_7
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/EpisodeRecyclerAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/EpisodeModel;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/EpisodeRecyclerAdapter$XCEpisodeViewHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/EpisodeRecyclerAdapter;->$r8$lambda$BKt6I2IPqDI59trjN3P6Le8gckM(Lcom/flextv/livestore/adapter/EpisodeRecyclerAdapter;Lcom/flextv/livestore/models/EpisodeModel;ILcom/flextv/livestore/adapter/EpisodeRecyclerAdapter$XCEpisodeViewHolder;Landroid/view/View;Z)V

    return-void

    :pswitch_8
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/EpisodeModel;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter$EpisodeViewHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter;->$r8$lambda$iV5D88CAxRBGmREuU41pVEuhzjQ(Lcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter;Lcom/flextv/livestore/models/EpisodeModel;ILcom/flextv/livestore/adapter/EpisodeHorizontalRecyclerAdapter$EpisodeViewHolder;Landroid/view/View;Z)V

    return-void

    :pswitch_9
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/CastRecyclerAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/CastModel;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$VodStalkerHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/CastRecyclerAdapter;->$r8$lambda$AKu8CPbcZC5kDuH-WZC2mV_hdU8(Lcom/flextv/livestore/adapter/CastRecyclerAdapter;Lcom/flextv/livestore/models/CastModel;ILcom/flextv/livestore/adapter/CastRecyclerAdapter$VodStalkerHolder;Landroid/view/View;Z)V

    return-void

    :goto_0
    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-object v1, v0

    check-cast v1, Lcom/flextv/livestore/adapter/RecyclerVodHomeAdapter;

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/flextv/livestore/models/MovieModel;

    iget v3, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$2:I

    iget-object v0, p0, Lcom/flextv/livestore/adapter/CastRecyclerAdapter$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/flextv/livestore/adapter/RecyclerVodHomeAdapter$LiveHomeViewHolder;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcom/flextv/livestore/adapter/RecyclerVodHomeAdapter;->$r8$lambda$CKwfSAWDU16n9bYsyzjSJsaiWQU(Lcom/flextv/livestore/adapter/RecyclerVodHomeAdapter;Lcom/flextv/livestore/models/MovieModel;ILcom/flextv/livestore/adapter/RecyclerVodHomeAdapter$LiveHomeViewHolder;Landroid/view/View;Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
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
