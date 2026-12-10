.class Lcom/pcremote/app/MainActivity$14;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->showPc(Lcom/pcremote/app/MainActivity$Pc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$cmdInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 669
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$14;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$14;->val$cmdInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 671
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$14;->val$cmdInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 672
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_15

    .line 677
    :cond_14
    :goto_14
    return-void

    .line 673
    :cond_15
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$14;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->runPhrase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 674
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$14;->val$cmdInput:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 675
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$14;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$14;->val$cmdInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->hideKeyboard(Landroid/view/View;)V

    goto :goto_14
.end method
