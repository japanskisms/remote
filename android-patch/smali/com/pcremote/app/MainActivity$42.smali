.class Lcom/pcremote/app/MainActivity$42;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->confirmPower(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$c:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1355
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$42;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$42;->val$c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 1356
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$42;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$42;->val$c:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->send(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
