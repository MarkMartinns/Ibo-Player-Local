.class public final Lcom/andyhax/veeepeeen/data/Result$Success;
.super Lcom/andyhax/veeepeeen/data/Result;
.source "Result.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/andyhax/veeepeeen/data/Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Success"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/andyhax/veeepeeen/data/Result;"
    }
.end annotation


# instance fields
.field private data:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public native constructor <init>(Ljava/lang/Object;)V
.end method


# virtual methods
.method public native getData()Ljava/lang/Object;
.end method
