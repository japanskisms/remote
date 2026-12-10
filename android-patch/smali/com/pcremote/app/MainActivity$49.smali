.class Lcom/pcremote/app/MainActivity$49;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->setupUnlock(Lcom/pcremote/app/MainActivity$Pc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$d:Landroid/app/AlertDialog;

.field final synthetic val$e:Landroid/widget/EditText;

.field final synthetic val$pc:Lcom/pcremote/app/MainActivity$Pc;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;Lcom/pcremote/app/MainActivity$Pc;Landroid/app/AlertDialog;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1547
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$49;->val$e:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$49;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iput-object p4, p0, Lcom/pcremote/app/MainActivity$49;->val$d:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .prologue
    .line 1549
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$49;->val$e:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1550
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_18

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "Type the PIN or password first."

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1571
    :goto_17
    return-void

    .line 1553
    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$49;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v1}, Lcom/pcremote/app/Vault;->newEncryptCipher(Ljava/lang/String;)Ljavax/crypto/Cipher;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1f} :catch_49

    move-result-object v1

    .line 1558
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$49;->val$d:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->dismiss()V

    .line 1559
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Save for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/pcremote/app/MainActivity$49;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v4, v4, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Touch the fingerprint sensor to protect it"

    new-instance v5, Lcom/pcremote/app/MainActivity$49$1;

    invoke-direct {v5, p0, v0}, Lcom/pcremote/app/MainActivity$49$1;-><init>(Lcom/pcremote/app/MainActivity$49;Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4, v1, v5}, Lcom/pcremote/app/MainActivity;->fingerprint(Ljava/lang/String;Ljava/lang/String;Ljavax/crypto/Cipher;Lcom/pcremote/app/MainActivity$CipherCallback;)V

    goto :goto_17

    .line 1554
    :catch_49
    move-exception v0

    .line 1555
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "This phone needs a screen lock and a fingerprint set up first."

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_17
.end method
