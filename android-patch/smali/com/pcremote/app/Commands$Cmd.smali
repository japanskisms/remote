.class public final Lcom/pcremote/app/Commands$Cmd;
.super Ljava/lang/Object;
.source "Commands.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/Commands;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Cmd"
.end annotation


# instance fields
.field public final arg:Ljava/lang/String;

.field public final cmd:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    if-nez p2, :cond_9

    const-string p2, ""

    :cond_9
    iput-object p2, p0, Lcom/pcremote/app/Commands$Cmd;->arg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public needsConfirm()Z
    .registers 3

    .prologue
    .line 19
    iget-object v0, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    const-string v1, "shutdown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    const-string v1, "restart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    const-string v1, "sleep"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    const-string v1, "hibernate"

    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    const-string v1, "logoff"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    :cond_32
    const/4 v0, 0x1

    .line 19
    :goto_33
    return v0

    .line 20
    :cond_34
    const/4 v0, 0x0

    goto :goto_33
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .prologue
    .line 22
    iget-object v0, p0, Lcom/pcremote/app/Commands$Cmd;->arg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_24

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/pcremote/app/Commands$Cmd;->arg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_23
    return-object v0

    :cond_24
    iget-object v0, p0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    goto :goto_23
.end method
