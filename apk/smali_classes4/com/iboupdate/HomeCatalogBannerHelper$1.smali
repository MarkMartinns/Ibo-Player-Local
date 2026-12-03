.class Lcom/iboupdate/HomeCatalogBannerHelper$1;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->attachOrRefresh(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$catalogBox:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$catalogBox:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 119
    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$1;->val$catalogBox:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V

    .line 121
    :cond_0
    return-void
.end method
