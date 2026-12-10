.class Lcom/pcremote/app/MainActivity$47$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pcremote/app/Hub$ReplyCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$47;->ok(Ljavax/crypto/Cipher;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/pcremote/app/MainActivity$47;

.field final synthetic val$progress:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$47;Landroid/app/AlertDialog;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1472
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$47$1;->val$progress:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(Lorg/json/JSONObject;)V
    .registers 4

    .prologue
    .line 1474
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47$1;->this$1:Lcom/pcremote/app/MainActivity$47;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/pcremote/app/MainActivity$47$1$1;

    invoke-direct {v1, p0, p1}, Lcom/pcremote/app/MainActivity$47$1$1;-><init>(Lcom/pcremote/app/MainActivity$47$1;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1501
    return-void
.end method
