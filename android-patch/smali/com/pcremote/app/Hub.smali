.class public final Lcom/pcremote/app/Hub;
.super Ljava/lang/Object;
.source "Hub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pcremote/app/Hub$Listener;,
        Lcom/pcremote/app/Hub$Pending;,
        Lcom/pcremote/app/Hub$ReplyCallback;
    }
.end annotation


# static fields
.field static BROKERS:[[Ljava/lang/String;


# instance fields
.field private volatile broker:Ljava/lang/String;

.field private final codeByBase:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final listener:Lcom/pcremote/app/Hub$Listener;

.field private loop:Ljava/lang/Thread;

.field private volatile mqtt:Lcom/pcremote/app/Mqtt;

.field private final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/pcremote/app/Hub$Pending;",
            ">;"
        }
    .end annotation
.end field

.field private volatile running:Z

.field private final writer:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 23
    new-array v0, v5, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "broker.emqx.io"

    aput-object v2, v1, v3

    const-string v2, "8883"

    aput-object v2, v1, v4

    const-string v2, "1"

    aput-object v2, v1, v5

    aput-object v1, v0, v3

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "broker.hivemq.com"

    aput-object v2, v1, v3

    const-string v2, "8883"

    aput-object v2, v1, v4

    const-string v2, "1"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    sput-object v0, Lcom/pcremote/app/Hub;->BROKERS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/pcremote/app/Hub$Listener;)V
    .registers 3

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/pcremote/app/Hub;->codeByBase:Ljava/util/Map;

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/pcremote/app/Hub;->pending:Ljava/util/Map;

    .line 41
    new-instance v0, Lcom/pcremote/app/Hub$1;

    invoke-direct {v0, p0}, Lcom/pcremote/app/Hub$1;-><init>(Lcom/pcremote/app/Hub;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/pcremote/app/Hub;->writer:Ljava/util/concurrent/ExecutorService;

    .line 50
    const-string v0, ""

    iput-object v0, p0, Lcom/pcremote/app/Hub;->broker:Ljava/lang/String;

    .line 53
    iput-object p1, p0, Lcom/pcremote/app/Hub;->listener:Lcom/pcremote/app/Hub$Listener;

    return-void
.end method

.method static synthetic access$000(Lcom/pcremote/app/Hub;)V
    .registers 1

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/pcremote/app/Hub;->connectLoop()V

    return-void
.end method

.method static synthetic access$100(Lcom/pcremote/app/Hub;Ljava/lang/String;[B)V
    .registers 3

    .prologue
    .line 20
    invoke-direct {p0, p1, p2}, Lcom/pcremote/app/Hub;->handle(Ljava/lang/String;[B)V

    return-void
.end method

.method static synthetic access$300(Lcom/pcremote/app/Hub;)Lcom/pcremote/app/Mqtt;
    .registers 2

    .prologue
    .line 20
    iget-object v0, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    return-object v0
.end method

.method static synthetic access$400(Lcom/pcremote/app/Hub;)Z
    .registers 2

    .prologue
    .line 20
    iget-boolean v0, p0, Lcom/pcremote/app/Hub;->running:Z

    return v0
.end method

.method static synthetic access$500(Lcom/pcremote/app/Hub;Z)V
    .registers 2

    .prologue
    .line 20
    invoke-direct {p0, p1}, Lcom/pcremote/app/Hub;->expire(Z)V

    return-void
.end method

.method public static base(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 55
    invoke-static {p0}, Lcom/pcremote/app/Crypto;->topics(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private connectLoop()V
    .registers 15

    .prologue
    const/16 v9, 0x3e8

    const/4 v7, 0x0

    .line 95
    move v0, v7

    move v8, v9

    .line 96
    :goto_5
    iget-boolean v1, p0, Lcom/pcremote/app/Hub;->running:Z

    if-eqz v1, :cond_92

    .line 97
    sget-object v1, Lcom/pcremote/app/Hub;->BROKERS:[[Ljava/lang/String;

    sget-object v2, Lcom/pcremote/app/Hub;->BROKERS:[[Ljava/lang/String;

    array-length v2, v2

    rem-int v2, v0, v2

    aget-object v11, v1, v2

    .line 98
    add-int/lit8 v10, v0, 0x1

    .line 99
    new-instance v0, Lcom/pcremote/app/Mqtt;

    invoke-direct {v0}, Lcom/pcremote/app/Mqtt;-><init>()V

    .line 100
    new-instance v12, Ljava/lang/Object;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 102
    const/4 v1, 0x0

    :try_start_1f
    aget-object v1, v11, v1

    const/4 v2, 0x1

    aget-object v2, v11, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "1"

    const/4 v4, 0x2

    aget-object v4, v11, v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pcr-app-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 103
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v13, 0xc

    invoke-virtual {v5, v6, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1e

    new-instance v6, Lcom/pcremote/app/Hub$4;

    invoke-direct {v6, p0, v12}, Lcom/pcremote/app/Hub$4;-><init>(Lcom/pcremote/app/Hub;Ljava/lang/Object;)V

    .line 102
    invoke-virtual/range {v0 .. v6}, Lcom/pcremote/app/Mqtt;->connect(Ljava/lang/String;IZLjava/lang/String;ILcom/pcremote/app/Mqtt$Handler;)V

    .line 111
    monitor-enter p0
    :try_end_5e
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_5e} :catch_91
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_5e} :catch_96

    :try_start_5e
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/pcremote/app/Hub;->codeByBase:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit p0
    :try_end_6a
    .catchall {:try_start_5e .. :try_end_6a} :catchall_93

    .line 112
    :try_start_6a
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/+"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/pcremote/app/Mqtt;->subscribe(Ljava/lang/String;)V
    :try_end_90
    .catch Ljava/lang/InterruptedException; {:try_start_6a .. :try_end_90} :catch_91
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_90} :catch_96

    goto :goto_6e

    .line 121
    :catch_91
    move-exception v0

    .line 138
    :cond_92
    :goto_92
    return-void

    .line 111
    :catchall_93
    move-exception v1

    :try_start_94
    monitor-exit p0
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_93

    :try_start_95
    throw v1
    :try_end_96
    .catch Ljava/lang/InterruptedException; {:try_start_95 .. :try_end_96} :catch_91
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_96} :catch_96

    .line 123
    :catch_96
    move-exception v1

    move v1, v10

    move v2, v8

    .line 126
    :goto_99
    invoke-virtual {v0}, Lcom/pcremote/app/Mqtt;->close()V

    .line 127
    iget-object v3, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    if-ne v3, v0, :cond_a3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    .line 128
    :cond_a3
    invoke-direct {p0}, Lcom/pcremote/app/Hub;->failAllPending()V

    .line 129
    iget-boolean v0, p0, Lcom/pcremote/app/Hub;->running:Z

    if-eqz v0, :cond_92

    .line 130
    iget-object v0, p0, Lcom/pcremote/app/Hub;->listener:Lcom/pcremote/app/Hub$Listener;

    aget-object v3, v11, v7

    invoke-interface {v0, v7, v3}, Lcom/pcremote/app/Hub$Listener;->onConnection(ZLjava/lang/String;)V

    .line 132
    int-to-long v4, v2

    :try_start_b2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_b5
    .catch Ljava/lang/InterruptedException; {:try_start_b2 .. :try_end_b5} :catch_ec

    .line 136
    mul-int/lit8 v0, v2, 0x2

    const/16 v2, 0x3a98

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v0, v1

    move v8, v2

    .line 137
    goto/16 :goto_5

    .line 113
    :cond_c1
    :try_start_c1
    iput-object v0, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    .line 114
    const/4 v1, 0x0

    aget-object v1, v11, v1

    iput-object v1, p0, Lcom/pcremote/app/Hub;->broker:Ljava/lang/String;
    :try_end_c8
    .catch Ljava/lang/InterruptedException; {:try_start_c1 .. :try_end_c8} :catch_91
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_c8} :catch_96

    .line 116
    add-int/lit8 v1, v10, -0x1

    .line 117
    :try_start_ca
    iget-object v2, p0, Lcom/pcremote/app/Hub;->listener:Lcom/pcremote/app/Hub$Listener;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/pcremote/app/Hub;->broker:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Lcom/pcremote/app/Hub$Listener;->onConnection(ZLjava/lang/String;)V

    .line 118
    monitor-enter v12
    :try_end_d3
    .catch Ljava/lang/InterruptedException; {:try_start_ca .. :try_end_d3} :catch_91
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_d3} :catch_e6

    .line 119
    :goto_d3
    :try_start_d3
    iget-boolean v2, p0, Lcom/pcremote/app/Hub;->running:Z

    if-eqz v2, :cond_e9

    invoke-virtual {v0}, Lcom/pcremote/app/Mqtt;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_e9

    const-wide/16 v2, 0x1388

    invoke-virtual {v12, v2, v3}, Ljava/lang/Object;->wait(J)V

    goto :goto_d3

    .line 120
    :catchall_e3
    move-exception v2

    monitor-exit v12
    :try_end_e5
    .catchall {:try_start_d3 .. :try_end_e5} :catchall_e3

    :try_start_e5
    throw v2
    :try_end_e6
    .catch Ljava/lang/InterruptedException; {:try_start_e5 .. :try_end_e6} :catch_91
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_e6} :catch_e6

    .line 123
    :catch_e6
    move-exception v2

    move v2, v9

    goto :goto_99

    .line 120
    :cond_e9
    :try_start_e9
    monitor-exit v12
    :try_end_ea
    .catchall {:try_start_e9 .. :try_end_ea} :catchall_e3

    move v2, v9

    .line 125
    goto :goto_99

    .line 133
    :catch_ec
    move-exception v0

    goto :goto_92
.end method

.method private expire(Z)V
    .registers 10

    .prologue
    .line 216
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 217
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 218
    iget-object v4, p0, Lcom/pcremote/app/Hub;->pending:Ljava/util/Map;

    monitor-enter v4

    .line 219
    :try_start_c
    iget-object v0, p0, Lcom/pcremote/app/Hub;->pending:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 220
    :cond_16
    :goto_16
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 221
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/Hub$Pending;

    .line 222
    if-nez p1, :cond_30

    iget-wide v6, v0, Lcom/pcremote/app/Hub$Pending;->deadline:J

    cmp-long v6, v6, v2

    if-gtz v6, :cond_16

    .line 223
    :cond_30
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    goto :goto_16

    .line 227
    :catchall_37
    move-exception v0

    monitor-exit v4
    :try_end_39
    .catchall {:try_start_c .. :try_end_39} :catchall_37

    throw v0

    :cond_3a
    :try_start_3a
    monitor-exit v4
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_37

    .line 228
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/Hub$Pending;

    iget-object v0, v0, Lcom/pcremote/app/Hub$Pending;->cb:Lcom/pcremote/app/Hub$ReplyCallback;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lcom/pcremote/app/Hub$ReplyCallback;->onReply(Lorg/json/JSONObject;)V

    goto :goto_3f

    .line 229
    :cond_52
    return-void
.end method

.method private failAllPending()V
    .registers 2

    .prologue
    .line 213
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/pcremote/app/Hub;->expire(Z)V

    return-void
.end method

.method private handle(Ljava/lang/String;[B)V
    .registers 8

    .prologue
    .line 141
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 142
    if-gez v1, :cond_9

    .line 162
    :cond_8
    :goto_8
    return-void

    .line 144
    :cond_9
    monitor-enter p0

    :try_start_a
    iget-object v0, p0, Lcom/pcremote/app/Hub;->codeByBase:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    monitor-exit p0
    :try_end_18
    .catchall {:try_start_a .. :try_end_18} :catchall_66

    .line 145
    if-eqz v0, :cond_8

    .line 146
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 147
    const-string v2, "c"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 150
    :try_start_28
    new-instance v2, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/pcremote/app/Crypto;->key(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v3, p2}, Lcom/pcremote/app/Crypto;->decrypt([B[B)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_35} :catch_72

    .line 154
    const-string v3, "r"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6c

    .line 156
    iget-object v3, p0, Lcom/pcremote/app/Hub;->pending:Ljava/util/Map;

    monitor-enter v3

    :try_start_40
    iget-object v1, p0, Lcom/pcremote/app/Hub;->pending:Ljava/util/Map;

    const-string v4, "re"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/pcremote/app/Hub$Pending;

    monitor-exit v3
    :try_end_4f
    .catchall {:try_start_40 .. :try_end_4f} :catchall_69

    .line 157
    if-eqz v1, :cond_56

    iget-object v1, v1, Lcom/pcremote/app/Hub$Pending;->cb:Lcom/pcremote/app/Hub$ReplyCallback;

    invoke-interface {v1, v2}, Lcom/pcremote/app/Hub$ReplyCallback;->onReply(Lorg/json/JSONObject;)V

    .line 158
    :cond_56
    const-string v1, "cpu"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/pcremote/app/Hub;->listener:Lcom/pcremote/app/Hub$Listener;

    const-string v3, "s"

    invoke-interface {v1, v0, v3, v2}, Lcom/pcremote/app/Hub$Listener;->onUpdate(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_8

    .line 144
    :catchall_66
    move-exception v0

    :try_start_67
    monitor-exit p0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    throw v0

    .line 156
    :catchall_69
    move-exception v0

    :try_start_6a
    monitor-exit v3
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_69

    throw v0

    .line 161
    :cond_6c
    iget-object v3, p0, Lcom/pcremote/app/Hub;->listener:Lcom/pcremote/app/Hub$Listener;

    invoke-interface {v3, v0, v1, v2}, Lcom/pcremote/app/Hub$Listener;->onUpdate(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_8

    .line 151
    :catch_72
    move-exception v0

    goto :goto_8
.end method

.method private scheduleTimeoutCheck(I)V
    .registers 4

    .prologue
    .line 203
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/pcremote/app/Hub$6;

    invoke-direct {v1, p0, p1}, Lcom/pcremote/app/Hub$6;-><init>(Lcom/pcremote/app/Hub;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 209
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 210
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 211
    return-void
.end method

.method private send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 14

    .prologue
    .line 182
    iget-object v7, p0, Lcom/pcremote/app/Hub;->writer:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/pcremote/app/Hub$5;

    move-object v1, p0

    move-object v2, p5

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/pcremote/app/Hub$5;-><init>(Lcom/pcremote/app/Hub;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v7, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 200
    return-void
.end method

.method public static timeoutFor(Ljava/lang/String;)I
    .registers 2

    .prologue
    .line 233
    const-string v0, "screenshot"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "unlock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_10
    const v0, 0xafc8

    .line 237
    :goto_13
    return v0

    .line 234
    :cond_14
    const-string v0, "open"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/16 v0, 0x61a8

    goto :goto_13

    .line 235
    :cond_1f
    const-string v0, "apps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "close"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "closewin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "volume"

    .line 236
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "type"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    :cond_47
    const/16 v0, 0x3a98

    goto :goto_13

    .line 237
    :cond_4a
    const/16 v0, 0x2710

    goto :goto_13
.end method


# virtual methods
.method public fire(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 11

    .prologue
    .line 177
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/pcremote/app/Hub;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 178
    return-void
.end method

.method public isConnected()Z
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    invoke-virtual {v0}, Lcom/pcremote/app/Mqtt;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/pcremote/app/Hub$ReplyCallback;)V
    .registers 14

    .prologue
    const/4 v5, 0x0

    .line 166
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 167
    new-instance v0, Lcom/pcremote/app/Hub$Pending;

    invoke-direct {v0, v5}, Lcom/pcremote/app/Hub$Pending;-><init>(Lcom/pcremote/app/Hub$1;)V

    .line 168
    iput-object p5, v0, Lcom/pcremote/app/Hub$Pending;->cb:Lcom/pcremote/app/Hub$ReplyCallback;

    .line 169
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    int-to-long v6, p4

    add-long/2addr v2, v6

    iput-wide v2, v0, Lcom/pcremote/app/Hub$Pending;->deadline:J

    .line 170
    iget-object v1, p0, Lcom/pcremote/app/Hub;->pending:Ljava/util/Map;

    monitor-enter v1

    :try_start_22
    iget-object v2, p0, Lcom/pcremote/app/Hub;->pending:Ljava/util/Map;

    invoke-interface {v2, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_33

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 171
    invoke-direct/range {v0 .. v5}, Lcom/pcremote/app/Hub;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 172
    invoke-direct {p0, p4}, Lcom/pcremote/app/Hub;->scheduleTimeoutCheck(I)V

    .line 173
    return-void

    .line 170
    :catchall_33
    move-exception v0

    :try_start_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v0
.end method

.method public declared-synchronized setCodes(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 60
    monitor-enter p0

    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 61
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 62
    iget-object v3, p0, Lcom/pcremote/app/Hub;->codeByBase:Ljava/util/Map;

    invoke-static {v0}, Lcom/pcremote/app/Hub;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_a

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_26

    goto :goto_a

    .line 60
    :catchall_26
    move-exception v0

    monitor-exit p0

    throw v0

    .line 64
    :cond_29
    :try_start_29
    iget-object v0, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    .line 65
    if-eqz v0, :cond_43

    invoke-virtual {v0}, Lcom/pcremote/app/Mqtt;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_43

    .line 66
    iget-object v2, p0, Lcom/pcremote/app/Hub;->writer:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/pcremote/app/Hub$2;

    invoke-direct {v3, p0, v1, v0}, Lcom/pcremote/app/Hub$2;-><init>(Lcom/pcremote/app/Hub;Ljava/util/List;Lcom/pcremote/app/Mqtt;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_43
    .catchall {:try_start_29 .. :try_end_43} :catchall_26

    .line 72
    :cond_43
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized start()V
    .registers 4

    .prologue
    .line 76
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/pcremote/app/Hub;->running:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_24

    if-eqz v0, :cond_7

    .line 83
    :goto_5
    monitor-exit p0

    return-void

    .line 77
    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lcom/pcremote/app/Hub;->running:Z

    .line 78
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/pcremote/app/Hub$3;

    invoke-direct {v1, p0}, Lcom/pcremote/app/Hub$3;-><init>(Lcom/pcremote/app/Hub;)V

    const-string v2, "hub"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/pcremote/app/Hub;->loop:Ljava/lang/Thread;

    .line 81
    iget-object v0, p0, Lcom/pcremote/app/Hub;->loop:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 82
    iget-object v0, p0, Lcom/pcremote/app/Hub;->loop:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_24

    goto :goto_5

    .line 76
    :catchall_24
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stop()V
    .registers 3

    .prologue
    .line 86
    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/pcremote/app/Hub;->running:Z

    .line 87
    iget-object v0, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    .line 88
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/pcremote/app/Hub;->mqtt:Lcom/pcremote/app/Mqtt;

    .line 89
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/pcremote/app/Mqtt;->close()V

    .line 90
    :cond_e
    iget-object v0, p0, Lcom/pcremote/app/Hub;->loop:Ljava/lang/Thread;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/pcremote/app/Hub;->loop:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 91
    :cond_17
    invoke-direct {p0}, Lcom/pcremote/app/Hub;->failAllPending()V
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_1c

    .line 92
    monitor-exit p0

    return-void

    .line 86
    :catchall_1c
    move-exception v0

    monitor-exit p0

    throw v0
.end method
