.class public final Lcom/pcremote/app/Mqtt;
.super Ljava/lang/Object;
.source "Mqtt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pcremote/app/Mqtt$Handler;
    }
.end annotation


# instance fields
.field private handler:Lcom/pcremote/app/Mqtt$Handler;

.field private in:Ljava/io/DataInputStream;

.field private volatile open:Z

.field private out:Ljava/io/OutputStream;

.field private packetId:I

.field private sock:Ljava/net/Socket;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x1

    iput v0, p0, Lcom/pcremote/app/Mqtt;->packetId:I

    return-void
.end method

.method static synthetic access$000(Lcom/pcremote/app/Mqtt;)V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/pcremote/app/Mqtt;->readLoop()V

    return-void
.end method

.method static synthetic access$100(Lcom/pcremote/app/Mqtt;)Z
    .registers 2

    .prologue
    .line 18
    iget-boolean v0, p0, Lcom/pcremote/app/Mqtt;->open:Z

    return v0
.end method

.method static synthetic access$200(Lcom/pcremote/app/Mqtt;[B)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lcom/pcremote/app/Mqtt;->write([B)V

    return-void
.end method

.method static synthetic access$300(Lcom/pcremote/app/Mqtt;Ljava/lang/Exception;)V
    .registers 2

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lcom/pcremote/app/Mqtt;->fail(Ljava/lang/Exception;)V

    return-void
.end method

.method private fail(Ljava/lang/Exception;)V
    .registers 3

    .prologue
    .line 150
    iget-boolean v0, p0, Lcom/pcremote/app/Mqtt;->open:Z

    if-nez v0, :cond_5

    .line 154
    :goto_4
    return-void

    .line 151
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/pcremote/app/Mqtt;->open:Z

    .line 152
    :try_start_8
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_d} :catch_13

    .line 153
    :goto_d
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->handler:Lcom/pcremote/app/Mqtt$Handler;

    invoke-interface {v0, p1}, Lcom/pcremote/app/Mqtt$Handler;->onClosed(Ljava/lang/Exception;)V

    goto :goto_4

    .line 152
    :catch_13
    move-exception v0

    goto :goto_d
.end method

.method private declared-synchronized nextId()I
    .registers 3

    .prologue
    .line 157
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/pcremote/app/Mqtt;->packetId:I

    const v1, 0xffff

    rem-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/pcremote/app/Mqtt;->packetId:I

    .line 158
    iget v0, p0, Lcom/pcremote/app/Mqtt;->packetId:I
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    monitor-exit p0

    return v0

    .line 157
    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static packet(I[B)[B
    .registers 5

    .prologue
    .line 179
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length v0, p1

    add-int/lit8 v0, v0, 0x5

    invoke-direct {v2, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 180
    invoke-virtual {v2, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 181
    array-length v0, p1

    .line 183
    :cond_c
    rem-int/lit16 v1, v0, 0x80

    .line 184
    div-int/lit16 v0, v0, 0x80

    .line 185
    if-lez v0, :cond_14

    or-int/lit16 v1, v1, 0x80

    .line 186
    :cond_14
    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 187
    if-gtz v0, :cond_c

    .line 188
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {v2, p1, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 189
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private readBody()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 167
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 169
    :cond_2
    iget-object v2, p0, Lcom/pcremote/app/Mqtt;->in:Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v2

    .line 170
    and-int/lit8 v3, v2, 0x7f

    mul-int/2addr v3, v0

    add-int/2addr v1, v3

    .line 171
    mul-int/lit16 v0, v0, 0x80

    .line 172
    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_2

    .line 173
    new-array v0, v1, [B

    .line 174
    iget-object v1, p0, Lcom/pcremote/app/Mqtt;->in:Ljava/io/DataInputStream;

    invoke-virtual {v1, v0}, Ljava/io/DataInputStream;->readFully([B)V

    .line 175
    return-object v0
.end method

.method private readLoop()V
    .registers 8

    .prologue
    const/4 v6, 0x3

    .line 123
    :cond_1
    :goto_1
    :try_start_1
    iget-boolean v0, p0, Lcom/pcremote/app/Mqtt;->open:Z

    if-eqz v0, :cond_62

    .line 124
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->in:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v1

    .line 125
    invoke-direct {p0}, Lcom/pcremote/app/Mqtt;->readBody()[B

    move-result-object v2

    .line 126
    shr-int/lit8 v0, v1, 0x4

    .line 127
    if-ne v0, v6, :cond_1

    .line 128
    const/4 v0, 0x0

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v0, v3

    .line 129
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x2

    const-string v5, "UTF-8"

    invoke-direct {v3, v2, v4, v0, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 130
    add-int/lit8 v0, v0, 0x2

    .line 131
    shr-int/lit8 v1, v1, 0x1

    and-int/lit8 v1, v1, 0x3

    .line 132
    if-lez v1, :cond_4d

    .line 133
    const/4 v1, 0x4

    new-array v1, v1, [B

    const/4 v4, 0x0

    const/16 v5, 0x40

    aput-byte v5, v1, v4

    const/4 v4, 0x1

    const/4 v5, 0x2

    aput-byte v5, v1, v4

    const/4 v4, 0x2

    aget-byte v5, v2, v0

    aput-byte v5, v1, v4

    const/4 v4, 0x3

    add-int/lit8 v5, v0, 0x1

    aget-byte v5, v2, v5

    aput-byte v5, v1, v4

    invoke-direct {p0, v1}, Lcom/pcremote/app/Mqtt;->write([B)V

    .line 134
    add-int/lit8 v0, v0, 0x2

    .line 136
    :cond_4d
    array-length v1, v2

    sub-int/2addr v1, v0

    new-array v1, v1, [B

    .line 137
    const/4 v4, 0x0

    array-length v5, v1

    invoke-static {v2, v0, v1, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_56} :catch_5e

    .line 139
    :try_start_56
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->handler:Lcom/pcremote/app/Mqtt$Handler;

    invoke-interface {v0, v3, v1}, Lcom/pcremote/app/Mqtt$Handler;->onMessage(Ljava/lang/String;[B)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_5b} :catch_5c

    goto :goto_1

    .line 140
    :catch_5c
    move-exception v0

    goto :goto_1

    .line 144
    :catch_5e
    move-exception v0

    .line 145
    invoke-direct {p0, v0}, Lcom/pcremote/app/Mqtt;->fail(Ljava/lang/Exception;)V

    .line 147
    :cond_62
    return-void
.end method

.method static str(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 193
    invoke-static {p1}, Lcom/pcremote/app/Crypto;->bytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 194
    array-length v1, v0

    shr-int/lit8 v1, v1, 0x8

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 195
    array-length v1, v0

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 196
    const/4 v1, 0x0

    array-length v2, v0

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 197
    return-void
.end method

.method private declared-synchronized write([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 162
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 163
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 164
    monitor-exit p0

    return-void

    .line 162
    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public close()V
    .registers 3

    .prologue
    .line 113
    iget-boolean v0, p0, Lcom/pcremote/app/Mqtt;->open:Z

    .line 114
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/pcremote/app/Mqtt;->open:Z

    .line 116
    if-eqz v0, :cond_10

    const/4 v0, 0x2

    :try_start_8
    new-array v0, v0, [B

    fill-array-data v0, :array_1e

    invoke-direct {p0, v0}, Lcom/pcremote/app/Mqtt;->write([B)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_1c

    .line 118
    :cond_10
    :goto_10
    :try_start_10
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->sock:Ljava/net/Socket;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->sock:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_19} :catch_1a

    .line 119
    :cond_19
    :goto_19
    return-void

    .line 118
    :catch_1a
    move-exception v0

    goto :goto_19

    .line 117
    :catch_1c
    move-exception v0

    goto :goto_10

    .line 116
    :array_1e
    .array-data 1
        -0x20t
        0x0t
    .end array-data
.end method

.method public connect(Ljava/lang/String;IZLjava/lang/String;ILcom/pcremote/app/Mqtt$Handler;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 35
    iput-object p6, p0, Lcom/pcremote/app/Mqtt;->handler:Lcom/pcremote/app/Mqtt$Handler;

    .line 36
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V

    .line 37
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-direct {v0, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x2710

    invoke-virtual {v1, v0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 39
    if-eqz p3, :cond_4e

    .line 40
    invoke-static {}, Ljavax/net/ssl/SSLSocketFactory;->getDefault()Ljavax/net/SocketFactory;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocketFactory;

    .line 41
    invoke-virtual {v0, v1, p1, p2, v3}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    .line 42
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 43
    invoke-static {}, Ljavax/net/ssl/HttpsURLConnection;->getDefaultHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v1

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result v1

    if-nez v1, :cond_4f

    .line 44
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V

    .line 45
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Server certificate doesn\'t match "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4e
    move-object v0, v1

    .line 49
    :cond_4f
    mul-int/lit16 v1, p5, 0x7d0

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 50
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 51
    iput-object v0, p0, Lcom/pcremote/app/Mqtt;->sock:Ljava/net/Socket;

    .line 52
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/pcremote/app/Mqtt;->out:Ljava/io/OutputStream;

    .line 53
    new-instance v1, Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lcom/pcremote/app/Mqtt;->in:Ljava/io/DataInputStream;

    .line 55
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 56
    const-string v1, "MQTT"

    invoke-static {v0, v1}, Lcom/pcremote/app/Mqtt;->str(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 57
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 58
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 59
    shr-int/lit8 v1, p5, 0x8

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 60
    and-int/lit16 v1, p5, 0xff

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 61
    invoke-static {v0, p4}, Lcom/pcremote/app/Mqtt;->str(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 62
    const/16 v1, 0x10

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v1, v0}, Lcom/pcremote/app/Mqtt;->packet(I[B)[B

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pcremote/app/Mqtt;->write([B)V

    .line 64
    iget-object v0, p0, Lcom/pcremote/app/Mqtt;->in:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    .line 65
    invoke-direct {p0}, Lcom/pcremote/app/Mqtt;->readBody()[B

    move-result-object v1

    .line 66
    shr-int/lit8 v0, v0, 0x4

    if-ne v0, v4, :cond_aa

    array-length v0, v1

    if-lt v0, v4, :cond_aa

    aget-byte v0, v1, v3

    if-eqz v0, :cond_b5

    .line 67
    :cond_aa
    invoke-virtual {p0}, Lcom/pcremote/app/Mqtt;->close()V

    .line 68
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Server refused the connection"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    :cond_b5
    iput-boolean v3, p0, Lcom/pcremote/app/Mqtt;->open:Z

    .line 73
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/pcremote/app/Mqtt$1;

    invoke-direct {v1, p0}, Lcom/pcremote/app/Mqtt$1;-><init>(Lcom/pcremote/app/Mqtt;)V

    const-string v2, "mqtt-read"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 76
    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 77
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 78
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/pcremote/app/Mqtt$2;

    invoke-direct {v1, p0, p5}, Lcom/pcremote/app/Mqtt$2;-><init>(Lcom/pcremote/app/Mqtt;I)V

    const-string v2, "mqtt-ping"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 92
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 93
    return-void
.end method

.method public isOpen()Z
    .registers 2

    .prologue
    .line 31
    iget-boolean v0, p0, Lcom/pcremote/app/Mqtt;->open:Z

    return v0
.end method

.method public publish(Ljava/lang/String;[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 106
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 107
    invoke-static {v0, p1}, Lcom/pcremote/app/Mqtt;->str(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 108
    const/4 v1, 0x0

    array-length v2, p2

    invoke-virtual {v0, p2, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 109
    const/16 v1, 0x30

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v1, v0}, Lcom/pcremote/app/Mqtt;->packet(I[B)[B

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pcremote/app/Mqtt;->write([B)V

    .line 110
    return-void
.end method

.method public subscribe(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 96
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 97
    invoke-direct {p0}, Lcom/pcremote/app/Mqtt;->nextId()I

    move-result v1

    .line 98
    shr-int/lit8 v2, v1, 0x8

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 99
    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 100
    invoke-static {v0, p1}, Lcom/pcremote/app/Mqtt;->str(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 101
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 102
    const/16 v1, 0x82

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v1, v0}, Lcom/pcremote/app/Mqtt;->packet(I[B)[B

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/pcremote/app/Mqtt;->write([B)V

    .line 103
    return-void
.end method
