.class Lcom/pcremote/app/MainActivity$12$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$12$1;->onReply(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/pcremote/app/MainActivity$12$1;

.field final synthetic val$r:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$12$1;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 564
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$12$1$1;->val$r:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 566
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12$1;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v1, v0, Lcom/pcremote/app/MainActivity$12$1;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->val$r:Lorg/json/JSONObject;

    if-eqz v0, :cond_57

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->val$r:Lorg/json/JSONObject;

    const-string v2, "host"

    const-string v3, "My PC"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1f
    iput-object v0, v1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    .line 567
    :cond_21
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12$1;->this$1:Lcom/pcremote/app/MainActivity$12;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->savePcs()V

    .line 568
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12$1;->this$1:Lcom/pcremote/app/MainActivity$12;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object v4, v0, Lcom/pcremote/app/MainActivity;->addName:Landroid/widget/EditText;

    .line 569
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12$1;->this$1:Lcom/pcremote/app/MainActivity$12;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object v4, v0, Lcom/pcremote/app/MainActivity;->addCode:Landroid/widget/EditText;

    .line 570
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12$1;->this$1:Lcom/pcremote/app/MainActivity$12;

    iget-object v1, v0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->val$r:Lorg/json/JSONObject;

    if-nez v0, :cond_5a

    const-string v0, "Added. The PC didn\'t answer yet - make sure PCRemote.exe is running there."

    :goto_46
    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 572
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12$1;->this$1:Lcom/pcremote/app/MainActivity$12;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$12$1$1;->this$2:Lcom/pcremote/app/MainActivity$12$1;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$12$1;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->showPc(Lcom/pcremote/app/MainActivity$Pc;)V

    .line 573
    return-void

    .line 566
    :cond_57
    const-string v0, "My PC"

    goto :goto_1f

    .line 571
    :cond_5a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connected to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$12$1$1;->val$r:Lorg/json/JSONObject;

    const-string v3, "host"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_46
.end method
