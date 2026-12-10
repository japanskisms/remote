.class public Lcom/pcremote/app/WolClick;
.super Ljava/lang/Object;
.source "WolClick.java"

# "Turn on PC" button: sends a Wake-on-LAN magic packet over the phone's Wi-Fi to the
# PC's network card, using the MAC/broadcast address the PC reported in its status ("wol").

.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


.field final act:Lcom/pcremote/app/MainActivity;

.field final pc:Lcom/pcremote/app/MainActivity$Pc;

.field volatile result:Ljava/lang/String;


.method public constructor <init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/pcremote/app/WolClick;->act:Lcom/pcremote/app/MainActivity;
    iput-object p2, p0, Lcom/pcremote/app/WolClick;->pc:Lcom/pcremote/app/MainActivity$Pc;
    return-void
.end method


# Adds the button under "Refresh status" on a PC's screen.
.method static addButton(Lcom/pcremote/app/MainActivity;Landroid/widget/LinearLayout;Lcom/pcremote/app/MainActivity$Pc;)V
    .locals 4
    const-string v0, "⚡  Turn on PC (Wake-on-LAN)"
    sget v1, Lcom/pcremote/app/MainActivity;->CARD:I
    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;
    move-result-object v0
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    const/16 v2, 0xa
    const/4 v3, 0x0
    invoke-virtual {p0, v1, v2, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    new-instance v1, Lcom/pcremote/app/WolClick;
    invoke-direct {v1, p0, p2}, Lcom/pcremote/app/WolClick;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method


.method public onClick(Landroid/view/View;)V
    .locals 2
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/pcremote/app/WolClick;->result:Ljava/lang/String;
    new-instance v0, Ljava/lang/Thread;
    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method


# First call (background thread): sends the packet, then runs again on the UI thread
# to show the result.
.method public run()V
    .locals 3
    iget-object v0, p0, Lcom/pcremote/app/WolClick;->result:Ljava/lang/String;
    if-eqz v0, :send
    iget-object v1, p0, Lcom/pcremote/app/WolClick;->act:Lcom/pcremote/app/MainActivity;
    invoke-virtual {v1, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V
    return-void

    :send
    :try_start
    iget-object v0, p0, Lcom/pcremote/app/WolClick;->pc:Lcom/pcremote/app/MainActivity$Pc;
    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;
    invoke-static {v0}, Lcom/pcremote/app/WolClick;->send(Lorg/json/JSONObject;)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    goto :show

    :failed
    move-exception v1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Couldn't send the wake signal: "
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0

    :show
    iput-object v0, p0, Lcom/pcremote/app/WolClick;->result:Ljava/lang/String;
    iget-object v1, p0, Lcom/pcremote/app/WolClick;->act:Lcom/pcremote/app/MainActivity;
    invoke-virtual {v1, p0}, Lcom/pcremote/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method


.method static send(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :no_info
    const-string v0, "wol"
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    if-eqz v0, :no_info

    # mac -> 12 hex digits
    const-string v1, "mac"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "[^0-9A-Fa-f]"
    const-string v3, ""
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v3
    const/16 v4, 0xc
    if-ne v3, v4, :no_info

    const-string v3, "broadcast"
    const-string v4, "255.255.255.255"
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    # mac bytes: v5 = byte[6]
    const/4 v4, 0x6
    new-array v5, v4, [B
    const/4 v6, 0x0
    :mac_loop
    if-ge v6, v4, :mac_done
    mul-int/lit8 v7, v6, 0x2
    add-int/lit8 v8, v7, 0x2
    invoke-virtual {v2, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v7
    const/16 v8, 0x10
    invoke-static {v7, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v7
    int-to-byte v7, v7
    aput-byte v7, v5, v6
    add-int/lit8 v6, v6, 0x1
    goto :mac_loop
    :mac_done

    # packet: 6 x 0xFF, then the MAC 16 times (102 bytes)
    const/16 v6, 0x66
    new-array v7, v6, [B
    const/4 v8, 0x0
    const/4 v9, -0x1
    :ff_loop
    if-ge v8, v4, :ff_done
    aput-byte v9, v7, v8
    add-int/lit8 v8, v8, 0x1
    goto :ff_loop
    :ff_done
    # v8 = position (6..101), copy mac[(pos - 6) % 6]
    :rep_loop
    if-ge v8, v6, :rep_done
    add-int/lit8 v9, v8, -0x6
    rem-int v9, v9, v4
    aget-byte v9, v5, v9
    aput-byte v9, v7, v8
    add-int/lit8 v8, v8, 0x1
    goto :rep_loop
    :rep_done

    # send to the PC's network broadcast and to 255.255.255.255, ports 9 and 7
    new-instance v8, Ljava/net/DatagramSocket;
    invoke-direct {v8}, Ljava/net/DatagramSocket;-><init>()V
    const/4 v9, 0x1
    invoke-virtual {v8, v9}, Ljava/net/DatagramSocket;->setBroadcast(Z)V
    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;
    move-result-object v9
    const/16 v10, 0x9
    invoke-static {v8, v7, v9, v10}, Lcom/pcremote/app/WolClick;->sendOne(Ljava/net/DatagramSocket;[BLjava/net/InetAddress;I)V
    const/4 v10, 0x7
    invoke-static {v8, v7, v9, v10}, Lcom/pcremote/app/WolClick;->sendOne(Ljava/net/DatagramSocket;[BLjava/net/InetAddress;I)V
    const-string v9, "255.255.255.255"
    invoke-static {v9}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;
    move-result-object v9
    const/16 v10, 0x9
    invoke-static {v8, v7, v9, v10}, Lcom/pcremote/app/WolClick;->sendOne(Ljava/net/DatagramSocket;[BLjava/net/InetAddress;I)V
    invoke-virtual {v8}, Ljava/net/DatagramSocket;->close()V

    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "⚡ Wake signal sent to "
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, ". The PC should turn on in a few seconds. (Your phone must be on the same Wi-Fi as the PC.)"
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0

    :no_info
    const-string v0, "This PC hasn't sent its wake details yet. Install PC Remote 4.3 or newer on it, and open this PC in the app once while it's on."
    return-object v0
.end method


# One send; ignores errors so the other addresses are still tried.
.method static sendOne(Ljava/net/DatagramSocket;[BLjava/net/InetAddress;I)V
    .locals 2
    :try_start
    new-instance v0, Ljava/net/DatagramPacket;
    array-length v1, p1
    invoke-direct {v0, p1, v1, p2, p3}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V
    invoke-virtual {p0, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end
    .catch Ljava/io/IOException; {:try_start .. :try_end} :ignore
    :ignore
    return-void
.end method
