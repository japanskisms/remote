.class Lcom/pcremote/app/MainActivity$21;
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
    .line 751
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$21;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .prologue
    .line 753
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$21;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "Show a message on the PC"

    const-string v2, ""

    const-string v3, "Message"

    const-string v4, "Show"

    new-instance v5, Lcom/pcremote/app/MainActivity$21$1;

    invoke-direct {v5, p0}, Lcom/pcremote/app/MainActivity$21$1;-><init>(Lcom/pcremote/app/MainActivity$21;)V

    invoke-virtual/range {v0 .. v5}, Lcom/pcremote/app/MainActivity;->askText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/pcremote/app/MainActivity$TextCallback;)V

    .line 756
    return-void
.end method
