.class Lcom/pcremote/app/MainActivity$21$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pcremote/app/MainActivity$TextCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$21;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/pcremote/app/MainActivity$21;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$21;)V
    .registers 2

    .prologue
    .line 753
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$21$1;->this$1:Lcom/pcremote/app/MainActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 754
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_17

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$21$1;->this$1:Lcom/pcremote/app/MainActivity$21;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$21;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "message"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->send(Ljava/lang/String;Ljava/lang/String;)V

    :cond_17
    return-void
.end method
