.class public final Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;
.super Ljava/lang/Object;
.source "ActivityLoginBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final container:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final imageView:Landroid/widget/ImageView;

.field public final loading:Landroid/widget/ProgressBar;

.field public final login:Landroid/widget/Button;

.field public final password:Landroid/widget/EditText;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final username:Landroid/widget/EditText;


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ProgressBar;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .param p1, "rootView"    # Landroidx/constraintlayout/widget/ConstraintLayout;
    .param p2, "container"    # Landroidx/constraintlayout/widget/ConstraintLayout;
    .param p3, "imageView"    # Landroid/widget/ImageView;
    .param p4, "loading"    # Landroid/widget/ProgressBar;
    .param p5, "login"    # Landroid/widget/Button;
    .param p6, "password"    # Landroid/widget/EditText;
    .param p7, "username"    # Landroid/widget/EditText;

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 62
    iput-object p2, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->container:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 63
    iput-object p3, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->imageView:Landroid/widget/ImageView;

    .line 64
    iput-object p4, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->loading:Landroid/widget/ProgressBar;

    .line 65
    iput-object p5, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->login:Landroid/widget/Button;

    .line 66
    iput-object p6, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->password:Landroid/widget/EditText;

    .line 67
    iput-object p7, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->username:Landroid/widget/EditText;

    .line 68
    return-void
.end method

.method public static native bind(Landroid/view/View;)Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;
.end method

.method public static native inflate(Landroid/view/LayoutInflater;)Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;
.end method

.method public static native inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/andyhax/veeepeeen/databinding/ActivityLoginBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
