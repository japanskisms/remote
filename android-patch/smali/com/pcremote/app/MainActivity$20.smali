.class Lcom/pcremote/app/MainActivity$20;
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


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;)V
    .registers 2

    .prologue
    .line 748
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$20;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 749
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$20;->this$0:Lcom/pcremote/app/MainActivity;

    const-string v1, "Type on the PC"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/pcremote/app/MainActivity;->askTypeText(Ljava/lang/String;Z)V

    return-void
.end method
