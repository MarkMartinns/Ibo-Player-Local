.class public Lcom/andyhax/veeepeeen/ui/login/LoginViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "LoginViewModel.java"


# instance fields
.field private loginFormState:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Lcom/andyhax/veeepeeen/ui/login/LoginFormState;",
            ">;"
        }
    .end annotation
.end field

.field private loginResult:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Lcom/andyhax/veeepeeen/ui/login/LoginResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method native constructor <init>()V
.end method

.method private native isPasswordValid(Ljava/lang/String;)Z
.end method

.method private native isUserNameValid(Ljava/lang/String;)Z
.end method


# virtual methods
.method native getLoginFormState()Landroidx/lifecycle/LiveData;
.end method

.method native getLoginResult()Landroidx/lifecycle/LiveData;
.end method

.method public native login(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public native loginDataChanged(Ljava/lang/String;Ljava/lang/String;)V
.end method
