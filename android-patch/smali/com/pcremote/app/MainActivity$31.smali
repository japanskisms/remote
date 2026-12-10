.class Lcom/pcremote/app/MainActivity$31;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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

.field final synthetic val$typing:Lcom/pcremote/app/MainActivity$LiveTyping;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;Lcom/pcremote/app/MainActivity$LiveTyping;Landroid/widget/EditText;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 923
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$31;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$31;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$31;->val$typing:Lcom/pcremote/app/MainActivity$LiveTyping;

    iput-object p4, p0, Lcom/pcremote/app/MainActivity$31;->val$keys:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 9

    .prologue
    .line 925
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$31;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$31;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    const-string v2, "kbd"

    const-string v3, "enter"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/pcremote/app/MainActivity;->fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 926
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$31;->val$typing:Lcom/pcremote/app/MainActivity$LiveTyping;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$31;->val$keys:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity$LiveTyping;->reset(Landroid/widget/EditText;)V

    .line 927
    const/4 v0, 0x1

    return v0
.end method
