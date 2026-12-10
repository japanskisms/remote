.class Lcom/pcremote/app/MainActivity$35$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$35;->onReply(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/pcremote/app/MainActivity$35;

.field final synthetic val$r:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$35;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1205
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$35$1;->this$1:Lcom/pcremote/app/MainActivity$35;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$35$1;->val$r:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 1206
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$35$1;->this$1:Lcom/pcremote/app/MainActivity$35;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$35;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$35$1;->this$1:Lcom/pcremote/app/MainActivity$35;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$35;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$35$1;->this$1:Lcom/pcremote/app/MainActivity$35;

    iget-object v2, v2, Lcom/pcremote/app/MainActivity$35;->val$cmd:Ljava/lang/String;

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$35$1;->val$r:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, v3}, Lcom/pcremote/app/MainActivity;->handleReply(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
