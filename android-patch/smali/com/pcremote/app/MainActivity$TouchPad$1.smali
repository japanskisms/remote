.class Lcom/pcremote/app/MainActivity$TouchPad$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/MainActivity$TouchPad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/pcremote/app/MainActivity$TouchPad;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$TouchPad;)V
    .registers 2

    .prologue
    .line 1064
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 1066
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v0, v0, Lcom/pcremote/app/MainActivity$TouchPad;->moveX:F

    float-to-int v0, v0

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v1, v1, Lcom/pcremote/app/MainActivity$TouchPad;->moveY:F

    float-to-int v1, v1

    .line 1067
    if-nez v0, :cond_f

    if-eqz v1, :cond_26

    .line 1068
    :cond_f
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->moveX:F

    int-to-float v4, v0

    sub-float/2addr v3, v4

    iput v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->moveX:F

    .line 1069
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->moveY:F

    int-to-float v4, v1

    sub-float/2addr v3, v4

    iput v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->moveY:F

    .line 1070
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    const-string v3, "move"

    invoke-virtual {v2, v3, v0, v1}, Lcom/pcremote/app/MainActivity$TouchPad;->send(Ljava/lang/String;II)V

    .line 1072
    :cond_26
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v0, v0, Lcom/pcremote/app/MainActivity$TouchPad;->scrollY:F

    float-to-int v0, v0

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v1, v1, Lcom/pcremote/app/MainActivity$TouchPad;->scrollX:F

    float-to-int v1, v1

    .line 1073
    if-nez v0, :cond_34

    if-eqz v1, :cond_56

    .line 1074
    :cond_34
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->scrollY:F

    int-to-float v4, v0

    sub-float/2addr v3, v4

    iput v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->scrollY:F

    .line 1075
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->scrollX:F

    int-to-float v4, v1

    sub-float/2addr v3, v4

    iput v3, v2, Lcom/pcremote/app/MainActivity$TouchPad;->scrollX:F

    .line 1076
    if-eqz v0, :cond_4d

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    const-string v3, "scroll"

    invoke-virtual {v2, v3, v5, v0}, Lcom/pcremote/app/MainActivity$TouchPad;->send(Ljava/lang/String;II)V

    .line 1077
    :cond_4d
    if-eqz v1, :cond_56

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    const-string v2, "hscroll"

    invoke-virtual {v0, v2, v1, v5}, Lcom/pcremote/app/MainActivity$TouchPad;->send(Ljava/lang/String;II)V

    .line 1079
    :cond_56
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad$1;->this$1:Lcom/pcremote/app/MainActivity$TouchPad;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    const-wide/16 v2, 0x1e

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1080
    return-void
.end method
