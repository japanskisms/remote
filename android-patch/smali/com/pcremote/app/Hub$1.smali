.class Lcom/pcremote/app/Hub$1;
.super Ljava/lang/Object;
.source "Hub.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/Hub;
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
    .line 41
    iput-object p1, p0, Lcom/pcremote/app/Hub$1;->this$0:Lcom/pcremote/app/Hub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .prologue
    .line 43
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "hub-send"

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 44
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 45
    return-object v0
.end method
