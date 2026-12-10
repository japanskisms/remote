.class Lcom/pcremote/app/MainActivity$39;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->showWindows(Lorg/json/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$dialog:[Landroid/app/AlertDialog;

.field final synthetic val$w:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;[Landroid/app/AlertDialog;Lorg/json/JSONObject;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1314
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$39;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$39;->val$dialog:[Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$39;->val$w:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 1316
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$39;->val$dialog:[Landroid/app/AlertDialog;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 1317
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$39;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "closewin"

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$39;->val$w:Lorg/json/JSONObject;

    const-string v3, "hwnd"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 1318
    return-void
.end method
