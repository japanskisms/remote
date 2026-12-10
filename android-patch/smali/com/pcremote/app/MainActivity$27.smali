.class Lcom/pcremote/app/MainActivity$27;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->powerMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$cmds:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;[Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 814
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$27;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$27;->val$cmds:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .prologue
    .line 816
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$27;->val$cmds:[Ljava/lang/String;

    aget-object v0, v0, p2

    .line 817
    const-string v1, "unlock"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$27;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$27;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->startUnlock(Lcom/pcremote/app/MainActivity$Pc;)V

    .line 820
    :goto_15
    return-void

    .line 818
    :cond_16
    const-string v1, "lock"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    :cond_26
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$27;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lcom/pcremote/app/MainActivity;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 819
    :cond_2e
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$27;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->confirmPower(Ljava/lang/String;)V

    goto :goto_15
.end method
