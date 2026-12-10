.class Lcom/pcremote/app/MainActivity$5$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/pcremote/app/MainActivity$5;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity$5;)V
    .registers 2

    .prologue
    .line 267
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$5$1;->this$1:Lcom/pcremote/app/MainActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 268
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$5$1;->this$1:Lcom/pcremote/app/MainActivity$5;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$5;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    return-void
.end method
