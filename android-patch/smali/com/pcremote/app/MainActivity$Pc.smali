.class final Lcom/pcremote/app/MainActivity$Pc;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pc"
.end annotation


# instance fields
.field agent:Lorg/json/JSONObject;

.field code:Ljava/lang/String;

.field color:I

.field name:Ljava/lang/String;

.field service:Lorg/json/JSONObject;

.field state:Ljava/lang/String;

.field status:Lorg/json/JSONObject;

.field sub:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    sget v0, Lcom/pcremote/app/MainActivity;->GREY:I

    iput v0, p0, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 79
    const-string v0, "Connecting\u2026"

    iput-object v0, p0, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    return-void
.end method
