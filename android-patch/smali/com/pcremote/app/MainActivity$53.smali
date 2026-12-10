.class Lcom/pcremote/app/MainActivity$53;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/pcremote/app/MainActivity;->backButton()Landroid/widget/TextView;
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
    .line 1782
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$53;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 1783
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$53;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v0}, Lcom/pcremote/app/MainActivity;->showHome()V

    return-void
.end method
