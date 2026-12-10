.class Lcom/pcremote/app/MainActivity$48;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->unlockSettings(Lcom/pcremote/app/MainActivity$Pc;)V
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
    .line 1515
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$48;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$48;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .prologue
    .line 1517
    if-nez p2, :cond_a

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$48;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$48;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->setupUnlock(Lcom/pcremote/app/MainActivity$Pc;)V

    .line 1523
    :goto_9
    return-void

    .line 1519
    :cond_a
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$48;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$48;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->remove(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 1520
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$48;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "Removed. The PIN/password is no longer on this phone."

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1521
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$48;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    goto :goto_9
.end method
