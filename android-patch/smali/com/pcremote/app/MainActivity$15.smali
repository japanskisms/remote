.class Lcom/pcremote/app/MainActivity$15;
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

.field final synthetic val$sendTyped:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 679
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$15;->this$0:Lcom/pcremote/app/MainActivity;

    iput-object p2, p0, Lcom/pcremote/app/MainActivity$15;->val$sendTyped:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 680
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$15;->val$sendTyped:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
