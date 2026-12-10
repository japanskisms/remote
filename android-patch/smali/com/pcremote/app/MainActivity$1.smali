.class Lcom/pcremote/app/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/pcremote/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;)V
    .registers 2

    .prologue
    .line 95
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$1;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 97
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$1;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    .line 98
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$1;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 99
    return-void
.end method
