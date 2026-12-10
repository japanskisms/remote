.class Lcom/pcremote/app/Hub$3;
.super Ljava/lang/Object;
.source "Hub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/Hub;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/Hub;


# direct methods
.method constructor <init>(Lcom/pcremote/app/Hub;)V
    .registers 2

    .prologue
    .line 78
    iput-object p1, p0, Lcom/pcremote/app/Hub$3;->this$0:Lcom/pcremote/app/Hub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 79
    iget-object v0, p0, Lcom/pcremote/app/Hub$3;->this$0:Lcom/pcremote/app/Hub;

    # invokes: Lcom/pcremote/app/Hub;->connectLoop()V
    invoke-static {v0}, Lcom/pcremote/app/Hub;->access$000(Lcom/pcremote/app/Hub;)V

    return-void
.end method
