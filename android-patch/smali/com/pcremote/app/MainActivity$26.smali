.class Lcom/pcremote/app/MainActivity$26;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->showPc(Lcom/pcremote/app/MainActivity$Pc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;

.field final synthetic val$pc:Lcom/pcremote/app/MainActivity$Pc;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 786
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$26;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$26;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 787
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$26;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$26;->val$pc:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {v0, v1}, Lcom/pcremote/app/MainActivity;->startUnlock(Lcom/pcremote/app/MainActivity$Pc;)V

    return-void
.end method
