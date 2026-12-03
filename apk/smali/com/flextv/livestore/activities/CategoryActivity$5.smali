.class Lcom/flextv/livestore/activities/CategoryActivity$5;
.super Ljava/lang/Object;
.source "CategoryActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/flextv/livestore/activities/CategoryActivity;->searchCategoryModel(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Lcom/flextv/livestore/models/CategoryModel;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Boolean;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic this$0:Lcom/flextv/livestore/activities/CategoryActivity;


# direct methods
.method public constructor <init>(Lcom/flextv/livestore/activities/CategoryActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/flextv/livestore/models/CategoryModel;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/flextv/livestore/activities/CategoryActivity$5;->invoke(Lcom/flextv/livestore/models/CategoryModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Lcom/flextv/livestore/models/CategoryModel;Ljava/lang/Integer;Ljava/lang/Boolean;)Lkotlin/Unit;
    .locals 2

    .line 2
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 3
    iget-object p3, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p3, Lcom/flextv/livestore/activities/CategoryActivity;->category_position:I

    .line 4
    iget-object p2, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    invoke-virtual {p1}, Lcom/flextv/livestore/models/CategoryModel;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/flextv/livestore/activities/CategoryActivity;->access$100(Lcom/flextv/livestore/activities/CategoryActivity;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 5
    iget-object p2, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    invoke-static {p2, p1}, Lcom/flextv/livestore/activities/CategoryActivity;->access$200(Lcom/flextv/livestore/activities/CategoryActivity;Lcom/flextv/livestore/models/CategoryModel;)V

    goto :goto_0

    .line 6
    :cond_0
    iget-object p2, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    iget-object p3, p2, Lcom/flextv/livestore/activities/CategoryActivity;->preferenceHelper:Lcom/flextv/livestore/helper/PreferenceHelper;

    invoke-static {p2, p1}, Lcom/flextv/livestore/activities/CategoryActivity;->access$300(Lcom/flextv/livestore/activities/CategoryActivity;Lcom/flextv/livestore/models/CategoryModel;)I

    move-result p1

    invoke-virtual {p3, p1}, Lcom/flextv/livestore/helper/PreferenceHelper;->setSharedPreferenceCategoryPos(I)V

    .line 7
    iget-object p1, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    invoke-static {p1}, Lcom/flextv/livestore/helper/GetSharedInfo;->isTVDevice(Landroid/content/Context;)Z

    move-result p1

    const/4 p2, 0x0

    const-string p3, "is_full"

    if-eqz p1, :cond_1

    .line 8
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    const-class v1, Lcom/flextv/livestore/activities/LiveChannelActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 9
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 10
    iget-object p2, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    iget-object p2, p2, Lcom/flextv/livestore/activities/CategoryActivity;->someActivityResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p2, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_0

    .line 11
    :cond_1
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    const-class v1, Lcom/flextv/livestore/activities/mobile/LiveChannelMobileActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 12
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 13
    iget-object p2, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    iget-object p2, p2, Lcom/flextv/livestore/activities/CategoryActivity;->someActivityResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p2, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_0

    .line 14
    :cond_2
    iget-object p1, p0, Lcom/flextv/livestore/activities/CategoryActivity$5;->this$0:Lcom/flextv/livestore/activities/CategoryActivity;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p1, Lcom/flextv/livestore/activities/CategoryActivity;->pre_category_pos:I

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
