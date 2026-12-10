.class Lcom/pcremote/app/Hub$2;
.super Ljava/lang/Object;
.source "Hub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/Hub;->setCodes(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/Hub;

.field final synthetic val$added:Ljava/util/List;

.field final synthetic val$m:Lcom/pcremote/app/Mqtt;


# direct methods
.method constructor <init>(Lcom/pcremote/app/Hub;Ljava/util/List;Lcom/pcremote/app/Mqtt;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 66
    iput-object p1, p0, Lcom/pcremote/app/Hub$2;->this$0:Lcom/pcremote/app/Hub;

    iput-object p2, p0, Lcom/pcremote/app/Hub$2;->val$added:Ljava/util/List;

    iput-object p3, p0, Lcom/pcremote/app/Hub$2;->val$m:Lcom/pcremote/app/Mqtt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 68
    :try_start_0
    iget-object v0, p0, Lcom/pcremote/app/Hub$2;->val$added:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v2, p0, Lcom/pcremote/app/Hub$2;->val$m:Lcom/pcremote/app/Mqtt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/pcremote/app/Hub;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/+"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/pcremote/app/Mqtt;->subscribe(Ljava/lang/String;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2e} :catch_2f

    goto :goto_6

    :catch_2f
    move-exception v0

    .line 69
    :cond_30
    return-void
.end method
