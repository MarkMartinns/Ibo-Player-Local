.class public final Lcom/andyhax/veeepeeen/databinding/FragmentFirstBinding;
.super Ljava/lang/Object;
.source "FragmentFirstBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final buttonFirst:Landroid/widget/Button;

.field private final rootView:Landroidx/core/widget/NestedScrollView;

.field public final textviewFirst:Landroid/widget/TextView;


# direct methods
.method private native constructor <init>(Landroidx/core/widget/NestedScrollView;Landroid/widget/Button;Landroid/widget/TextView;)V
.end method

.method public static native bind(Landroid/view/View;)Lcom/andyhax/veeepeeen/databinding/FragmentFirstBinding;
.end method

.method public static native inflate(Landroid/view/LayoutInflater;)Lcom/andyhax/veeepeeen/databinding/FragmentFirstBinding;
.end method

.method public static native inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/andyhax/veeepeeen/databinding/FragmentFirstBinding;
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/andyhax/veeepeeen/databinding/FragmentFirstBinding;->getRoot()Landroidx/core/widget/NestedScrollView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/core/widget/NestedScrollView;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/andyhax/veeepeeen/databinding/FragmentFirstBinding;->rootView:Landroidx/core/widget/NestedScrollView;

    return-object v0
.end method
