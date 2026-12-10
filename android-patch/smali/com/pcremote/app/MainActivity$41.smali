.class Lcom/pcremote/app/MainActivity$41;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->confirmCmd(Ljava/lang/String;)Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$c:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1341
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$41;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$41;->val$c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 1342
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$41;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$41;->val$c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->confirmPower(Ljava/lang/String;)V

    return-void
.end method
