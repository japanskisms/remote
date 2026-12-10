.class Lcom/pcremote/app/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->onConnection(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$up:Z


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 259
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    iput-boolean p2, p0, Lcom/pcremote/app/MainActivity$5;->val$up:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 261
    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity$5;->val$up:Z

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    iget-boolean v0, v0, Lcom/pcremote/app/MainActivity;->connected:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/pcremote/app/MainActivity;->connectedAt:J

    .line 262
    :cond_13
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    iget-boolean v1, p0, Lcom/pcremote/app/MainActivity$5;->val$up:Z

    iput-boolean v1, v0, Lcom/pcremote/app/MainActivity;->connected:Z

    .line 263
    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity$5;->val$up:Z

    if-nez v0, :cond_36

    .line 264
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    iput-object v4, v0, Lcom/pcremote/app/MainActivity$Pc;->agent:Lorg/json/JSONObject;

    iput-object v4, v0, Lcom/pcremote/app/MainActivity$Pc;->service:Lorg/json/JSONObject;

    goto :goto_25

    .line 266
    :cond_36
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    .line 267
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/pcremote/app/MainActivity$5$1;

    invoke-direct {v1, p0}, Lcom/pcremote/app/MainActivity$5$1;-><init>(Lcom/pcremote/app/MainActivity$5;)V

    const-wide/16 v2, 0x17d4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 270
    return-void
.end method
