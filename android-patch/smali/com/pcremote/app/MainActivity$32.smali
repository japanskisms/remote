.class Lcom/pcremote/app/MainActivity$32;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->showMouse(Lcom/pcremote/app/MainActivity$Pc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$keys:Landroid/widget/EditText;

.field final synthetic val$pc:Lcom/pcremote/app/MainActivity$Pc;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 930
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$32;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$32;->val$keys:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$32;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 9

    .prologue
    .line 933
    const/16 v0, 0x43

    if-ne p2, v0, :cond_24

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$32;->val$keys:Landroid/widget/EditText;

    .line 934
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-nez v0, :cond_24

    .line 935
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$32;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$32;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    const-string v2, "kbd"

    const-string v3, "backspace"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/pcremote/app/MainActivity;->fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 936
    const/4 v0, 0x1

    .line 938
    :goto_23
    return v0

    :cond_24
    const/4 v0, 0x0

    goto :goto_23
.end method
