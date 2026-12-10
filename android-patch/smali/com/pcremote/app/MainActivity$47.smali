.class Lcom/pcremote/app/MainActivity$47;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pcremote/app/MainActivity$CipherCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->startUnlock(Lcom/pcremote/app/MainActivity$Pc;)V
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
    .line 1458
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ok(Ljavax/crypto/Cipher;)V
    .registers 9

    .prologue
    .line 1462
    :try_start_0
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/pcremote/app/Vault;->open(Landroid/content/SharedPreferences;Ljava/lang/String;Ljavax/crypto/Cipher;)Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_58

    move-result-object v3

    .line 1467
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unlocking "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v2, v2, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1468
    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Fingerprint OK\n\nThe PC is entering your PIN/password\u2026"

    .line 1469
    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setMessage(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Close"

    const/4 v2, 0x0

    .line 1470
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1471
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v6

    .line 1472
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    const-string v2, "unlock"

    const-string v4, "unlock"

    invoke-static {v4}, Lcom/pcremote/app/Hub;->timeoutFor(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Lcom/pcremote/app/MainActivity$47$1;

    invoke-direct {v5, p0, v6}, Lcom/pcremote/app/MainActivity$47$1;-><init>(Lcom/pcremote/app/MainActivity$47;Landroid/app/AlertDialog;)V

    invoke-virtual/range {v0 .. v5}, Lcom/pcremote/app/Hub;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/pcremote/app/Hub$ReplyCallback;)V

    .line 1503
    :goto_57
    return-void

    .line 1463
    :catch_58
    move-exception v0

    .line 1464
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$47;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v2, "Couldn\'t read the saved PIN/password"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\nSet up fingerprint unlock again in the \u22ee menu."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_57
.end method
