.class public final Lcom/andyhax/veeepeeen/data/Result$Error;
.super Lcom/andyhax/veeepeeen/data/Result;
.source "Result.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/andyhax/veeepeeen/data/Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Error"
.end annotation


# instance fields
.field private error:Ljava/lang/Exception;


# direct methods
.method public native constructor <init>(Ljava/lang/Exception;)V
.end method


# virtual methods
.method public native getError()Ljava/lang/Exception;
.end method
