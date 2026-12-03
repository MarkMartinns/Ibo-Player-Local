.class Lcom/Playerapps/web/MaxWebView$1;
.super Landroid/webkit/WebViewClient;
.source "MaxWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/Playerapps/web/MaxWebView;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/Playerapps/web/MaxWebView;


# direct methods
.method constructor <init>(Lcom/Playerapps/web/MaxWebView;)V
    .locals 0
    .param p1, "this$0"    # Lcom/Playerapps/web/MaxWebView;

    .line 34
    iput-object p1, p0, Lcom/Playerapps/web/MaxWebView$1;->this$0:Lcom/Playerapps/web/MaxWebView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .line 38
    iget-object v0, p0, Lcom/Playerapps/web/MaxWebView$1;->this$0:Lcom/Playerapps/web/MaxWebView;

    invoke-virtual {v0}, Lcom/Playerapps/web/MaxWebView;->scrollToBottom()V

    .line 39
    return-void
.end method
