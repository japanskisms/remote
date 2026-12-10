.class Lcom/pcremote/app/MainActivity$35;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pcremote/app/Hub$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->sendTo(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$cmd:Ljava/lang/String;

.field final synthetic val$pc:Lcom/pcremote/app/MainActivity$Pc;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1203
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$35;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$35;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$35;->val$cmd:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Lorg/json/JSONObject;)V
    .registers 4

    .prologue
    .line 1205
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$35;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/pcremote/app/MainActivity$35$1;

    invoke-direct {v1, p0, p1}, Lcom/pcremote/app/MainActivity$35$1;-><init>(Lcom/pcremote/app/MainActivity$35;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1208
    return-void
.end method
