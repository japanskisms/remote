.class Lcom/pcremote/app/Mqtt$2;
.super Ljava/lang/Object;
.source "Mqtt.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/Mqtt;->connect(Ljava/lang/String;IZLjava/lang/String;ILcom/pcremote/app/Mqtt$Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/Mqtt;

.field final synthetic val$keepAlive:I


# direct methods
.method constructor <init>(Lcom/pcremote/app/Mqtt;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 78
    iput-object p1, p0, Lcom/pcremote/app/Mqtt$2;->this$0:Lcom/pcremote/app/Mqtt;

    iput p2, p0, Lcom/pcremote/app/Mqtt$2;->val$keepAlive:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 80
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/pcremote/app/Mqtt$2;->this$0:Lcom/pcremote/app/Mqtt;

    # getter for: Lcom/pcremote/app/Mqtt;->open:Z
    invoke-static {v0}, Lcom/pcremote/app/Mqtt;->access$100(Lcom/pcremote/app/Mqtt;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 82
    :try_start_8
    iget v0, p0, Lcom/pcremote/app/Mqtt$2;->val$keepAlive:I

    int-to-long v0, v0

    const-wide/16 v2, 0x1f4

    mul-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 83
    iget-object v0, p0, Lcom/pcremote/app/Mqtt$2;->this$0:Lcom/pcremote/app/Mqtt;

    # getter for: Lcom/pcremote/app/Mqtt;->open:Z
    invoke-static {v0}, Lcom/pcremote/app/Mqtt;->access$100(Lcom/pcremote/app/Mqtt;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/pcremote/app/Mqtt$2;->this$0:Lcom/pcremote/app/Mqtt;

    const/4 v1, 0x2

    new-array v1, v1, [B

    fill-array-data v1, :array_2c

    # invokes: Lcom/pcremote/app/Mqtt;->write([B)V
    invoke-static {v0, v1}, Lcom/pcremote/app/Mqtt;->access$200(Lcom/pcremote/app/Mqtt;[B)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_24} :catch_25

    goto :goto_0

    .line 84
    :catch_25
    move-exception v0

    .line 85
    iget-object v1, p0, Lcom/pcremote/app/Mqtt$2;->this$0:Lcom/pcremote/app/Mqtt;

    # invokes: Lcom/pcremote/app/Mqtt;->fail(Ljava/lang/Exception;)V
    invoke-static {v1, v0}, Lcom/pcremote/app/Mqtt;->access$300(Lcom/pcremote/app/Mqtt;Ljava/lang/Exception;)V

    .line 89
    :cond_2b
    return-void

    .line 83
    :array_2c
    .array-data 1
        -0x40t
        0x0t
    .end array-data
.end method
