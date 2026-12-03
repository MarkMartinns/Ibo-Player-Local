.class public final Lcom/iboupdate/GlobalThemeManager$ThemeSpec;
.super Ljava/lang/Object;
.source "GlobalThemeManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iboupdate/GlobalThemeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ThemeSpec"
.end annotation


# instance fields
.field public final accent:I

.field public final accentBright:I

.field public final bgBottom:I

.field public final bgDrawableName:Ljava/lang/String;

.field public final bgMid:I

.field public final bgTop:I

.field public final border:I

.field public final cardFocus:I

.field public final cardNormal:I

.field public final divider:I

.field public final rowSelected:I

.field public final surface:I

.field public final surfaceFocus:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IIIIIIIIIIII)V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgDrawableName:Ljava/lang/String;

    .line 109
    iput p2, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgTop:I

    .line 110
    iput p3, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgMid:I

    .line 111
    iput p4, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->bgBottom:I

    .line 112
    iput p5, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surface:I

    .line 113
    iput p6, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->surfaceFocus:I

    .line 114
    iput p7, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardNormal:I

    .line 115
    iput p8, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->cardFocus:I

    .line 116
    iput p9, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->rowSelected:I

    .line 117
    iput p10, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->border:I

    .line 118
    iput p11, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accent:I

    .line 119
    iput p12, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->accentBright:I

    .line 120
    iput p13, p0, Lcom/iboupdate/GlobalThemeManager$ThemeSpec;->divider:I

    .line 121
    return-void
.end method
