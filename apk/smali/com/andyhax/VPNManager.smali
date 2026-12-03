.class public Lcom/andyhax/VPNManager;
.super Ljava/lang/Object;
.source "VPNManager.java"


# static fields
.field public static _haxVPN:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/andyhax/VPNDetails;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/andyhax/VPNManager;->_haxVPN:Ljava/util/ArrayList;

    return-void
.end method

.method public native constructor <init>()V
.end method

.method public static native Demo()V
.end method

.method public static native GetPassword(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native GetUsername(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native PopulateVPN(Ljava/lang/String;)V
.end method
