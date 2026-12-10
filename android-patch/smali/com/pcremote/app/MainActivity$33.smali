.class Lcom/pcremote/app/MainActivity$33;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->mouseClick(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$pc:Lcom/pcremote/app/MainActivity$Pc;

.field final synthetic val$which:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1041
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$33;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$33;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$33;->val$which:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .prologue
    .line 1042
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$33;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$33;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    const-string v2, "mouse"

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$33;->val$which:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/pcremote/app/MainActivity;->fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
