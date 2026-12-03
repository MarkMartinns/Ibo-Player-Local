.class Lcom/iboupdate/StandaloneHelper$2;
.super Ljava/lang/Object;
.source "StandaloneHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/StandaloneHelper;->applyHomeMobileScale(Landroid/app/Activity;Landroid/view/ViewGroup;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$attempt:I

.field final synthetic val$content:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lcom/iboupdate/StandaloneHelper$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/iboupdate/StandaloneHelper$2;->val$content:Landroid/view/ViewGroup;

    iput p3, p0, Lcom/iboupdate/StandaloneHelper$2;->val$attempt:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/iboupdate/StandaloneHelper$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/iboupdate/StandaloneHelper$2;->val$content:Landroid/view/ViewGroup;

    iget v2, p0, Lcom/iboupdate/StandaloneHelper$2;->val$attempt:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/iboupdate/StandaloneHelper;->access$000(Landroid/app/Activity;Landroid/view/ViewGroup;I)V

    .line 167
    return-void
.end method
