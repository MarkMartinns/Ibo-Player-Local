.class Lcom/iboupdate/StandaloneHelper$1;
.super Ljava/lang/Object;
.source "StandaloneHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandaloneHelper;->enhanceHomeForMobile(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$content:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 139
    iput-object p1, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/StandaloneHelper$1;->val$content:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 142
    iget-object v0, p0, Lcom/iboupdate/StandaloneHelper$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/iboupdate/StandaloneHelper$1;->val$content:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/iboupdate/StandaloneHelper;->access$000(Landroid/app/Activity;Landroid/view/ViewGroup;I)V

    .line 143
    return-void
.end method
