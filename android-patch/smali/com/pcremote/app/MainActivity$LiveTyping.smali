.class final Lcom/pcremote/app/MainActivity$LiveTyping;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "LiveTyping"
.end annotation


# instance fields
.field last:Ljava/lang/String;

.field final pc:Lcom/pcremote/app/MainActivity$Pc;

.field resetting:Z

.field final synthetic this$0:Lcom/pcremote/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 4

    .prologue
    .line 1011
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1008
    const-string v0, ""

    iput-object v0, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->last:Ljava/lang/String;

    .line 1011
    iput-object p2, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->pc:Lcom/pcremote/app/MainActivity$Pc;

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 1024
    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->resetting:Z

    if-eqz v0, :cond_6

    .line 1037
    :goto_5
    return-void

    .line 1025
    :cond_6
    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    move v0, v1

    .line 1027
    :goto_b
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_28

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->last:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_28

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iget-object v4, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->last:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v3, v4, :cond_28

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 1028
    :cond_28
    :goto_28
    iget-object v3, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->last:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v0

    if-ge v1, v3, :cond_40

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v4, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->pc:Lcom/pcremote/app/MainActivity$Pc;

    const-string v5, "kbd"

    const-string v6, "backspace"

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 1029
    :cond_40
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v0, :cond_5f

    .line 1031
    :try_start_46
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1032
    const-string v3, "text"

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1033
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->pc:Lcom/pcremote/app/MainActivity$Pc;

    const-string v4, "kbd"

    const-string v5, "text"

    invoke-virtual {v0, v3, v4, v5, v1}, Lcom/pcremote/app/MainActivity;->fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_5f} :catch_62

    .line 1036
    :cond_5f
    :goto_5f
    iput-object v2, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->last:Ljava/lang/String;

    goto :goto_5

    .line 1034
    :catch_62
    move-exception v0

    goto :goto_5f
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .prologue
    .line 1020
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .prologue
    .line 1021
    return-void
.end method

.method reset(Landroid/widget/EditText;)V
    .registers 3

    .prologue
    .line 1014
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->resetting:Z

    .line 1015
    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1016
    const-string v0, ""

    iput-object v0, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->last:Ljava/lang/String;

    .line 1017
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pcremote/app/MainActivity$LiveTyping;->resetting:Z

    .line 1018
    return-void
.end method
