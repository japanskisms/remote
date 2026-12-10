.class final Lcom/pcremote/app/Hub$Pending;
.super Ljava/lang/Object;
.source "Hub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/Hub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pending"
.end annotation


# instance fields
.field cb:Lcom/pcremote/app/Hub$ReplyCallback;

.field deadline:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/pcremote/app/Hub$1;)V
    .registers 2

    .prologue
    .line 33
    invoke-direct {p0}, Lcom/pcremote/app/Hub$Pending;-><init>()V

    return-void
.end method
