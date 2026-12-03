.class Lcom/iboupdate/GlobalThemeManager$2;
.super Ljava/lang/Object;
.source "GlobalThemeManager.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iboupdate/GlobalThemeManager;->attachSettingThemeListener(Landroid/view/ViewGroup;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:F

.field final synthetic val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;


# direct methods
.method constructor <init>(Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 566
    iput-object p1, p0, Lcom/iboupdate/GlobalThemeManager$2;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iput p2, p0, Lcom/iboupdate/GlobalThemeManager$2;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 569
    iget-object p1, p0, Lcom/iboupdate/GlobalThemeManager$2;->val$spec:Lcom/iboupdate/GlobalThemeManager$ThemeSpec;

    iget v0, p0, Lcom/iboupdate/GlobalThemeManager$2;->val$d:F

    invoke-static {p2, p1, v0}, Lcom/iboupdate/GlobalThemeManager;->access$000(Landroid/view/View;Lcom/iboupdate/GlobalThemeManager$ThemeSpec;F)V

    .line 570
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 574
    return-void
.end method
