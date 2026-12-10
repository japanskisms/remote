.class Lcom/pcremote/app/MainActivity$44;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->showFingerprintPrompt(Ljava/lang/String;Ljava/lang/String;Ljavax/crypto/Cipher;Lcom/pcremote/app/MainActivity$CipherCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$cb:Lcom/pcremote/app/MainActivity$CipherCallback;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$CipherCallback;)V
    .registers 3

    .prologue
    .line 1399
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$44;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$44;->val$cb:Lcom/pcremote/app/MainActivity$CipherCallback;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .registers 7

    .prologue
    .line 1411
    const/16 v0, 0xa

    if-eq p1, v0, :cond_7

    const/4 v0, 0x5

    if-ne p1, v0, :cond_8

    .line 1421
    :cond_7
    :goto_7
    return-void

    .line 1413
    :cond_8
    const/4 v0, 0x7

    if-eq p1, v0, :cond_f

    const/16 v0, 0x9

    if-ne p1, v0, :cond_35

    .line 1415
    :cond_f
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$44;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v2, "Fingerprint locked for now"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Too many tries that weren\'t recognized. "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1416
    invoke-static {}, Lcom/pcremote/app/Vault;->pinBackup()Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "Try again and choose \u201cUse PIN\u201d to use your phone\'s PIN or pattern instead."

    .line 1417
    :goto_26
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1415
    invoke-virtual {v1, v2, v0}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 1417
    :cond_32
    const-string v0, "Wait 30 seconds, or unlock your phone with its PIN once, then try again."

    goto :goto_26

    .line 1420
    :cond_35
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$44;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "Fingerprint"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .registers 5

    .prologue
    .line 1403
    :try_start_0
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$44;->val$cb:Lcom/pcremote/app/MainActivity$CipherCallback;

    invoke-virtual {p1}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;->getCryptoObject()Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;

    move-result-object v1

    invoke-virtual {v1}, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;->getCipher()Ljavax/crypto/Cipher;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/pcremote/app/MainActivity$CipherCallback;->ok(Ljavax/crypto/Cipher;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    .line 1407
    :goto_d
    return-void

    .line 1404
    :catch_e
    move-exception v0

    .line 1405
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$44;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v2, "Something went wrong"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d
.end method
