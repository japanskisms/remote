.class Lcom/pcremote/app/MainActivity$19;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->showPc(Lcom/pcremote/app/MainActivity$Pc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;)V
    .registers 2

    .prologue
    .line 735
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$19;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .prologue
    .line 737
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$19;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "Open an app or website"

    const-string v2, ""

    const-string v3, "e.g. discord, steam, netflix, bbc.com"

    const-string v4, "Open"

    new-instance v5, Lcom/pcremote/app/MainActivity$19$1;

    invoke-direct {v5, p0}, Lcom/pcremote/app/MainActivity$19$1;-><init>(Lcom/pcremote/app/MainActivity$19;)V

    invoke-virtual/range {v0 .. v5}, Lcom/pcremote/app/MainActivity;->askText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/pcremote/app/MainActivity$TextCallback;)V

    .line 740
    return-void
.end method
