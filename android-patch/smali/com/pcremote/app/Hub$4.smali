.class Lcom/pcremote/app/Hub$4;
.super Ljava/lang/Object;
.source "Hub.java"

# interfaces
.implements Lcom/pcremote/app/Mqtt$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/Hub;->connectLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/Hub;

.field final synthetic val$closed:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/pcremote/app/Hub;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 104
    iput-object p1, p0, Lcom/pcremote/app/Hub$4;->this$0:Lcom/pcremote/app/Hub;

    iput-object p2, p0, Lcom/pcremote/app/Hub$4;->val$closed:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Ljava/lang/Exception;)V
    .registers 4

    .prologue
    .line 107
    iget-object v1, p0, Lcom/pcremote/app/Hub$4;->val$closed:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lcom/pcremote/app/Hub$4;->val$closed:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1

    .line 108
    return-void

    .line 107
    :catchall_a
    move-exception v0

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public onMessage(Ljava/lang/String;[B)V
    .registers 4

    .prologue
    .line 105
    iget-object v0, p0, Lcom/pcremote/app/Hub$4;->this$0:Lcom/pcremote/app/Hub;

    # invokes: Lcom/pcremote/app/Hub;->handle(Ljava/lang/String;[B)V
    invoke-static {v0, p1, p2}, Lcom/pcremote/app/Hub;->access$100(Lcom/pcremote/app/Hub;Ljava/lang/String;[B)V

    return-void
.end method
