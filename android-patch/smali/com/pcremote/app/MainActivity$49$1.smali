.class Lcom/pcremote/app/MainActivity$49$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/pcremote/app/MainActivity$CipherCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$49;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/pcremote/app/MainActivity$49;

.field final synthetic val$secret:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$49;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1559
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$49$1;->this$1:Lcom/pcremote/app/MainActivity$49;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$49$1;->val$secret:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ok(Ljavax/crypto/Cipher;)V
    .registers 6

    .prologue
    .line 1562
    :try_start_0
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$49$1;->this$1:Lcom/pcremote/app/MainActivity$49;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$49$1;->this$1:Lcom/pcremote/app/MainActivity$49;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$49;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$49$1;->val$secret:Ljava/lang/String;

    invoke-static {v0, v1, p1, v2}, Lcom/pcremote/app/Vault;->save(Landroid/content/SharedPreferences;Ljava/lang/String;Ljavax/crypto/Cipher;Ljava/lang/String;)V

    .line 1563
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$49$1;->this$1:Lcom/pcremote/app/MainActivity$49;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "Fingerprint unlock is ready"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "When "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$49$1;->this$1:Lcom/pcremote/app/MainActivity$49;

    iget-object v3, v3, Lcom/pcremote/app/MainActivity$49;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v3, v3, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is locked, tap \ud83d\udd13 Unlock (or say \u201cunlock\u201d) and touch the sensor."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    .line 1565
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$49$1;->this$1:Lcom/pcremote/app/MainActivity$49;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->refreshViews()V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_40} :catch_41

    .line 1569
    :goto_40
    return-void

    .line 1566
    :catch_41
    move-exception v0

    .line 1567
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$49$1;->this$1:Lcom/pcremote/app/MainActivity$49;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$49;->this$0:Lcom/pcremote/app/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t save: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_40
.end method
