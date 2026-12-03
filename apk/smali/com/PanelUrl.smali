.class public Lcom/PanelUrl;
.super Ljava/lang/Object;
.source "PanelUrl.java"


# static fields
.field public static _panelUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    const-string/jumbo v0, ""

    sput-object v0, Lcom/PanelUrl;->_panelUrl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
