.class Lcom/pcremote/app/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->pcMenu(Lcom/pcremote/app/MainActivity$Pc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$pc:Lcom/pcremote/app/MainActivity$Pc;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 481
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$10;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 8

    .prologue
    const/4 v0, 0x2

    .line 483
    if-ne p2, v0, :cond_b

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$10;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->unlockSettings(Lcom/pcremote/app/MainActivity$Pc;)V

    .line 495
    :goto_a
    return-void

    .line 484
    :cond_b
    const/4 v1, 0x3

    if-ne p2, v1, :cond_f

    move p2, v0

    .line 485
    :cond_f
    if-nez p2, :cond_19

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$10;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->rename(Lcom/pcremote/app/MainActivity$Pc;)V

    goto :goto_a

    .line 486
    :cond_19
    const/4 v0, 0x1

    if-ne p2, v0, :cond_3d

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$10;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Code: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$10;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v3, v3, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    .line 487
    :cond_3d
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$10;->this$0:Lcom/pcremote/app/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$10;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v2, v2, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "You can add it again later with its code."

    const-string v3, "Remove"

    new-instance v4, Lcom/pcremote/app/MainActivity$10$1;

    invoke-direct {v4, p0}, Lcom/pcremote/app/MainActivity$10$1;-><init>(Lcom/pcremote/app/MainActivity$10;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/pcremote/app/MainActivity;->confirmDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_a
.end method
