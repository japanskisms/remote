.class Lcom/pcremote/app/Hub$6;
.super Ljava/lang/Object;
.source "Hub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/Hub;->scheduleTimeoutCheck(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/Hub;

.field final synthetic val$ms:I


# direct methods
.method constructor <init>(Lcom/pcremote/app/Hub;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 203
    iput-object p1, p0, Lcom/pcremote/app/Hub$6;->this$0:Lcom/pcremote/app/Hub;

    iput p2, p0, Lcom/pcremote/app/Hub$6;->val$ms:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 205
    :try_start_0
    iget v0, p0, Lcom/pcremote/app/Hub$6;->val$ms:I

    add-int/lit8 v0, v0, 0x32

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_8} :catch_f

    .line 206
    :goto_8
    iget-object v0, p0, Lcom/pcremote/app/Hub$6;->this$0:Lcom/pcremote/app/Hub;

    const/4 v1, 0x0

    # invokes: Lcom/pcremote/app/Hub;->expire(Z)V
    invoke-static {v0, v1}, Lcom/pcremote/app/Hub;->access$500(Lcom/pcremote/app/Hub;Z)V

    .line 207
    return-void

    .line 205
    :catch_f
    move-exception v0

    goto :goto_8
.end method
