.class Lcom/pcremote/app/MainActivity$47$1$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$47$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/pcremote/app/MainActivity$47$1$1;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$47$1$1;)V
    .registers 2

    .prologue
    .line 1492
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$47$1$1$1;->this$3:Lcom/pcremote/app/MainActivity$47$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 1493
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1$1;->this$3:Lcom/pcremote/app/MainActivity$47$1$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47$1;->val$progress:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1$1;->this$3:Lcom/pcremote/app/MainActivity$47$1$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47$1;->val$progress:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_15
    return-void
.end method
