.class Lcom/andyhax/veeepeeen/ui/login/LoginActivity$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/andyhax/veeepeeen/ui/login/LoginActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/Observer<",
        "Lcom/andyhax/veeepeeen/ui/login/LoginFormState;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/andyhax/veeepeeen/ui/login/LoginActivity;

.field final synthetic val$loginButton:Landroid/widget/Button;

.field final synthetic val$passwordEditText:Landroid/widget/EditText;

.field final synthetic val$usernameEditText:Landroid/widget/EditText;


# direct methods
.method native constructor <init>(Lcom/andyhax/veeepeeen/ui/login/LoginActivity;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;)V
.end method


# virtual methods
.method public native onChanged(Lcom/andyhax/veeepeeen/ui/login/LoginFormState;)V
.end method

.method public bridge native synthetic onChanged(Ljava/lang/Object;)V
.end method
