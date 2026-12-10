.class Lcom/pcremote/app/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->onUpdate(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$msg:Lorg/json/JSONObject;

.field final synthetic val$which:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 241
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$4;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$4;->val$code:Ljava/lang/String;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$4;->val$which:Ljava/lang/String;

    iput-object p4, p0, Lcom/pcremote/app/MainActivity$4;->val$msg:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 243
    iget-object v2, p0, Lcom/pcremote/app/MainActivity$4;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$4;->val$code:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/pcremote/app/MainActivity;->byCode(Ljava/lang/String;)Lcom/pcremote/app/MainActivity$Pc;

    move-result-object v2

    .line 244
    if-nez v2, :cond_d

    .line 254
    :cond_c
    :goto_c
    return-void

    .line 245
    :cond_d
    iget-object v3, p0, Lcom/pcremote/app/MainActivity$4;->val$which:Ljava/lang/String;

    const-string v4, "pa"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$4;->val$msg:Lorg/json/JSONObject;

    iput-object v0, v2, Lcom/pcremote/app/MainActivity$Pc;->agent:Lorg/json/JSONObject;

    .line 253
    :cond_1b
    :goto_1b
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$4;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    goto :goto_c

    .line 246
    :cond_21
    iget-object v3, p0, Lcom/pcremote/app/MainActivity$4;->val$which:Ljava/lang/String;

    const-string v4, "ps"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    iget-object v0, p0, Lcom/pcremote/app/MainActivity$4;->val$msg:Lorg/json/JSONObject;

    iput-object v0, v2, Lcom/pcremote/app/MainActivity$Pc;->service:Lorg/json/JSONObject;

    goto :goto_1b

    .line 247
    :cond_30
    iget-object v3, p0, Lcom/pcremote/app/MainActivity$4;->val$which:Ljava/lang/String;

    const-string v4, "s"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 248
    iget-object v3, p0, Lcom/pcremote/app/MainActivity$4;->val$msg:Lorg/json/JSONObject;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "image"

    aput-object v5, v4, v1

    const-string v5, "windows"

    aput-object v5, v4, v0

    const/4 v5, 0x2

    const-string v6, "re"

    aput-object v6, v4, v5

    const/4 v5, 0x3

    const-string v6, "focus"

    aput-object v6, v4, v5

    invoke-static {v3, v4}, Lcom/pcremote/app/MainActivity;->copyWithout(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 249
    iget-object v4, v2, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    if-nez v4, :cond_71

    .line 250
    :goto_59
    iput-object v3, v2, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    .line 251
    if-nez v0, :cond_6b

    const-string v0, "type"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    :cond_6b
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$4;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->savePcs()V

    goto :goto_1b

    :cond_71
    move v0, v1

    .line 249
    goto :goto_59
.end method
