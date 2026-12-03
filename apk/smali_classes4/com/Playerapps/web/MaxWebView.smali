.class public Lcom/Playerapps/web/MaxWebView;
.super Landroid/webkit/WebView;
.source "MaxWebView.java"


# static fields
.field private static final DEFAULT_URL:Ljava/lang/String;

.field private static final SCROLL_DELAY:I = 0x64


# instance fields
.field private handler:Landroid/os/Handler;

.field private isScrolling:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/Playerapps/Config/TvApi;->mApiUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "mensagemmovel.php"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/Playerapps/web/MaxWebView;->DEFAULT_URL:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 19
    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    .line 20
    invoke-direct {p0}, Lcom/Playerapps/web/MaxWebView;->init()V

    .line 21
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    .line 25
    invoke-direct {p0}, Lcom/Playerapps/web/MaxWebView;->init()V

    .line 26
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    .line 30
    invoke-direct {p0}, Lcom/Playerapps/web/MaxWebView;->init()V

    .line 31
    return-void
.end method

.method static synthetic access$000(Lcom/Playerapps/web/MaxWebView;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/Playerapps/web/MaxWebView;

    .line 11
    iget-object v0, p0, Lcom/Playerapps/web/MaxWebView;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$102(Lcom/Playerapps/web/MaxWebView;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/Playerapps/web/MaxWebView;
    .param p1, "x1"    # Z

    .line 11
    iput-boolean p1, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    return p1
.end method

.method private init()V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public scrollToBottom()V
    .locals 3

    .line 56
    iget-boolean v0, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    if-nez v0, :cond_0

    .line 57
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/Playerapps/web/MaxWebView;->handler:Landroid/os/Handler;

    .line 58
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    .line 59
    new-instance v0, Lcom/Playerapps/web/MaxWebView$2;

    invoke-direct {v0, p0}, Lcom/Playerapps/web/MaxWebView$2;-><init>(Lcom/Playerapps/web/MaxWebView;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/Playerapps/web/MaxWebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    :cond_0
    return-void
.end method

.method public stopScrolling()V
    .locals 2

    .line 78
    iget-boolean v0, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    if-eqz v0, :cond_1

    .line 79
    iget-object v0, p0, Lcom/Playerapps/web/MaxWebView;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 80
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 82
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/Playerapps/web/MaxWebView;->isScrolling:Z

    .line 84
    :cond_1
    return-void
.end method
