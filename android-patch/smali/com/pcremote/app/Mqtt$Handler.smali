.class public interface abstract Lcom/pcremote/app/Mqtt$Handler;
.super Ljava/lang/Object;
.source "Mqtt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/Mqtt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Handler"
.end annotation


# virtual methods
.method public abstract onClosed(Ljava/lang/Exception;)V
.end method

.method public abstract onMessage(Ljava/lang/String;[B)V
.end method
