.class Lcom/iboupdate/ThemeGalleryDialog$6;
.super Ljava/lang/Object;
.source "ThemeGalleryDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/ThemeGalleryDialog;->show(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cardViews:[Landroid/view/View;

.field final synthetic val$d:F

.field final synthetic val$focusIdx:I

.field final synthetic val$focusRowIdx:I

.field final synthetic val$rowViews:[Landroid/widget/LinearLayout;

.field final synthetic val$scroll:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(I[Landroid/widget/LinearLayout;FLandroid/widget/ScrollView;I[Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 409
    iput p1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusRowIdx:I

    iput-object p2, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$rowViews:[Landroid/widget/LinearLayout;

    iput p3, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$d:F

    iput-object p4, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$scroll:Landroid/widget/ScrollView;

    iput p5, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusIdx:I

    iput-object p6, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$cardViews:[Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 413
    :try_start_0
    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusRowIdx:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusRowIdx:I

    iget-object v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$rowViews:[Landroid/widget/LinearLayout;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$rowViews:[Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusRowIdx:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    .line 414
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$rowViews:[Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusRowIdx:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v0

    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$d:F

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lcom/iboupdate/ThemeGalleryDialog;->access$000(FF)I

    move-result v1

    sub-int/2addr v0, v1

    .line 415
    if-lez v0, :cond_0

    .line 416
    iget-object v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 419
    :cond_0
    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusIdx:I

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusIdx:I

    iget-object v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$cardViews:[Landroid/view/View;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$cardViews:[Landroid/view/View;

    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusIdx:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    .line 420
    iget-object v0, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$cardViews:[Landroid/view/View;

    iget v1, p0, Lcom/iboupdate/ThemeGalleryDialog$6;->val$focusIdx:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 423
    :cond_1
    goto :goto_0

    .line 422
    :catchall_0
    move-exception v0

    .line 424
    :goto_0
    return-void
.end method
