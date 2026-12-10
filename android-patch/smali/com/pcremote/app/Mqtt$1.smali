.class Lcom/pcremote/app/Mqtt$1;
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


# direct methods
.method constructor <init>(Lcom/pcremote/app/Mqtt;)V
    .registers 2

    .prologue
    .line 73
    iput-object p1, p0, Lcom/pcremote/app/Mqtt$1;->this$0:Lcom/pcremote/app/Mqtt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 74
    iget-object v0, p0, Lcom/pcremote/app/Mqtt$1;->this$0:Lcom/pcremote/app/Mqtt;

    # invokes: Lcom/pcremote/app/Mqtt;->readLoop()V
    invoke-static {v0}, Lcom/pcremote/app/Mqtt;->access$000(Lcom/pcremote/app/Mqtt;)V

    return-void
.end method
