.class public Lcom/andyhax/AndyHax;
.super Ljava/lang/Object;
.source "AndyHax.java"


# static fields
.field public static _haxDNS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/andyhax/DNSContainer;",
            ">;"
        }
    .end annotation
.end field

.field public static _numberAccounts:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/andyhax/AndyHax;->_haxDNS:Ljava/util/ArrayList;

    .line 21
    const/4 v0, 0x0

    sput v0, Lcom/andyhax/AndyHax;->_numberAccounts:I

    return-void
.end method

.method public native constructor <init>()V
.end method

.method public static native FormatMAC(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native PopulateDNS(Ljava/lang/String;)V
.end method

.method public static native convertInputStreamToString(Ljava/io/InputStream;I)Ljava/lang/String;
.end method

.method public static native downloadContent(Ljava/lang/String;)Ljava/lang/String;
.end method
