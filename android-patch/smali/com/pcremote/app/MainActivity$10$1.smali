.class Lcom/pcremote/app/MainActivity$10$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$10;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/pcremote/app/MainActivity$10;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$10;)V
    .registers 2

    .prologue
    .line 488
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$10$1;->this$1:Lcom/pcremote/app/MainActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 490
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10$1;->this$1:Lcom/pcremote/app/MainActivity$10;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$10$1;->this$1:Lcom/pcremote/app/MainActivity$10;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$10;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 491
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10$1;->this$1:Lcom/pcremote/app/MainActivity$10;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->savePcs()V

    .line 492
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10$1;->this$1:Lcom/pcremote/app/MainActivity$10;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10$1;->this$1:Lcom/pcremote/app/MainActivity$10;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->showAdd()V

    .line 493
    :goto_27
    return-void

    .line 492
    :cond_28
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10$1;->this$1:Lcom/pcremote/app/MainActivity$10;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->showHome()V

    goto :goto_27
.end method
