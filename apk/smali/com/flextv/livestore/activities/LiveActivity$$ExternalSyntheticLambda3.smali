.class public final synthetic Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    iput p2, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->$r8$classId:I

    iput-object p1, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/dlgfragment/RenameGroupDlgFragment;

    check-cast p1, Lcom/flextv/livestore/apps/SideMenu;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/dlgfragment/RenameGroupDlgFragment;->$r8$lambda$1ftwaUADSrdcEOmXHhDQE5thhHs(Lcom/flextv/livestore/dlgfragment/RenameGroupDlgFragment;Lcom/flextv/livestore/apps/SideMenu;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_1
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/dlgfragment/GroupDlgFragment;

    check-cast p1, Lcom/flextv/livestore/models/CategoryModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/dlgfragment/GroupDlgFragment;->$r8$lambda$sRE_NL05jNyDODkYHnL75mN9iQs(Lcom/flextv/livestore/dlgfragment/GroupDlgFragment;Lcom/flextv/livestore/models/CategoryModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_2
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;

    check-cast p1, Lcom/flextv/livestore/apps/SideMenu;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;->$r8$lambda$v6FfRZYiATCrgzRjn0cUuBGSWnk(Lcom/flextv/livestore/dlgfragment/ConnectDlgFragment;Lcom/flextv/livestore/apps/SideMenu;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_3
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;

    check-cast p1, Lcom/flextv/livestore/models/CategoryModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;->$r8$lambda$sAktqpwTiCI3sj8juQRlb_Qmy70(Lcom/flextv/livestore/activities/mobile/LiveMobileActivity;Lcom/flextv/livestore/models/CategoryModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_4
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/SettingActivity;

    check-cast p1, Lcom/flextv/livestore/apps/SideMenu;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/SettingActivity;->$r8$lambda$qzpzr8dBmvkedgqEn03FiK3gdB8(Lcom/flextv/livestore/activities/SettingActivity;Lcom/flextv/livestore/apps/SideMenu;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_5
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/SeriesPlayerActivity;

    check-cast p1, Lcom/flextv/livestore/models/EpisodeModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/SeriesPlayerActivity;->$r8$lambda$m63peXoe86VFGSvqpVvhJwHKmuU(Lcom/flextv/livestore/activities/SeriesPlayerActivity;Lcom/flextv/livestore/models/EpisodeModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_6
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/SeriesActivity;

    check-cast p1, Lcom/flextv/livestore/models/CategoryModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/SeriesActivity;->$r8$lambda$cOuejeXaUZ504BXup5fEl1WvuqU(Lcom/flextv/livestore/activities/SeriesActivity;Lcom/flextv/livestore/models/CategoryModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_7
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/MovieInfoActivity;

    check-cast p1, Lcom/flextv/livestore/models/CastModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/MovieInfoActivity;->$r8$lambda$a71c1lJ8nopVBKizll0oN3LGYrk(Lcom/flextv/livestore/activities/MovieInfoActivity;Lcom/flextv/livestore/models/CastModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_8
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/MovieActivity;

    check-cast p1, Lcom/flextv/livestore/models/CategoryModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/MovieActivity;->$r8$lambda$qYzR4cnYICYOCHtKJTkFYn8VpEA(Lcom/flextv/livestore/activities/MovieActivity;Lcom/flextv/livestore/models/CategoryModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_9
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/ChangePlaylistActivity;

    check-cast p1, Lcom/flextv/livestore/models/AppInfoModel$UrlModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/ChangePlaylistActivity;->$r8$lambda$XC-dUZZKq-s_m-7s7472HM40lW8(Lcom/flextv/livestore/activities/ChangePlaylistActivity;Lcom/flextv/livestore/models/AppInfoModel$UrlModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_a
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/AddGroupActivity;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/AddGroupActivity;->$r8$lambda$I3ntboaQjamQa4z8sBm_9oyAZss(Lcom/flextv/livestore/activities/AddGroupActivity;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_b
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/activities/LiveActivity;

    check-cast p1, Lcom/flextv/livestore/models/CategoryModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/activities/LiveActivity;->$r8$lambda$0c2Foi9KeP9qVylPh0i8pqrXSO0(Lcom/flextv/livestore/activities/LiveActivity;Lcom/flextv/livestore/models/CategoryModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :goto_0
    iget-object v0, p0, Lcom/flextv/livestore/activities/LiveActivity$$ExternalSyntheticLambda3;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/flextv/livestore/dlgfragment/SearchChannelDlgFragment;

    check-cast p1, Lcom/flextv/livestore/models/EPGChannel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-static {v0, p1, p2, p3}, Lcom/flextv/livestore/dlgfragment/SearchChannelDlgFragment;->$r8$lambda$zoCDtnEHLgf3tnaYShskUjD79sI(Lcom/flextv/livestore/dlgfragment/SearchChannelDlgFragment;Lcom/flextv/livestore/models/EPGChannel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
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
