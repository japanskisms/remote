.class public interface abstract Lcom/pcremote/app/Hub$Listener;
.super Ljava/lang/Object;
.source "Hub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/Hub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onConnection(ZLjava/lang/String;)V
.end method

.method public abstract onUpdate(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end method
