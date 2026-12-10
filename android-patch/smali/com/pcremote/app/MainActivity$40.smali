.class Lcom/pcremote/app/MainActivity$40;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$arg:Ljava/lang/String;

.field final synthetic val$c:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1335
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$40;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$40;->val$c:Ljava/lang/String;

    iput-object p3, p0, Lcom/pcremote/app/MainActivity$40;->val$arg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 1336
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$40;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$40;->val$c:Ljava/lang/String;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$40;->val$arg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->send(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
