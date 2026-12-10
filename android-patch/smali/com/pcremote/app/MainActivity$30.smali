.class Lcom/pcremote/app/MainActivity$30;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$drag:Landroid/widget/Button;

.field final synthetic val$pad:Lcom/pcremote/app/MainActivity$TouchPad;

.field final synthetic val$pc:Lcom/pcremote/app/MainActivity$Pc;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$TouchPad;Lcom/pcremote/app/MainActivity$Pc;Landroid/widget/Button;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 902
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$30;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$30;->val$pad:Lcom/pcremote/app/MainActivity$TouchPad;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$30;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iput-object p4, p0, Lcom/pcremote/app/MainActivity$30;->val$drag:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .prologue
    .line 904
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$30;->val$pad:Lcom/pcremote/app/MainActivity$TouchPad;

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$30;->val$pad:Lcom/pcremote/app/MainActivity$TouchPad;

    iget-boolean v0, v0, Lcom/pcremote/app/MainActivity$TouchPad;->dragging:Z

    if-nez v0, :cond_46

    const/4 v0, 0x1

    :goto_9
    iput-boolean v0, v1, Lcom/pcremote/app/MainActivity$TouchPad;->dragging:Z

    .line 905
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$30;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$30;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    const-string v3, "mouse"

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$30;->val$pad:Lcom/pcremote/app/MainActivity$TouchPad;

    iget-boolean v0, v0, Lcom/pcremote/app/MainActivity$TouchPad;->dragging:Z

    if-eqz v0, :cond_48

    const-string v0, "down"

    :goto_19
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/pcremote/app/MainActivity;->fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 906
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$30;->val$drag:Landroid/widget/Button;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$30;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$30;->val$pad:Lcom/pcremote/app/MainActivity$TouchPad;

    iget-boolean v0, v0, Lcom/pcremote/app/MainActivity$TouchPad;->dragging:Z

    if-eqz v0, :cond_4b

    sget v0, Lcom/pcremote/app/MainActivity;->AMBER:I

    :goto_29
    iget-object v3, p0, Lcom/pcremote/app/MainActivity$30;->this$0:Lcom/pcremote/app/MainActivity;

    const/16 v4, 0xe

    invoke-virtual {v3, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v0, v3}, Lcom/pcremote/app/MainActivity;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 907
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$30;->val$drag:Landroid/widget/Button;

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$30;->val$pad:Lcom/pcremote/app/MainActivity$TouchPad;

    iget-boolean v0, v0, Lcom/pcremote/app/MainActivity$TouchPad;->dragging:Z

    if-eqz v0, :cond_4e

    const-string v0, "Release"

    :goto_42
    invoke-static {v1, v0}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 908
    return-void

    .line 904
    :cond_46
    const/4 v0, 0x0

    goto :goto_9

    .line 905
    :cond_48
    const-string v0, "up"

    goto :goto_19

    .line 906
    :cond_4b
    sget v0, Lcom/pcremote/app/MainActivity;->CARD2:I

    goto :goto_29

    .line 907
    :cond_4e
    const-string v0, "Drag"

    goto :goto_42
.end method
