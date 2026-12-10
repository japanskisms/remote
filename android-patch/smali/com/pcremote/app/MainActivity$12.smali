.class Lcom/pcremote/app/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->showAdd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$code:Landroid/widget/EditText;

.field final synthetic val$connect:Landroid/widget/Button;

.field final synthetic val$name:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 544
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$12;->val$code:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$12;->val$name:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/pcremote/app/MainActivity$12;->val$connect:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 9

    .prologue
    .line 546
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->val$code:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pcremote/app/Crypto;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 547
    if-nez v1, :cond_18

    .line 548
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "That code doesn\'t look right. It has 12 letters/numbers, like K7P2-9XQM-3RTA."

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 577
    :goto_17
    return-void

    .line 551
    :cond_18
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    .line 552
    iget-object v3, v0, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " is already added."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_17

    .line 554
    :cond_4f
    new-instance v6, Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {v6}, Lcom/pcremote/app/MainActivity$Pc;-><init>()V

    .line 555
    iput-object v1, v6, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    .line 556
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->val$name:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    .line 557
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$12;->val$code:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->hideKeyboard(Landroid/view/View;)V

    .line 558
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->val$connect:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 559
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->val$connect:Landroid/widget/Button;

    const-string v1, "Contacting your PC\u2026"

    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 560
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 561
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v1}, Lcom/pcremote/app/MainActivity;->codes()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/pcremote/app/Hub;->setCodes(Ljava/util/List;)V

    .line 562
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$12;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    iget-object v1, v6, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    const-string v2, "status"

    const-string v3, ""

    const/16 v4, 0x2ee0

    new-instance v5, Lcom/pcremote/app/MainActivity$12$1;

    invoke-direct {v5, p0, v6}, Lcom/pcremote/app/MainActivity$12$1;-><init>(Lcom/pcremote/app/MainActivity$12;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual/range {v0 .. v5}, Lcom/pcremote/app/Hub;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/pcremote/app/Hub$ReplyCallback;)V

    goto/16 :goto_17
.end method
