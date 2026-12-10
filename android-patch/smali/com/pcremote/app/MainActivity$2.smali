.class Lcom/pcremote/app/MainActivity$2;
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
    .line 101
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$2;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 102
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$2;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    invoke-virtual {v0}, Lcom/pcremote/app/Hub;->stop()V

    return-void
.end method
