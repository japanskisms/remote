.class Lcom/pcremote/app/MainActivity$47$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$47$1;->onReply(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/pcremote/app/MainActivity$47$1;

.field final synthetic val$r:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$47$1;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1474
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$47$1$1;->val$r:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 1477
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1;->val$r:Lorg/json/JSONObject;

    if-nez v0, :cond_7d

    .line 1478
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    iget-boolean v0, v0, Lcom/pcremote/app/MainActivity;->connected:Z

    if-nez v0, :cond_5b

    const-string v0, "No internet connection right now."

    .line 1488
    :cond_10
    :goto_10
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v2, v2, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v2, v2, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v2, v2, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-ne v1, v2, :cond_29

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->showReply(Ljava/lang/String;)V

    .line 1489
    :cond_29
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->val$progress:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_b2

    .line 1490
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->val$progress:Landroid/app/AlertDialog;

    invoke-static {v1, v0}, Lcom/pcremote/app/Style;->setDialogMessage(Landroid/app/AlertDialog;Ljava/lang/CharSequence;)V

    .line 1491
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1;->val$r:Lorg/json/JSONObject;

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1;->val$r:Lorg/json/JSONObject;

    const-string v1, "unlocked"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 1492
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/pcremote/app/MainActivity$47$1$1$1;

    invoke-direct {v1, p0}, Lcom/pcremote/app/MainActivity$47$1$1$1;-><init>(Lcom/pcremote/app/MainActivity$47$1$1;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1499
    :cond_5a
    :goto_5a
    return-void

    .line 1479
    :cond_5b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " didn\'t answer.\n\nMake sure it\'s on and PC Remote was set up with \u201cYes\u201d (admin). If the PC was asleep, wake it first."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    .line 1482
    :cond_7d
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1$1;->val$r:Lorg/json/JSONObject;

    const-string v1, "note"

    const-string v2, "Done"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1483
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->val$r:Lorg/json/JSONObject;

    const-string v2, "unlocked"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1484
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$47$1$1;->val$r:Lorg/json/JSONObject;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "re"

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Lcom/pcremote/app/MainActivity;->copyWithout(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v1, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    .line 1485
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v1}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    goto/16 :goto_10

    .line 1497
    :cond_b2
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$47$1$1;->this$2:Lcom/pcremote/app/MainActivity$47$1;

    iget-object v3, v3, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v3, v3, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v3, v3, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_5a
.end method
