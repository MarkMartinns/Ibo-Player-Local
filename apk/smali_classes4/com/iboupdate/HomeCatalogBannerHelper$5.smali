.class Lcom/iboupdate/HomeCatalogBannerHelper$5;
.super Ljava/lang/Object;
.source "HomeCatalogBannerHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/HomeCatalogBannerHelper;->makeFilterChip(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;FLjava/lang/String;IZ)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$mode:I


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$box:Landroid/widget/LinearLayout;

    iput p3, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 330
    iget-object p1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$box:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/iboupdate/HomeCatalogBannerHelper$5;->val$mode:I

    invoke-static {p1, v0, v1}, Lcom/iboupdate/HomeCatalogBannerHelper;->access$000(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V

    .line 331
    return-void
.end method
