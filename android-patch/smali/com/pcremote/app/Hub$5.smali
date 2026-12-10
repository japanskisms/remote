.class Lcom/pcremote/app/Hub$5;
.super Ljava/lang/Object;
.source "Hub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/Hub;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/Hub;

.field final synthetic val$arg:Ljava/lang/String;

.field final synthetic val$cmd:Ljava/lang/String;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$extra:Lorg/json/JSONObject;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/Hub;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 182
    iput-object p1, p0, Lcom/pcremote/app/Hub$5;->this$0:Lcom/pcremote/app/Hub;

    iput-object p2, p0, Lcom/pcremote/app/Hub$5;->val$extra:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/pcremote/app/Hub$5;->val$cmd:Ljava/lang/String;

    iput-object p4, p0, Lcom/pcremote/app/Hub$5;->val$arg:Ljava/lang/String;

    iput-object p5, p0, Lcom/pcremote/app/Hub$5;->val$id:Ljava/lang/String;

    iput-object p6, p0, Lcom/pcremote/app/Hub$5;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    .line 184
    iget-object v0, p0, Lcom/pcremote/app/Hub$5;->this$0:Lcom/pcremote/app/Hub;

    # getter for: Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;
    invoke-static {v0}, Lcom/pcremote/app/Hub;->access$300(Lcom/pcremote/app/Hub;)Lcom/pcremote/app/Mqtt;

    move-result-object v1

    .line 185
    const/4 v0, 0x0

    move-object v2, v1

    :goto_8
    const/16 v1, 0x28

    if-ge v0, v1, :cond_2b

    iget-object v1, p0, Lcom/pcremote/app/Hub$5;->this$0:Lcom/pcremote/app/Hub;

    # getter for: Lcom/pcremote/app/Hub;->running:Z
    invoke-static {v1}, Lcom/pcremote/app/Hub;->access$400(Lcom/pcremote/app/Hub;)Z

    move-result v1

    if-eqz v1, :cond_2b

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Lcom/pcremote/app/Mqtt;->isOpen()Z

    move-result v1

    if-nez v1, :cond_2b

    .line 186
    :cond_1c
    const-wide/16 v2, 0xc8

    :try_start_1e
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_21} :catch_a0

    .line 187
    iget-object v1, p0, Lcom/pcremote/app/Hub$5;->this$0:Lcom/pcremote/app/Hub;

    # getter for: Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;
    invoke-static {v1}, Lcom/pcremote/app/Hub;->access$300(Lcom/pcremote/app/Hub;)Lcom/pcremote/app/Mqtt;

    move-result-object v1

    .line 185
    add-int/lit8 v0, v0, 0x1

    move-object v2, v1

    goto :goto_8

    .line 189
    :cond_2b
    if-eqz v2, :cond_33

    invoke-virtual {v2}, Lcom/pcremote/app/Mqtt;->isOpen()Z

    move-result v0

    if-nez v0, :cond_34

    .line 198
    :cond_33
    :goto_33
    return-void

    .line 191
    :cond_34
    :try_start_34
    iget-object v0, p0, Lcom/pcremote/app/Hub$5;->val$extra:Lorg/json/JSONObject;

    if-eqz v0, :cond_96

    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/pcremote/app/Hub$5;->val$extra:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    .line 192
    :goto_44
    const-string v0, "cmd"

    iget-object v3, p0, Lcom/pcremote/app/Hub$5;->val$cmd:Ljava/lang/String;

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    const-string v3, "arg"

    iget-object v0, p0, Lcom/pcremote/app/Hub$5;->val$arg:Ljava/lang/String;

    if-nez v0, :cond_9d

    const-string v0, ""

    :goto_53
    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    const-string v0, "id"

    iget-object v3, p0, Lcom/pcremote/app/Hub$5;->val$id:Ljava/lang/String;

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    const-string v0, "t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-virtual {v1, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/pcremote/app/Hub$5;->val$code:Ljava/lang/String;

    invoke-static {v3}, Lcom/pcremote/app/Hub;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/c"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/pcremote/app/Hub$5;->val$code:Ljava/lang/String;

    invoke-static {v3}, Lcom/pcremote/app/Crypto;->key(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/pcremote/app/Crypto;->encrypt([BLjava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lcom/pcremote/app/Mqtt;->publish(Ljava/lang/String;[B)V

    goto :goto_33

    .line 197
    :catch_94
    move-exception v0

    goto :goto_33

    .line 191
    :cond_96
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v1, v0

    goto :goto_44

    .line 193
    :cond_9d
    iget-object v0, p0, Lcom/pcremote/app/Hub$5;->val$arg:Ljava/lang/String;
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_9f} :catch_94

    goto :goto_53

    .line 186
    :catch_a0
    move-exception v0

    goto :goto_33
.end method
