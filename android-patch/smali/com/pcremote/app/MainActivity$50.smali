.class Lcom/pcremote/app/MainActivity$50;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$e:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$TextCallback;Landroid/widget/EditText;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1656
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$50;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$50;->val$cb:Lcom/pcremote/app/MainActivity$TextCallback;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$50;->val$e:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .prologue
    .line 1657
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$50;->val$cb:Lcom/pcremote/app/MainActivity$TextCallback;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$50;->val$e:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/pcremote/app/MainActivity$TextCallback;->done(Ljava/lang/String;)V

    return-void
.end method
