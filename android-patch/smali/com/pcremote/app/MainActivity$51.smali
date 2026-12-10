.class Lcom/pcremote/app/MainActivity$51;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->askText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/pcremote/app/MainActivity$TextCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$cb:Lcom/pcremote/app/MainActivity$TextCallback;

.field final synthetic val$d:Landroid/app/AlertDialog;

.field final synthetic val$e:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Landroid/app/AlertDialog;Lcom/pcremote/app/MainActivity$TextCallback;Landroid/widget/EditText;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1661
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$51;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$51;->val$d:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$51;->val$cb:Lcom/pcremote/app/MainActivity$TextCallback;

    iput-object p4, p0, Lcom/pcremote/app/MainActivity$51;->val$e:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 6

    .prologue
    .line 1663
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$51;->val$d:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 1664
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$51;->val$cb:Lcom/pcremote/app/MainActivity$TextCallback;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$51;->val$e:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/pcremote/app/MainActivity$TextCallback;->done(Ljava/lang/String;)V

    .line 1665
    const/4 v0, 0x1

    return v0
.end method
