.class public final Lcom/pcremote/app/Crypto;
.super Ljava/lang/Object;
.source "Crypto.java"


# static fields
.field static final AAD:[B

.field static final ALPHABET:Ljava/lang/String; = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"

.field static final B64:[C

.field static final RANDOM:Ljava/security/SecureRandom;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 17
    const-string v0, "pcremote-v2"

    invoke-static {v0}, Lcom/pcremote/app/Crypto;->bytes(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lcom/pcremote/app/Crypto;->AAD:[B

    .line 18
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/pcremote/app/Crypto;->RANDOM:Ljava/security/SecureRandom;

    .line 87
    const-string v0, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcom/pcremote/app/Crypto;->B64:[C

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b64decode(Ljava/lang/String;)[B
    .registers 9

    .prologue
    const/16 v7, 0x80

    const/4 v1, 0x0

    .line 103
    new-array v4, v7, [I

    .line 104
    const/4 v0, -0x1

    invoke-static {v4, v0}, Ljava/util/Arrays;->fill([II)V

    move v0, v1

    .line 105
    :goto_a
    const/16 v2, 0x40

    if-ge v0, v2, :cond_17

    sget-object v2, Lcom/pcremote/app/Crypto;->B64:[C

    aget-char v2, v2, v0

    aput v0, v4, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 106
    :cond_17
    const/16 v0, 0x2d

    const/16 v2, 0x3e

    aput v2, v4, v0

    .line 107
    const/16 v0, 0x5f

    const/16 v2, 0x3f

    aput v2, v4, v0

    .line 108
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x4

    invoke-direct {v5, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    move v0, v1

    move v2, v1

    move v3, v1

    .line 110
    :goto_33
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_41

    .line 111
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 112
    const/16 v6, 0x3d

    if-ne v1, v6, :cond_46

    .line 124
    :cond_41
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    .line 113
    :cond_46
    if-ge v1, v7, :cond_4c

    aget v6, v4, v1

    if-gez v6, :cond_5f

    .line 114
    :cond_4c
    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-eqz v1, :cond_57

    move v1, v2

    .line 110
    :cond_53
    :goto_53
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_33

    .line 115
    :cond_57
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bad base64"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 117
    :cond_5f
    shl-int/lit8 v3, v3, 0x6

    aget v1, v4, v1

    or-int/2addr v3, v1

    .line 118
    add-int/lit8 v1, v2, 0x6

    .line 119
    const/16 v2, 0x8

    if-lt v1, v2, :cond_53

    .line 120
    add-int/lit8 v1, v1, -0x8

    .line 121
    shr-int v2, v3, v1

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v5, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_53
.end method

.method public static b64encode([B)Ljava/lang/String;
    .registers 8

    .prologue
    const/16 v3, 0x3d

    .line 90
    new-instance v4, Ljava/lang/StringBuilder;

    array-length v0, p0

    add-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x3

    mul-int/lit8 v0, v0, 0x4

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 91
    const/4 v0, 0x0

    :goto_f
    array-length v1, p0

    if-ge v0, v1, :cond_6e

    .line 92
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 93
    add-int/lit8 v2, v0, 0x1

    array-length v5, p0

    if-ge v2, v5, :cond_26

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    .line 94
    :cond_26
    add-int/lit8 v2, v0, 0x2

    array-length v5, p0

    if-ge v2, v5, :cond_32

    add-int/lit8 v2, v0, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v1, v2

    .line 95
    :cond_32
    sget-object v2, Lcom/pcremote/app/Crypto;->B64:[C

    shr-int/lit8 v5, v1, 0x12

    and-int/lit8 v5, v5, 0x3f

    aget-char v2, v2, v5

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/pcremote/app/Crypto;->B64:[C

    shr-int/lit8 v6, v1, 0xc

    and-int/lit8 v6, v6, 0x3f

    aget-char v5, v5, v6

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 96
    add-int/lit8 v2, v0, 0x1

    array-length v5, p0

    if-ge v2, v5, :cond_6a

    sget-object v2, Lcom/pcremote/app/Crypto;->B64:[C

    shr-int/lit8 v5, v1, 0x6

    and-int/lit8 v5, v5, 0x3f

    aget-char v2, v2, v5

    :goto_56
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 97
    add-int/lit8 v2, v0, 0x2

    array-length v5, p0

    if-ge v2, v5, :cond_6c

    sget-object v2, Lcom/pcremote/app/Crypto;->B64:[C

    and-int/lit8 v1, v1, 0x3f

    aget-char v1, v2, v1

    :goto_64
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 91
    add-int/lit8 v0, v0, 0x3

    goto :goto_f

    :cond_6a
    move v2, v3

    .line 96
    goto :goto_56

    :cond_6c
    move v1, v3

    .line 97
    goto :goto_64

    .line 99
    :cond_6e
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static bytes(Ljava/lang/String;)[B
    .registers 3

    .prologue
    .line 73
    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_7

    move-result-object v0

    return-object v0

    :catch_7
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static decrypt([B[B)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v6, 0xc

    .line 64
    array-length v0, p1

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_f

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "too short"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_f
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 66
    const/4 v1, 0x2

    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "AES"

    invoke-direct {v2, p0, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v3, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v4, 0x80

    const/4 v5, 0x0

    invoke-direct {v3, v4, p1, v5, v6}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[BII)V

    invoke-virtual {v0, v1, v2, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 67
    sget-object v1, Lcom/pcremote/app/Crypto;->AAD:[B

    invoke-virtual {v0, v1}, Ljavax/crypto/Cipher;->updateAAD([B)V

    .line 68
    new-instance v1, Ljava/lang/String;

    array-length v2, p1

    add-int/lit8 v2, v2, -0xc

    invoke-virtual {v0, p1, v6, v2}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1
.end method

.method public static encrypt([BLjava/lang/String;)[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v7, 0xc

    const/4 v6, 0x0

    .line 50
    new-array v0, v7, [B

    .line 51
    sget-object v1, Lcom/pcremote/app/Crypto;->RANDOM:Ljava/security/SecureRandom;

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 52
    const-string v1, "AES/GCM/NoPadding"

    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 53
    const/4 v2, 0x1

    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "AES"

    invoke-direct {v3, p0, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v4, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v5, 0x80

    invoke-direct {v4, v5, v0}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v1, v2, v3, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 54
    sget-object v2, Lcom/pcremote/app/Crypto;->AAD:[B

    invoke-virtual {v1, v2}, Ljavax/crypto/Cipher;->updateAAD([B)V

    .line 55
    invoke-static {p1}, Lcom/pcremote/app/Crypto;->bytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v1

    .line 56
    array-length v2, v1

    add-int/lit8 v2, v2, 0xc

    new-array v2, v2, [B

    .line 57
    invoke-static {v0, v6, v2, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 58
    array-length v0, v1

    invoke-static {v1, v6, v2, v7, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 59
    return-object v2
.end method

.method static hex([B)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 82
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    array-length v3, p0

    move v0, v1

    :goto_8
    if-ge v0, v3, :cond_25

    aget-byte v4, p0, v0

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "%02x"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v7, v1

    invoke-static {v5, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 84
    :cond_25
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static key(Ljava/lang/String;)[B
    .registers 3

    .prologue
    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pcremote-key:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/pcremote/app/Crypto;->raw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/pcremote/app/Crypto;->sha256(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method public static normalizeCode(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .prologue
    const/4 v1, 0x0

    const/16 v10, 0xc

    const/16 v9, 0x8

    const/4 v8, 0x4

    const/4 v3, 0x0

    .line 24
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 25
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v5

    array-length v6, v5

    move v2, v3

    :goto_18
    if-ge v2, v6, :cond_40

    aget-char v0, v5, v2

    .line 26
    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v7

    if-nez v7, :cond_26

    .line 25
    :goto_22
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_18

    .line 27
    :cond_26
    const/16 v7, 0x30

    if-ne v0, v7, :cond_2c

    const/16 v0, 0x4f

    .line 28
    :cond_2c
    const/16 v7, 0x31

    if-ne v0, v7, :cond_32

    const/16 v0, 0x49

    .line 29
    :cond_32
    const-string v7, "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"

    invoke-virtual {v7, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gez v7, :cond_3c

    move-object v0, v1

    .line 33
    :goto_3b
    return-object v0

    .line 30
    :cond_3c
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_22

    .line 32
    :cond_40
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-eq v0, v10, :cond_48

    move-object v0, v1

    goto :goto_3b

    .line 33
    :cond_48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3, v8}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3b
.end method

.method static raw(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 37
    const-string v0, "-"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static sha256(Ljava/lang/String;)[B
    .registers 3

    .prologue
    .line 77
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-static {p0}, Lcom/pcremote/app/Crypto;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_f

    move-result-object v0

    return-object v0

    .line 78
    :catch_f
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static topics(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pcremote/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pcremote-topic:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/pcremote/app/Crypto;->raw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/pcremote/app/Crypto;->sha256(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/pcremote/app/Crypto;->hex([B)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x18

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
