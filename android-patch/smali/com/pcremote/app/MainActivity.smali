.class public Lcom/pcremote/app/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lcom/pcremote/app/Hub$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pcremote/app/MainActivity$Pc;,
        Lcom/pcremote/app/MainActivity$TextCallback;,
        Lcom/pcremote/app/MainActivity$TouchPad;,
        Lcom/pcremote/app/MainActivity$LiveTyping;,
        Lcom/pcremote/app/MainActivity$CipherCallback;
    }
.end annotation


# static fields
.field static final AMBER:I

.field static final BG:I

.field static final BLUE:I

.field static final CARD:I

.field static final CARD2:I

.field static final GREEN:I

.field static final GREY:I

.field static final MUTED:I

.field static final PRESENCE_GRACE_MS:J = 0x1770L

.field static final PURPLE:I

.field static final RED:I

.field static final TEXT:I

.field static final VOICE_REQUEST:I = 0x1


# instance fields
.field addCode:Landroid/widget/EditText;

.field addName:Landroid/widget/EditText;

.field connText:Landroid/widget/TextView;

.field connected:Z

.field connectedAt:J

.field current:Lcom/pcremote/app/MainActivity$Pc;

.field dot:Landroid/widget/TextView;

.field homeList:Landroid/widget/LinearLayout;

.field hub:Lcom/pcremote/app/Hub;

.field final pcs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/pcremote/app/MainActivity$Pc;",
            ">;"
        }
    .end annotation
.end field

.field prefs:Landroid/content/SharedPreferences;

.field replyText:Landroid/widget/TextView;

.field screen:Ljava/lang/String;

.field stateText:Landroid/widget/TextView;

.field statsText:Landroid/widget/TextView;

.field final stopHub:Ljava/lang/Runnable;

.field subText:Landroid/widget/TextView;

.field final tick:Ljava/lang/Runnable;

.field final ui:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 62
    const-string v0, "#101114"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->BG:I

    .line 63
    const-string v0, "#1C1D22"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->CARD:I

    .line 64
    const-string v0, "#2A2B31"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->CARD2:I

    .line 65
    const-string v0, "#ECEDEF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->TEXT:I

    .line 66
    const-string v0, "#9A9BA3"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->MUTED:I

    .line 67
    const-string v0, "#2FB57A"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->GREEN:I

    .line 68
    const-string v0, "#E5484D"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->RED:I

    .line 69
    const-string v0, "#D9962B"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->AMBER:I

    .line 70
    const-string v0, "#4C7DFF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->BLUE:I

    .line 71
    const-string v0, "#8B6CF0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->PURPLE:I

    .line 72
    const-string v0, "#5E6068"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/pcremote/app/MainActivity;->GREY:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 83
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    .line 88
    const-string v0, "home"

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    .line 95
    new-instance v0, Lcom/pcremote/app/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/pcremote/app/MainActivity$1;-><init>(Lcom/pcremote/app/MainActivity;)V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->tick:Ljava/lang/Runnable;

    .line 101
    new-instance v0, Lcom/pcremote/app/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/pcremote/app/MainActivity$2;-><init>(Lcom/pcremote/app/MainActivity;)V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->stopHub:Ljava/lang/Runnable;

    return-void
.end method

.method static agoText(J)Ljava/lang/String;
    .registers 8

    .prologue
    const-wide/32 v4, 0x15180

    const-wide/16 v2, 0xe10

    .line 1635
    const-wide/16 v0, 0x5a

    cmp-long v0, p0, v0

    if-gez v0, :cond_e

    const-string v0, "just now"

    .line 1638
    :goto_d
    return-object v0

    .line 1636
    :cond_e
    cmp-long v0, p0, v2

    if-gez v0, :cond_2a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v2, 0x3c

    div-long v2, p0, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " min ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 1637
    :cond_2a
    cmp-long v0, p0, v4

    if-gez v0, :cond_44

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-long v2, p0, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " h ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 1638
    :cond_44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-long v2, p0, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " days ago"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d
.end method

.method static cap(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 1254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static varargs copyWithout(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    .prologue
    .line 276
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 277
    array-length v2, p1

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v2, :cond_15

    aget-object v3, p1, v1

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_17

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_15
    move-object p0, v0

    .line 280
    :goto_16
    return-object p0

    .line 279
    :catch_17
    move-exception v0

    goto :goto_16
.end method

.method static duration(J)Ljava/lang/String;
    .registers 12

    .prologue
    const-wide/32 v2, 0x15180

    const-wide/16 v4, 0xe10

    .line 1630
    div-long v0, p0, v2

    rem-long v2, p0, v2

    div-long/2addr v2, v4

    rem-long v4, p0, v4

    const-wide/16 v6, 0x3c

    div-long/2addr v4, v6

    .line 1631
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v8, 0x0

    cmp-long v7, v0, v8

    if-lez v7, :cond_4a

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2d
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "h "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "m"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4a
    const-string v0, ""

    goto :goto_2d
.end method

.method static label(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 1249
    const-string v0, "type"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "Typing"

    .line 1251
    :goto_a
    return-object v0

    .line 1250
    :cond_b
    const-string v0, "unlock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "Unlocking"

    goto :goto_a

    .line 1251
    :cond_16
    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_23

    :cond_1e
    invoke-static {p0}, Lcom/pcremote/app/MainActivity;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/pcremote/app/MainActivity;->cap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a
.end method

.method static online(Lorg/json/JSONObject;)Z
    .registers 3

    .prologue
    .line 285
    if-eqz p0, :cond_12

    const-string v0, "type"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "online"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method


# virtual methods
.method askText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/pcremote/app/MainActivity$TextCallback;)V
    .registers 12

    .prologue
    const/16 v4, 0x14

    .line 1644
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1645
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1646
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1647
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1648
    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1649
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 1650
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1651
    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1652
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1653
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1654
    invoke-static {v2, p1}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1655
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/pcremote/app/MainActivity$50;

    invoke-direct {v2, p0, p5, v0}, Lcom/pcremote/app/MainActivity$50;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$TextCallback;Landroid/widget/EditText;)V

    .line 1656
    invoke-virtual {v1, p4, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    const/4 v3, 0x0

    .line 1659
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1660
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 1661
    new-instance v2, Lcom/pcremote/app/MainActivity$51;

    invoke-direct {v2, p0, v1, p5, v0}, Lcom/pcremote/app/MainActivity$51;-><init>(Lcom/pcremote/app/MainActivity;Landroid/app/AlertDialog;Lcom/pcremote/app/MainActivity$TextCallback;Landroid/widget/EditText;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1668
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 1669
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 1670
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1671
    return-void
.end method

.method askTypeText(Ljava/lang/String;Z)V
    .registers 9

    .prologue
    .line 1241
    const-string v2, ""

    if-eqz p2, :cond_15

    const-string v3, "What to search for"

    :goto_6
    if-eqz p2, :cond_18

    const-string v4, "Search"

    :goto_a
    new-instance v5, Lcom/pcremote/app/MainActivity$36;

    invoke-direct {v5, p0, p2}, Lcom/pcremote/app/MainActivity$36;-><init>(Lcom/pcremote/app/MainActivity;Z)V

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/pcremote/app/MainActivity;->askText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/pcremote/app/MainActivity$TextCallback;)V

    .line 1246
    return-void

    .line 1241
    :cond_15
    const-string v3, "Text to type"

    goto :goto_6

    :cond_18
    const-string v4, "Type"

    goto :goto_a
.end method

.method backButton()Landroid/widget/TextView;
    .registers 6

    .prologue
    const/4 v3, 0x4

    const/4 v4, 0x0

    .line 1780
    const-string v0, "\u2039"

    const/16 v1, 0x22

    sget v2, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {p0, v0, v1, v2, v4}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1781
    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1782
    new-instance v1, Lcom/pcremote/app/MainActivity$53;

    invoke-direct {v1, p0}, Lcom/pcremote/app/MainActivity$53;-><init>(Lcom/pcremote/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1785
    return-object v0
.end method

.method bigBarButton(Ljava/lang/String;I)Landroid/widget/Button;
    .registers 5

    .prologue
    .line 803
    invoke-virtual {p0, p1, p2}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v1

    .line 804
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->wide()Z

    move-result v0

    if-eqz v0, :cond_19

    const/high16 v0, 0x41800000    # 16.0f

    :goto_c
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 805
    const/16 v0, 0x38

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setMinHeight(I)V

    .line 806
    return-object v1

    .line 804
    :cond_19
    const/high16 v0, 0x41600000    # 14.0f

    goto :goto_c
.end method

.method btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;
    .registers 6

    .prologue
    .line 1772
    invoke-virtual {p0, p1, p2}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v0

    .line 1773
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 1774
    const/16 v1, 0x34

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 1775
    if-eqz p3, :cond_17

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1776
    :cond_17
    return-object v0
.end method

.method button(Ljava/lang/String;I)Landroid/widget/Button;
    .registers 8

    .prologue
    const/4 v3, 0x6

    const/16 v4, 0xe

    .line 1757
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 1758
    invoke-static {v0, p1}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 1759
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1760
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 1761
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 1762
    invoke-static {}, Lcom/pcremote/app/Style;->medium()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1763
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, p2, v1}, Lcom/pcremote/app/MainActivity;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-static {v1}, Lcom/pcremote/app/Style;->background(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1764
    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1765
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 1766
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    .line 1767
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1768
    return-object v0
.end method

.method byCode(Ljava/lang/String;)Lcom/pcremote/app/MainActivity$Pc;
    .registers 5

    .prologue
    .line 233
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    iget-object v2, v0, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 234
    :goto_1a
    return-object v0

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method centered(Landroid/view/View;I)Landroid/view/View;
    .registers 8

    .prologue
    .line 383
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 384
    sget v1, Lcom/pcremote/app/MainActivity;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 385
    invoke-virtual {p0, p2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 386
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x1

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    return-object v0
.end method

.method cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;
    .registers 4

    .prologue
    .line 1335
    new-instance v0, Lcom/pcremote/app/MainActivity$40;

    invoke-direct {v0, p0, p1, p2}, Lcom/pcremote/app/MainActivity$40;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method codes()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 187
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 188
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 189
    :cond_1d
    return-object v1
.end method

.method column()Landroid/widget/LinearLayout;
    .registers 3

    .prologue
    .line 1698
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1699
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1700
    return-object v0
.end method

.method compute(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 10

    .prologue
    .line 290
    iget-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    .line 291
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 292
    iget-boolean v1, p0, Lcom/pcremote/app/MainActivity;->connected:Z

    if-nez v1, :cond_25

    .line 293
    sget v0, Lcom/pcremote/app/MainActivity;->GREY:I

    iput v0, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 294
    const-string v0, "Connecting\u2026"

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    .line 295
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    invoke-virtual {v0}, Lcom/pcremote/app/Hub;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, ""

    :goto_1f
    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    .line 333
    :goto_21
    return-void

    .line 295
    :cond_22
    const-string v0, "Waiting for internet"

    goto :goto_1f

    .line 298
    :cond_25
    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->agent:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/pcremote/app/MainActivity;->online(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_cd

    .line 299
    if-eqz v0, :cond_5f

    const-string v1, "locked"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5f

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "off"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5f

    .line 300
    sget v0, Lcom/pcremote/app/MainActivity;->AMBER:I

    iput v0, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 301
    const-string v0, "Locked"

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    .line 302
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->isSetUp(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5c

    const-string v0, "Tap Unlock and use your fingerprint"

    .line 303
    :goto_59
    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto :goto_21

    :cond_5c
    const-string v0, "Set up fingerprint unlock in the \u22ee menu"

    goto :goto_59

    .line 304
    :cond_5f
    if-eqz v0, :cond_8d

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "off"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8d

    const-string v1, "time"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x78

    cmp-long v1, v2, v4

    if-gez v1, :cond_8d

    .line 305
    sget v1, Lcom/pcremote/app/MainActivity;->AMBER:I

    iput v1, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 306
    const-string v1, "note"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    .line 307
    const-string v0, "Tap Cancel to stop it"

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto :goto_21

    .line 309
    :cond_8d
    sget v1, Lcom/pcremote/app/MainActivity;->GREEN:I

    iput v1, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 310
    const-string v1, "Online"

    iput-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    .line 311
    if-eqz v0, :cond_ca

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CPU "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "cpu"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "% \u00b7 RAM "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ram"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c6
    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto/16 :goto_21

    :cond_ca
    const-string v0, ""

    goto :goto_c6

    .line 313
    :cond_cd
    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->service:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/pcremote/app/MainActivity;->online(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_f0

    .line 314
    sget v0, Lcom/pcremote/app/MainActivity;->GREEN:I

    iput v0, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 315
    const-string v0, "Online \u00b7 at sign-in screen"

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    .line 316
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->isSetUp(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ed

    const-string v0, "Tap Unlock to sign in"

    :goto_e9
    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto/16 :goto_21

    :cond_ed
    const-string v0, "Power & status work"

    goto :goto_e9

    .line 317
    :cond_f0
    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->agent:Lorg/json/JSONObject;

    if-nez v1, :cond_105

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->service:Lorg/json/JSONObject;

    if-nez v1, :cond_105

    .line 318
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/pcremote/app/MainActivity;->connectedAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1770

    cmp-long v1, v4, v6

    if-lez v1, :cond_179

    .line 319
    :cond_105
    sget v1, Lcom/pcremote/app/MainActivity;->RED:I

    iput v1, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 320
    const-string v1, "Offline"

    iput-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    .line 321
    if-nez v0, :cond_115

    .line 322
    const-string v0, "Not seen yet. Is PCRemote.exe running?"

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto/16 :goto_21

    .line 323
    :cond_115
    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "off"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_157

    .line 324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "note"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, " in 30 s"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "time"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Lcom/pcremote/app/MainActivity;->agoText(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto/16 :goto_21

    .line 326
    :cond_157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Last seen "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "time"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Lcom/pcremote/app/MainActivity;->agoText(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto/16 :goto_21

    .line 329
    :cond_179
    sget v0, Lcom/pcremote/app/MainActivity;->GREY:I

    iput v0, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    .line 330
    const-string v0, "Checking\u2026"

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    .line 331
    const-string v0, ""

    iput-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    goto/16 :goto_21
.end method

.method confirmCmd(Ljava/lang/String;)Landroid/view/View$OnClickListener;
    .registers 3

    .prologue
    .line 1341
    new-instance v0, Lcom/pcremote/app/MainActivity$41;

    invoke-direct {v0, p0, p1}, Lcom/pcremote/app/MainActivity$41;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;)V

    return-object v0
.end method

.method confirmDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 8

    .prologue
    .line 1674
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1675
    invoke-static {v0, p1}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1676
    invoke-static {v0, p2}, Lcom/pcremote/app/Style;->setMessage(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/pcremote/app/MainActivity$52;

    invoke-direct {v1, p0, p4}, Lcom/pcremote/app/MainActivity$52;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/Runnable;)V

    .line 1677
    invoke-virtual {v0, p3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "No"

    const/4 v2, 0x0

    .line 1680
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1681
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1682
    return-void
.end method

.method confirmPower(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1347
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    .line 1348
    :goto_8
    const-string v1, "shutdown"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Shut down "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1352
    :goto_29
    const-string v1, "shutdown"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    const-string v1, "restart"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_cb

    .line 1353
    :cond_39
    const-string v1, "It happens in 30 seconds. You can still press Cancel."

    .line 1355
    :goto_3b
    const-string v2, "Yes"

    new-instance v3, Lcom/pcremote/app/MainActivity$42;

    invoke-direct {v3, p0, p1}, Lcom/pcremote/app/MainActivity$42;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/pcremote/app/MainActivity;->confirmDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1358
    return-void

    .line 1347
    :cond_46
    const-string v0, "the PC"

    goto :goto_8

    .line 1349
    :cond_49
    const-string v1, "restart"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Restart "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_29

    .line 1350
    :cond_6b
    const-string v1, "logoff"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sign out on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_29

    .line 1351
    :cond_8d
    const-string v1, "hibernate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hibernate "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_29

    :cond_b0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Put "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " to sleep?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_29

    .line 1354
    :cond_cb
    const-string v1, "logoff"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    const-string v1, "Open programs will be closed."

    goto/16 :goto_3b

    :cond_d7
    const-string v1, "It won\'t respond until it wakes up."

    goto/16 :goto_3b
.end method

.method dp(I)I
    .registers 4

    .prologue
    .line 1688
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method fingerprint(Ljava/lang/String;Ljava/lang/String;Ljavax/crypto/Cipher;Lcom/pcremote/app/MainActivity$CipherCallback;)V
    .registers 9

    .prologue
    .line 1372
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_c

    .line 1373
    const-string v0, "Fingerprint unlock needs Android 9 or newer."

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1382
    :goto_b
    return-void

    .line 1377
    :cond_c
    :try_start_c
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/pcremote/app/MainActivity;->showFingerprintPrompt(Ljava/lang/String;Ljava/lang/String;Ljavax/crypto/Cipher;Lcom/pcremote/app/MainActivity$CipherCallback;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_b

    .line 1378
    :catch_10
    move-exception v0

    .line 1379
    const-string v1, "Fingerprint not available"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t show the fingerprint prompt: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n\nMake sure a fingerprint is set up in the phone\'s Settings."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b
.end method

.method fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 7

    .prologue
    .line 1002
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-virtual {v0, v1, p2, p3, p4}, Lcom/pcremote/app/Hub;->fire(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 1003
    return-void
.end method

.method gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    .prologue
    .line 1809
    invoke-virtual {p0, p2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1810
    invoke-virtual {p0, p3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1811
    return-object p1
.end method

.method varargs grid(I[Landroid/widget/Button;)Landroid/widget/LinearLayout;
    .registers 12

    .prologue
    const/16 v3, 0x8

    const/4 v1, 0x0

    .line 1789
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    move v0, v1

    .line 1790
    :goto_8
    array-length v2, p2

    if-ge v0, v2, :cond_4d

    .line 1791
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move v2, v1

    .line 1792
    :goto_11
    if-ge v2, p1, :cond_3b

    .line 1793
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1794
    if-lez v2, :cond_23

    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1795
    :cond_23
    add-int v7, v0, v2

    array-length v8, p2

    if-ge v7, v8, :cond_32

    add-int v7, v0, v2

    aget-object v7, p2, v7

    invoke-virtual {v5, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1792
    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 1796
    :cond_32
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2f

    .line 1798
    :cond_3b
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    if-nez v0, :cond_4b

    move v2, v1

    :goto_42
    invoke-virtual {p0, v6, v2, v1}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1790
    add-int/2addr v0, p1

    goto :goto_8

    :cond_4b
    move v2, v3

    .line 1798
    goto :goto_42

    .line 1800
    :cond_4d
    return-object v4
.end method

.method handleReply(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 9

    .prologue
    const/4 v2, 0x1

    .line 1213
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-ne p1, v0, :cond_40

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "pc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    move v0, v2

    .line 1214
    :goto_10
    if-nez p3, :cond_5e

    .line 1215
    if-nez v0, :cond_34

    const-string v1, "unlock"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " didn\'t answer."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1216
    :cond_34
    if-eqz v0, :cond_3f

    .line 1217
    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity;->connected:Z

    if-nez v0, :cond_42

    const-string v0, "No connection to the internet relay right now. Retrying\u2026"

    :goto_3c
    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showReply(Ljava/lang/String;)V

    .line 1237
    :cond_3f
    :goto_3f
    return-void

    .line 1213
    :cond_40
    const/4 v0, 0x0

    goto :goto_10

    .line 1218
    :cond_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " didn\'t answer. It may be off, asleep or offline."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3c

    .line 1222
    :cond_5e
    const-string v1, "note"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1223
    const-string v3, "type"

    invoke-virtual {p3, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1224
    const-string v4, "screenshot"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_81

    .line 1225
    const-string v0, "Screenshot received"

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showReply(Ljava/lang/String;)V

    .line 1226
    const-string v0, "image"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showScreenshot(Ljava/lang/String;)V

    goto :goto_3f

    .line 1227
    :cond_81
    const-string v4, "apps"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_cc

    .line 1228
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ad
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Open apps"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showReply(Ljava/lang/String;)V

    .line 1229
    const-string v0, "windows"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showWindows(Lorg/json/JSONArray;)V

    goto/16 :goto_3f

    .line 1228
    :cond_c9
    const-string v0, ""

    goto :goto_ad

    .line 1231
    :cond_cc
    if-eqz v0, :cond_116

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u26a0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e3

    const-string v0, "\ud83d\udd13"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_110

    :cond_e3
    const-string v0, ""

    :goto_e5
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_113

    move-object v0, v1

    :goto_f0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showReply(Ljava/lang/String;)V

    .line 1233
    :cond_fb
    :goto_fb
    const-string v0, "focus"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1234
    const-string v1, "youtube"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13b

    const-string v0, "Search YouTube"

    invoke-virtual {p0, v0, v2}, Lcom/pcremote/app/MainActivity;->askTypeText(Ljava/lang/String;Z)V

    goto/16 :goto_3f

    .line 1231
    :cond_110
    const-string v0, ""

    goto :goto_e5

    :cond_113
    const-string v0, "Done"

    goto :goto_f0

    .line 1232
    :cond_116
    const-string v0, "unlock"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fb

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_fb

    .line 1235
    :cond_13b
    const-string v1, "browser"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    const-string v0, "Search Google or type a web address"

    invoke-virtual {p0, v0, v2}, Lcom/pcremote/app/MainActivity;->askTypeText(Ljava/lang/String;Z)V

    goto/16 :goto_3f
.end method

.method heightDp()I
    .registers 2

    .prologue
    .line 364
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    return v0
.end method

.method hideKeyboard(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 1693
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1694
    if-eqz v0, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1695
    :cond_12
    return-void
.end method

.method input(Ljava/lang/String;Z)Landroid/widget/EditText;
    .registers 9

    .prologue
    const/4 v5, 0x1

    const/16 v4, 0xe

    .line 1728
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1729
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1730
    sget v1, Lcom/pcremote/app/MainActivity;->GREY:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1731
    sget v1, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1732
    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1733
    sget v1, Lcom/pcremote/app/MainActivity;->CARD:I

    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/pcremote/app/MainActivity;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1734
    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1735
    if-eqz p2, :cond_69

    .line 1736
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1737
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1, v5}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1738
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setGravity(I)V

    .line 1739
    const v1, 0x81001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1741
    const/4 v1, 0x2

    new-array v1, v1, [Landroid/text/InputFilter;

    const/4 v2, 0x0

    new-instance v3, Landroid/text/InputFilter$AllCaps;

    invoke-direct {v3}, Landroid/text/InputFilter$AllCaps;-><init>()V

    aput-object v3, v1, v2

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/16 v3, 0x10

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 1746
    :goto_68
    return-object v0

    .line 1743
    :cond_69
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1744
    const/16 v1, 0x4001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_68
.end method

.method installCrashCatcher()V
    .registers 3

    .prologue
    .line 131
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 132
    new-instance v1, Lcom/pcremote/app/MainActivity$3;

    invoke-direct {v1, p0, v0}, Lcom/pcremote/app/MainActivity$3;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 144
    return-void
.end method

.method kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;
    .registers 4

    .prologue
    .line 1047
    new-instance v0, Lcom/pcremote/app/MainActivity$34;

    invoke-direct {v0, p0, p1, p2}, Lcom/pcremote/app/MainActivity$34;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)V

    return-object v0
.end method

.method landscape()Z
    .registers 3

    .prologue
    .line 369
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->widthDp()I

    move-result v0

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->heightDp()I

    move-result v1

    if-le v0, v1, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method loadPcs()V
    .registers 7

    .prologue
    .line 193
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 195
    :try_start_5
    new-instance v1, Lorg/json/JSONArray;

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "pcs"

    const-string v3, "[]"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 196
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_47

    .line 197
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 198
    new-instance v3, Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {v3}, Lcom/pcremote/app/MainActivity$Pc;-><init>()V

    .line 199
    const-string v4, "name"

    const-string v5, "My PC"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    .line 200
    const-string v4, "code"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    .line 201
    const-string v4, "last"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v3, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    .line 202
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_43} :catch_46

    .line 196
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 204
    :catch_46
    move-exception v0

    .line 205
    :cond_47
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "code"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 206
    if-eqz v0, :cond_6a

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 207
    new-instance v1, Lcom/pcremote/app/MainActivity$Pc;

    invoke-direct {v1}, Lcom/pcremote/app/MainActivity$Pc;-><init>()V

    .line 208
    const-string v2, "My PC"

    iput-object v2, v1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    .line 209
    iput-object v0, v1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    .line 210
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    :cond_6a
    if-eqz v0, :cond_84

    .line 213
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "code"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 214
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->savePcs()V

    .line 216
    :cond_84
    return-void
.end method

.method matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .prologue
    .line 1804
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method message(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1685
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-static {v0, p1}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/pcremote/app/Style;->setMessage(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1686
    return-void
.end method

.method mouseClick(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;
    .registers 4

    .prologue
    .line 1041
    new-instance v0, Lcom/pcremote/app/MainActivity$33;

    invoke-direct {v0, p0, p1, p2}, Lcom/pcremote/app/MainActivity$33;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)V

    return-object v0
.end method

.method needsUnlock(Lcom/pcremote/app/MainActivity$Pc;)Z
    .registers 4

    .prologue
    .line 1364
    iget-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->agent:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/pcremote/app/MainActivity;->online(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    if-eqz v0, :cond_16

    iget-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    const-string v1, "locked"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    :cond_16
    iget-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->agent:Lorg/json/JSONObject;

    .line 1365
    invoke-static {v0}, Lcom/pcremote/app/MainActivity;->online(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p1, Lcom/pcremote/app/MainActivity$Pc;->service:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/pcremote/app/MainActivity;->online(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_28

    :cond_26
    const/4 v0, 0x1

    .line 1364
    :goto_27
    return v0

    .line 1365
    :cond_28
    const/4 v0, 0x0

    goto :goto_27
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 8

    .prologue
    .line 1605
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1606
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    const/4 v0, -0x1

    if-ne p2, v0, :cond_b

    if-nez p3, :cond_c

    .line 1617
    :cond_b
    :goto_b
    return-void

    .line 1607
    :cond_c
    const-string v0, "android.speech.extra.RESULTS"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 1608
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 1609
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1610
    invoke-static {v0}, Lcom/pcremote/app/Commands;->parse(Ljava/lang/String;)Lcom/pcremote/app/Commands$Cmd;

    move-result-object v3

    if-eqz v3, :cond_1e

    .line 1611
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u201c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u201d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1612
    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->runPhrase(Ljava/lang/String;)Z

    goto :goto_b

    .line 1616
    :cond_50
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->runPhrase(Ljava/lang/String;)Z

    goto :goto_b
.end method

.method public onBackPressed()V
    .registers 3

    .prologue
    .line 181
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "mouse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showPc(Lcom/pcremote/app/MainActivity$Pc;)V

    .line 184
    :goto_13
    return-void

    .line 182
    :cond_14
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->showHome()V

    goto :goto_13

    .line 183
    :cond_2a
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_13
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    .prologue
    .line 373
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 375
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->showHome()V

    .line 379
    :cond_10
    :goto_10
    return-void

    .line 376
    :cond_11
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "add"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->showAdd()V

    goto :goto_10

    .line 377
    :cond_1f
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "pc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showPc(Lcom/pcremote/app/MainActivity$Pc;)V

    goto :goto_10

    .line 378
    :cond_33
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "mouse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showMouse(Lcom/pcremote/app/MainActivity$Pc;)V

    goto :goto_10
.end method

.method public onConnection(ZLjava/lang/String;)V
    .registers 5

    .prologue
    .line 259
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/pcremote/app/MainActivity$5;

    invoke-direct {v1, p0, p1}, Lcom/pcremote/app/MainActivity$5;-><init>(Lcom/pcremote/app/MainActivity;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 272
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    .line 110
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 111
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lcom/pcremote/app/MainActivity;->BG:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 112
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lcom/pcremote/app/MainActivity;->BG:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 113
    const-string v0, "pcremote"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 114
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->installCrashCatcher()V

    .line 115
    new-instance v0, Lcom/pcremote/app/Hub;

    invoke-direct {v0, p0}, Lcom/pcremote/app/Hub;-><init>(Lcom/pcremote/app/Hub$Listener;)V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    .line 116
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->loadPcs()V

    .line 117
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7c

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->showAdd()V

    .line 118
    :goto_37
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last_crash"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 119
    if-eqz v0, :cond_7b

    .line 120
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_crash"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "PC Remote crashed last time"

    .line 122
    invoke-static {v1, v2}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Sorry! Please send a screenshot of this to get it fixed:\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-static {v1, v0}, Lcom/pcremote/app/Style;->setMessage(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    .line 124
    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 127
    :cond_7b
    return-void

    .line 117
    :cond_7c
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->showHome()V

    goto :goto_37
.end method

.method protected onDestroy()V
    .registers 2

    .prologue
    .line 175
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 176
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    invoke-virtual {v0}, Lcom/pcremote/app/Hub;->stop()V

    .line 177
    return-void
.end method

.method protected onPause()V
    .registers 5

    .prologue
    .line 166
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 167
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 169
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->stopHub:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 170
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 171
    return-void
.end method

.method protected onResume()V
    .registers 3

    .prologue
    .line 156
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 157
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->stopHub:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 158
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->codes()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/pcremote/app/Hub;->setCodes(Ljava/util/List;)V

    .line 159
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    invoke-virtual {v0}, Lcom/pcremote/app/Hub;->start()V

    .line 160
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 161
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 162
    return-void
.end method

.method public onUpdate(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 6

    .prologue
    .line 241
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/pcremote/app/MainActivity$4;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/pcremote/app/MainActivity$4;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 256
    return-void
.end method

.method pcMenu(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 7

    .prologue
    .line 477
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    .line 478
    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v0, 0x4

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "Rename"

    aput-object v3, v2, v0

    const/4 v0, 0x1

    const-string v3, "Show code"

    aput-object v3, v2, v0

    const/4 v3, 0x2

    .line 480
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v4, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/pcremote/app/Vault;->isSetUp(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_39

    const-string v0, "Fingerprint unlock: change or remove"

    :goto_25
    aput-object v0, v2, v3

    const/4 v0, 0x3

    const-string v3, "Remove"

    aput-object v3, v2, v0

    new-instance v0, Lcom/pcremote/app/MainActivity$10;

    invoke-direct {v0, p0, p1}, Lcom/pcremote/app/MainActivity$10;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    .line 479
    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 496
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 497
    return-void

    .line 480
    :cond_39
    const-string v0, "Set up fingerprint unlock"

    goto :goto_25
.end method

.method pcRow(Lcom/pcremote/app/MainActivity$Pc;)Landroid/view/View;
    .registers 12

    .prologue
    const/4 v9, -0x2

    const/16 v8, 0xe

    const/16 v7, 0x8

    const/16 v4, 0x12

    const/4 v6, 0x0

    .line 434
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 435
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 436
    sget v1, Lcom/pcremote/app/MainActivity;->CARD:I

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/pcremote/app/MainActivity;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 437
    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 438
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 439
    const/16 v1, 0x54

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 441
    const-string v1, "\u25cf"

    const/16 v2, 0x1a

    iget v3, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    const/4 v4, 0x1

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 442
    const-string v2, "dot"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 443
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 445
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 446
    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 447
    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    const/16 v3, 0x13

    sget v4, Lcom/pcremote/app/MainActivity;->TEXT:I

    const/4 v5, 0x1

    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    const-string v2, ""

    sget v3, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {p0, v2, v8, v3, v6}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 449
    const-string v3, "state"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 450
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 451
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 452
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 453
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 454
    const-string v1, "Unlock"

    sget v2, Lcom/pcremote/app/MainActivity;->AMBER:I

    invoke-virtual {p0, v1, v2}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v1

    .line 455
    const-string v2, "unlock"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 456
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 457
    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/Button;->setPadding(IIII)V

    .line 458
    invoke-virtual {v1, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 459
    new-instance v2, Lcom/pcremote/app/MainActivity$7;

    invoke-direct {v2, p0, p1}, Lcom/pcremote/app/MainActivity$7;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 462
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 463
    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 464
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    const-string v1, "\u203a"

    const/16 v2, 0x1c

    sget v3, Lcom/pcremote/app/MainActivity;->GREY:I

    invoke-virtual {p0, v1, v2, v3, v6}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 467
    new-instance v1, Lcom/pcremote/app/MainActivity$8;

    invoke-direct {v1, p0, p1}, Lcom/pcremote/app/MainActivity$8;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 470
    new-instance v1, Lcom/pcremote/app/MainActivity$9;

    invoke-direct {v1, p0, p1}, Lcom/pcremote/app/MainActivity$9;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 473
    return-object v0
.end method

.method powerMenu()V
    .registers 10

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 810
    const/16 v0, 0x8

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "unlock"

    aput-object v0, v1, v4

    const-string v0, "shutdown"

    aput-object v0, v1, v5

    const-string v0, "restart"

    aput-object v0, v1, v6

    const-string v0, "sleep"

    aput-object v0, v1, v7

    const-string v0, "hibernate"

    aput-object v0, v1, v8

    const/4 v0, 0x5

    const-string v2, "lock"

    aput-object v2, v1, v0

    const/4 v0, 0x6

    const-string v2, "logoff"

    aput-object v2, v1, v0

    const/4 v0, 0x7

    const-string v2, "cancel"

    aput-object v2, v1, v0

    .line 811
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 812
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-eqz v0, :cond_71

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    :goto_39
    invoke-static {v2, v0}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "Unlock with fingerprint"

    aput-object v3, v2, v4

    const-string v3, "Shut down"

    aput-object v3, v2, v5

    const-string v3, "Restart"

    aput-object v3, v2, v6

    const-string v3, "Sleep"

    aput-object v3, v2, v7

    const-string v3, "Hibernate"

    aput-object v3, v2, v8

    const/4 v3, 0x5

    const-string v4, "Lock"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "Sign out"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "Cancel shutdown/restart"

    aput-object v4, v2, v3

    new-instance v3, Lcom/pcremote/app/MainActivity$27;

    invoke-direct {v3, p0, v1}, Lcom/pcremote/app/MainActivity$27;-><init>(Lcom/pcremote/app/MainActivity;[Ljava/lang/String;)V

    .line 813
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 821
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 822
    return-void

    .line 812
    :cond_71
    const-string v0, "Power"

    goto :goto_39
.end method

.method refreshViews()V
    .registers 8

    .prologue
    .line 336
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->compute(Lcom/pcremote/app/MainActivity$Pc;)V

    goto :goto_6

    .line 337
    :cond_16
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a7

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->homeList:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_a7

    .line 338
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2a
    :goto_2a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    .line 339
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->homeList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    .line 340
    if-eqz v4, :cond_2a

    .line 341
    const-string v1, "dot"

    invoke-virtual {v4, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget v2, v0, Lcom/pcremote/app/MainActivity$Pc;->color:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 342
    const-string v1, "state"

    invoke-virtual {v4, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 343
    iget-object v2, v0, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_a1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " \u00b7 "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, v0, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_7b
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 342
    invoke-static {v1, v2}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 344
    const-string v1, "unlock"

    invoke-virtual {v4, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 345
    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->needsUnlock(Lcom/pcremote/app/MainActivity$Pc;)Z

    move-result v2

    if-eqz v2, :cond_a4

    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/pcremote/app/Vault;->isSetUp(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a4

    const/4 v0, 0x0

    .line 344
    :goto_9d
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2a

    .line 343
    :cond_a1
    const-string v2, ""

    goto :goto_7b

    .line 345
    :cond_a4
    const/16 v0, 0x8

    goto :goto_9d

    .line 348
    :cond_a7
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "pc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bb

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "mouse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f1

    :cond_bb
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-eqz v0, :cond_f1

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    if-eqz v0, :cond_f1

    .line 349
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    iget v1, v1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 350
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->state:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 351
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->subText:Landroid/widget/TextView;

    if-eqz v0, :cond_e2

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->subText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v1, v1, Lcom/pcremote/app/MainActivity$Pc;->sub:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 352
    :cond_e2
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    if-eqz v0, :cond_f1

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->statsFor(Lcom/pcremote/app/MainActivity$Pc;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 354
    :cond_f1
    return-void
.end method

.method rename(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 8

    .prologue
    .line 500
    const-string v1, "Rename PC"

    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    const-string v3, "Name"

    const-string v4, "Save"

    new-instance v5, Lcom/pcremote/app/MainActivity$11;

    invoke-direct {v5, p0, p1}, Lcom/pcremote/app/MainActivity$11;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/pcremote/app/MainActivity;->askText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/pcremote/app/MainActivity$TextCallback;)V

    .line 508
    return-void
.end method

.method rounded(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .prologue
    .line 1750
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1751
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1752
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1753
    return-object v0
.end method

.method runPhrase(Ljava/lang/String;)Z
    .registers 5

    .prologue
    .line 1579
    invoke-static {p1}, Lcom/pcremote/app/Commands;->parse(Ljava/lang/String;)Lcom/pcremote/app/Commands$Cmd;

    move-result-object v0

    .line 1580
    if-nez v0, :cond_24

    .line 1581
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Didn\'t understand \u201c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u201d. Tap \u201cWhat can I say?\u201d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showReply(Ljava/lang/String;)V

    .line 1582
    const/4 v0, 0x0

    .line 1587
    :goto_23
    return v0

    .line 1584
    :cond_24
    iget-object v1, v0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    const-string v2, "unlock"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->startUnlock(Lcom/pcremote/app/MainActivity$Pc;)V

    .line 1587
    :goto_33
    const/4 v0, 0x1

    goto :goto_23

    .line 1585
    :cond_35
    invoke-virtual {v0}, Lcom/pcremote/app/Commands$Cmd;->needsConfirm()Z

    move-result v1

    if-eqz v1, :cond_41

    iget-object v0, v0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->confirmPower(Ljava/lang/String;)V

    goto :goto_33

    .line 1586
    :cond_41
    iget-object v1, v0, Lcom/pcremote/app/Commands$Cmd;->cmd:Ljava/lang/String;

    iget-object v0, v0, Lcom/pcremote/app/Commands$Cmd;->arg:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Lcom/pcremote/app/MainActivity;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33
.end method

.method savePcs()V
    .registers 7

    .prologue
    .line 219
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 221
    :try_start_5
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    .line 222
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 223
    const-string v4, "name"

    iget-object v5, v0, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 224
    const-string v4, "code"

    iget-object v5, v0, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 225
    iget-object v4, v0, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    if-eqz v4, :cond_35

    const-string v4, "last"

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 226
    :cond_35
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_38} :catch_39

    goto :goto_b

    .line 228
    :catch_39
    move-exception v0

    .line 229
    :cond_3a
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "pcs"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 230
    return-void
.end method

.method scroll(Landroid/view/View;)Landroid/view/View;
    .registers 4

    .prologue
    .line 1704
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1705
    sget v1, Lcom/pcremote/app/MainActivity;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 1706
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1707
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1708
    return-object v0
.end method

.method section(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 7

    .prologue
    .line 1721
    move-object v0, p1

    const/16 v1, 0xe

    sget v2, Lcom/pcremote/app/MainActivity;->MUTED:I

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1722

    .line 1723
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x18

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1724
    return-object v0
.end method

.method send(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1197
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v0, p1, p2}, Lcom/pcremote/app/MainActivity;->sendTo(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;)V

    .line 1198
    return-void
.end method

.method sendTo(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .prologue
    .line 1201
    if-nez p1, :cond_3

    .line 1210
    :goto_2
    return-void

    .line 1202
    :cond_3
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-ne p1, v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2, p3}, Lcom/pcremote/app/MainActivity;->label(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->showReply(Ljava/lang/String;)V

    .line 1203
    :cond_27
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->hub:Lcom/pcremote/app/Hub;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {p2}, Lcom/pcremote/app/Hub;->timeoutFor(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Lcom/pcremote/app/MainActivity$35;

    invoke-direct {v5, p0, p1, p2}, Lcom/pcremote/app/MainActivity$35;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)V

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/pcremote/app/Hub;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/pcremote/app/Hub$ReplyCallback;)V

    goto :goto_2
.end method

.method setupUnlock(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 10

    .prologue
    const/4 v7, 0x0

    const/16 v5, 0x16

    const/4 v6, 0x0

    .line 1528
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1529
    const-string v1, "PIN or password"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1530
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1531
    const/16 v1, 0x81

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1532
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Type the PIN or password you use on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'s lock screen (whichever box it shows first).\n\nIt\'s encrypted with a key in your phone\'s secure hardware that only works after your fingerprint. It\'s only ever sent to this PC, end-to-end encrypted.\n\nThe PC must have PC Remote\'s full setup (you clicked Yes)."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    sget v3, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {p0, v1, v2, v3, v6}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1536
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1537
    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1538
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1539
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/16 v3, 0xc

    invoke-virtual {p0, v1, v3, v6}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1540
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Fingerprint unlock"

    .line 1541
    invoke-static {v1, v3}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1542
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Save with fingerprint"

    .line 1543
    invoke-virtual {v1, v2, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    .line 1544
    invoke-virtual {v1, v2, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1545
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 1546
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 1547
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/pcremote/app/MainActivity$49;

    invoke-direct {v3, p0, v0, p1, v1}, Lcom/pcremote/app/MainActivity$49;-><init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;Lcom/pcremote/app/MainActivity$Pc;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1573
    return-void
.end method

.method showAdd()V
    .registers 12

    .prologue
    const/16 v10, 0x14

    const/16 v9, 0xc

    const/4 v8, 0x1

    const/16 v6, 0x18

    const/4 v7, 0x0

    .line 516
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->addName:Landroid/widget/EditText;

    if-eqz v0, :cond_f3

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "add"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f3

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->addName:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 517
    :goto_20
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->addCode:Landroid/widget/EditText;

    if-eqz v1, :cond_f7

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v2, "add"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f7

    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->addCode:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    .line 518
    :goto_38
    const-string v2, "add"

    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    .line 519
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    .line 520
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    .line 521
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 522
    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v4, 0x20

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 523
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6a

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->backButton()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 524
    :cond_6a
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_fb

    const-string v2, "Welcome to PC Remote"

    :goto_74
    const/16 v4, 0x1c

    sget v5, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {p0, v2, v4, v5, v8}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 525
    const-string v2, "1. On the PC, open PCRemote.exe.\n2. It shows a code like  K7P2-9XQM-3RTA.\n3. Type the code below."

    const/16 v4, 0x10

    sget v5, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {p0, v2, v4, v5, v7}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 529
    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v10}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v7, v4, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 530
    const/4 v4, 0x4

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 531
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 533
    const-string v2, "Name (optional), e.g. Gaming PC"

    invoke-virtual {p0, v2, v7}, Lcom/pcremote/app/MainActivity;->input(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v2

    .line 534
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 535
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    const-string v0, "XXXX-XXXX-XXXX"

    invoke-virtual {p0, v0, v8}, Lcom/pcremote/app/MainActivity;->input(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 537
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 538
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v1, v9, v7}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->addName:Landroid/widget/EditText;

    .line 540
    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->addCode:Landroid/widget/EditText;

    .line 542
    const-string v1, "Add PC"

    sget v4, Lcom/pcremote/app/MainActivity;->BLUE:I

    invoke-virtual {p0, v1, v4}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v1

    .line 543
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p0, v4, v10, v7}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    new-instance v4, Lcom/pcremote/app/MainActivity$12;

    invoke-direct {v4, p0, v0, v2, v1}, Lcom/pcremote/app/MainActivity$12;-><init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 579
    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x230

    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->centered(Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->setContentView(Landroid/view/View;)V

    .line 580
    return-void

    .line 516
    :cond_f3
    const-string v0, ""

    goto/16 :goto_20

    .line 517
    :cond_f7
    const-string v1, ""

    goto/16 :goto_38

    .line 524
    :cond_fb
    const-string v2, "Add a PC"

    goto/16 :goto_74
.end method

.method showExamples()V
    .registers 7

    .prologue
    .line 1620
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1621
    sget-object v2, Lcom/pcremote/app/Commands;->EXAMPLES:[Ljava/lang/String;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v3, :cond_1f

    aget-object v4, v2, v0

    const-string v5, "\u2022  "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 1622
    :cond_1f
    const-string v0, "\n\u201copen \u2026\u201d works for any app in the Start menu, and for websites like netflix or bbc.com."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1623
    const-string v0, "Things you can say or type"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    .line 1624
    return-void
.end method

.method showFingerprintPrompt(Ljava/lang/String;Ljava/lang/String;Ljavax/crypto/Cipher;Lcom/pcremote/app/MainActivity$CipherCallback;)V
    .registers 10

    .prologue
    .line 1385
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    .line 1386
    invoke-virtual {v0, p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    .line 1387
    invoke-virtual {v0, p2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    .line 1388
    invoke-static {}, Lcom/pcremote/app/Vault;->pinBackup()Z

    move-result v1

    if-eqz v1, :cond_38

    .line 1390
    const v1, 0x800f

    invoke-virtual {v0, v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setAllowedAuthenticators(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 1392
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setConfirmationRequired(Z)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 1398
    :goto_1d
    invoke-virtual {v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object v0

    new-instance v1, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;

    invoke-direct {v1, p3}, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;-><init>(Ljavax/crypto/Cipher;)V

    new-instance v2, Landroid/os/CancellationSignal;

    invoke-direct {v2}, Landroid/os/CancellationSignal;-><init>()V

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Lcom/pcremote/app/MainActivity$44;

    invoke-direct {v4, p0, p4}, Lcom/pcremote/app/MainActivity$44;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$CipherCallback;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V

    .line 1423
    return-void

    .line 1394
    :cond_38
    const-string v1, "Cancel"

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/pcremote/app/MainActivity$43;

    invoke-direct {v3, p0}, Lcom/pcremote/app/MainActivity$43;-><init>(Lcom/pcremote/app/MainActivity;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    goto :goto_1d
.end method

.method showHome()V
    .registers 11

    .prologue
    const/16 v4, 0x14

    const/16 v9, 0xc

    const/4 v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 395
    const-string v1, "home"

    iput-object v1, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    .line 396
    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    .line 397
    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    .line 398
    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    .line 399
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 400
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 401
    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x20

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v6, 0x18

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v5, v1, v2, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 402
    const-string v1, "My PCs"

    const/16 v2, 0x1e

    sget v4, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {p0, v1, v2, v4, v0}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 403
    const-string v1, "Tap a PC to control it. Long-press to rename or remove."

    const/16 v2, 0xe

    sget v4, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {p0, v1, v2, v4, v3}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 404
    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 405
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 408
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->wide()Z

    move-result v1

    if-eqz v1, :cond_b4

    const/4 v0, 0x2

    move v1, v0

    .line 409
    :goto_65
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->homeList:Landroid/widget/LinearLayout;

    .line 410
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->homeList:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v2, v3

    .line 411
    :goto_75
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_d0

    .line 412
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move v4, v3

    .line 413
    :goto_83
    if-ge v4, v1, :cond_bf

    .line 414
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v0, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 415
    if-lez v4, :cond_95

    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 416
    :cond_95
    add-int v0, v2, v4

    iget-object v8, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v0, v8, :cond_b6

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->pcs:Ljava/util/List;

    add-int v8, v2, v4

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/pcremote/app/MainActivity$Pc;

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->pcRow(Lcom/pcremote/app/MainActivity$Pc;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    :goto_b0
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_83

    :cond_b4
    move v1, v0

    .line 408
    goto :goto_65

    .line 417
    :cond_b6
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b0

    .line 419
    :cond_bf
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->homeList:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p0, v4, v3, v9}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    add-int v0, v2, v1

    move v2, v0

    goto :goto_75

    .line 422
    :cond_d0
    const-string v0, "Add a PC"

    sget v1, Lcom/pcremote/app/MainActivity;->BLUE:I

    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v0

    .line 423
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 424
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {p0, v1, v2, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    new-instance v1, Lcom/pcremote/app/MainActivity$6;

    invoke-direct {v1, p0}, Lcom/pcremote/app/MainActivity$6;-><init>(Lcom/pcremote/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 429
    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->centered(Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->setContentView(Landroid/view/View;)V

    .line 430
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    .line 431
    return-void
.end method

.method showMouse(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 13

    .prologue
    .line 853
    const-string v0, "mouse"

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    .line 854
    iput-object p1, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    .line 855
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->subText:Landroid/widget/TextView;

    .line 856
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    .line 857
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    .line 858
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 859
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->landscape()Z

    move-result v0

    .line 860
    if-nez v0, :cond_2ee

    const-string v0, "stack"

    .line 862
    :goto_20
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 863
    sget v1, Lcom/pcremote/app/MainActivity;->BG:I

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 864
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    const-string v1, "stack"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2fe

    const/16 v1, 0x10

    :goto_39
    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    const/16 v4, 0xc

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v3, v1, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 865
    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 868
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 869
    const/16 v1, 0x10

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 870
    const-string v1, "\u2039"

    const/16 v4, 0x22

    sget v5, Lcom/pcremote/app/MainActivity;->TEXT:I

    const/4 v6, 0x0

    invoke-virtual {p0, v1, v4, v5, v6}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 871
    const/4 v4, 0x4

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x4

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 872
    new-instance v4, Lcom/pcremote/app/MainActivity$28;

    invoke-direct {v4, p0, p1}, Lcom/pcremote/app/MainActivity$28;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 875
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 876
    const-string v1, "\u25cf"

    const/16 v4, 0x12

    iget v5, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    const/4 v6, 0x1

    invoke-virtual {p0, v1, v4, v5, v6}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    .line 877
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 878
    const-string v1, ""

    const/16 v4, 0x11

    sget v5, Lcom/pcremote/app/MainActivity;->TEXT:I

    const/4 v6, 0x1

    invoke-virtual {p0, v1, v4, v5, v6}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    .line 879
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0xa

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 880
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 881
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 882
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    const-string v1, "Speed"

    const/16 v4, 0xd

    sget v5, Lcom/pcremote/app/MainActivity;->MUTED:I

    const/4 v6, 0x0

    invoke-virtual {p0, v1, v4, v5, v6}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 884
    new-instance v4, Lcom/pcremote/app/MainActivity$TouchPad;

    invoke-direct {v4, p0, p0, p1}, Lcom/pcremote/app/MainActivity$TouchPad;-><init>(Lcom/pcremote/app/MainActivity;Landroid/content/Context;Lcom/pcremote/app/MainActivity$Pc;)V

    .line 885
    const v1, 0x3f19999a    # 0.6f

    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "speed"

    const/4 v7, 0x4

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v5, v6

    add-float/2addr v1, v5

    iput v1, v4, Lcom/pcremote/app/MainActivity$TouchPad;->speed:F

    .line 886
    new-instance v5, Landroid/widget/SeekBar;

    invoke-direct {v5, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 887
    const/16 v1, 0x9

    invoke-virtual {v5, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 888
    iget-object v1, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "speed"

    const/4 v7, 0x4

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 889
    new-instance v1, Lcom/pcremote/app/MainActivity$29;

    invoke-direct {v1, p0, v4}, Lcom/pcremote/app/MainActivity$29;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$TouchPad;)V

    invoke-virtual {v5, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 897
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->wide()Z

    move-result v1

    if-eqz v1, :cond_302

    const/16 v1, 0xdc

    :goto_11f
    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    const/4 v7, -0x2

    invoke-direct {v6, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 898
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 901
    const-string v1, "Drag"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const/4 v6, 0x0

    invoke-virtual {p0, v1, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    .line 902
    new-instance v5, Lcom/pcremote/app/MainActivity$30;

    invoke-direct {v5, p0, v4, p1, v1}, Lcom/pcremote/app/MainActivity$30;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$TouchPad;Lcom/pcremote/app/MainActivity$Pc;Landroid/widget/Button;)V

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 910
    const/4 v5, 0x4

    const/4 v6, 0x4

    new-array v6, v6, [Landroid/widget/Button;

    const/4 v7, 0x0

    const-string v8, "Left"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "left"

    .line 911
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->mouseClick(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x1

    const-string v8, "Right"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "right"

    .line 912
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->mouseClick(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x2

    const-string v8, "Double"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "double"

    .line 913
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->mouseClick(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x3

    aput-object v1, v6, v7

    .line 910
    invoke-virtual {p0, v5, v6}, Lcom/pcremote/app/MainActivity;->grid(I[Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 916
    const-string v1, "Tap here to type on the PC\u2026"

    const/4 v6, 0x0

    invoke-virtual {p0, v1, v6}, Lcom/pcremote/app/MainActivity;->input(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 917
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 918
    const v1, 0x80091

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 920
    const v1, 0x10000004

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 921
    new-instance v1, Lcom/pcremote/app/MainActivity$LiveTyping;

    invoke-direct {v1, p0, p1}, Lcom/pcremote/app/MainActivity$LiveTyping;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    .line 922
    invoke-virtual {v6, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 923
    new-instance v7, Lcom/pcremote/app/MainActivity$31;

    invoke-direct {v7, p0, p1, v1, v6}, Lcom/pcremote/app/MainActivity$31;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;Lcom/pcremote/app/MainActivity$LiveTyping;Landroid/widget/EditText;)V

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 930
    new-instance v1, Lcom/pcremote/app/MainActivity$32;

    invoke-direct {v1, p0, v6, p1}, Lcom/pcremote/app/MainActivity$32;-><init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 941
    const/16 v1, 0xa

    new-array v7, v1, [Landroid/widget/Button;

    const/4 v1, 0x0

    const-string v8, "\u232b"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "backspace"

    .line 942
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/4 v1, 0x1

    const-string v8, "\u21b5"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "enter"

    .line 943
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/4 v1, 0x2

    const-string v8, "Esc"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "escape"

    .line 944
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/4 v1, 0x3

    const-string v8, "Tab"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "tab"

    .line 945
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/4 v1, 0x4

    const-string v8, "Win"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "win"

    .line 946
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/4 v1, 0x5

    const-string v8, "\u2190"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "left"

    .line 947
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/4 v1, 0x6

    const-string v8, "\u2191"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "up"

    .line 948
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/4 v1, 0x7

    const-string v8, "\u2193"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "down"

    .line 949
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/16 v1, 0x8

    const-string v8, "\u2192"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "right"

    .line 950
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    const/16 v1, 0x9

    const-string v8, "Alt+F4"

    sget v9, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v10, "alt+f4"

    .line 951
    invoke-virtual {p0, p1, v10}, Lcom/pcremote/app/MainActivity;->kbd(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v10

    invoke-virtual {p0, v8, v9, v10}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    aput-object v8, v7, v1

    .line 953
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->wide()Z

    move-result v1

    if-eqz v1, :cond_306

    const-string v1, "side"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_306

    const/16 v1, 0xa

    :goto_26c
    invoke-virtual {p0, v1, v7}, Lcom/pcremote/app/MainActivity;->grid(I[Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 955
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 956
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 957
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/16 v8, 0x8

    const/4 v9, 0x0

    invoke-virtual {p0, v5, v8, v9}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 958
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/16 v6, 0x8

    const/4 v8, 0x0

    invoke-virtual {p0, v5, v6, v8}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    const-string v1, "stack"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_309

    .line 961
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0x8

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 962
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    const/16 v1, 0x8

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 963
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->wide()Z

    move-result v0

    if-eqz v0, :cond_2e4

    .line 964
    const-string v0, "Tip: turn the phone sideways and half-fold it to use it like a laptop."

    const/16 v1, 0xd

    sget v3, Lcom/pcremote/app/MainActivity;->MUTED:I

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v1, v3, v4}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 965
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 966
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 996
    :cond_2e4
    :goto_2e4
    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->setContentView(Landroid/view/View;)V

    .line 997
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 998
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    .line 999
    return-void

    .line 860
    :cond_2ee
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->heightDp()I

    move-result v0

    const/16 v1, 0x1e0

    if-lt v0, v1, :cond_2fa

    const-string v0, "laptop"

    goto/16 :goto_20

    :cond_2fa
    const-string v0, "side"

    goto/16 :goto_20

    .line 864
    :cond_2fe
    const/16 v1, 0x8

    goto/16 :goto_39

    .line 897
    :cond_302
    const/16 v1, 0x78

    goto/16 :goto_11f

    .line 953
    :cond_306
    const/4 v1, 0x5

    goto/16 :goto_26c

    .line 968
    :cond_309
    const-string v1, "laptop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_375

    .line 971
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 972
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    const/16 v5, 0xc

    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v0, v1, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 973
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 974
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 975
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/4 v3, 0x4

    const/4 v5, 0x0

    invoke-virtual {p0, v1, v3, v5}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 977
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 978
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 979
    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 980
    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 981
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 982
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 983
    invoke-virtual {v2, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_2e4

    .line 986
    :cond_375
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 987
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v5, -0x1

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v1, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 988
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 989
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 990
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 991
    const/16 v4, 0xa

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 992
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 993
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_2e4
.end method

.method showPc(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 15

    .prologue
    const/16 v9, 0x10

    const/4 v12, 0x3

    const/4 v11, 0x4

    const/4 v10, 0x1

    const/4 v3, 0x0

    .line 586
    const-string v0, "pc"

    iput-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    .line 587
    iput-object p1, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    .line 588
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 589
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->wide()Z

    move-result v2

    .line 591
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 592
    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x18

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v0, v1, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 594
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 596
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 597
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 598
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->backButton()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 599
    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    const/16 v5, 0x18

    sget v6, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {p0, v1, v5, v6, v10}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 600
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 601
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    const-string v1, "\u22ee"

    const/16 v5, 0x1a

    sget v6, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {p0, v1, v5, v6, v10}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 603
    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v11}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x8

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {p0, v11}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 604
    new-instance v5, Lcom/pcremote/app/MainActivity$13;

    invoke-direct {v5, p0, p1}, Lcom/pcremote/app/MainActivity$13;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 607
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 608
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 611
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 612
    if-eqz v2, :cond_58c

    .line 613
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 614
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 615
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 616
    const/16 v7, 0x14

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 617
    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 618
    invoke-virtual {v2, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 619
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 626
    :goto_bf
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 627
    sget v5, Lcom/pcremote/app/MainActivity;->CARD:I

    const/16 v6, 0x14

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {p0, v5, v6}, Lcom/pcremote/app/MainActivity;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 628
    const/16 v5, 0x12

    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x12

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 629
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 630
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 631
    const-string v6, "\u25cf"

    const/16 v7, 0x16

    iget v8, p1, Lcom/pcremote/app/MainActivity$Pc;->color:I

    invoke-virtual {p0, v6, v7, v8, v10}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    .line 632
    const-string v6, ""

    const/16 v7, 0x15

    sget v8, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {p0, v6, v7, v8, v10}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    .line 633
    iget-object v6, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    const/16 v7, 0x8

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v6, v7, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 634
    iget-object v6, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 635
    iget-object v6, p0, Lcom/pcremote/app/MainActivity;->dot:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 636
    iget-object v6, p0, Lcom/pcremote/app/MainActivity;->stateText:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 637
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 638
    const-string v5, ""

    const/16 v6, 0xe

    sget v7, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {p0, v5, v6, v7, v3}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/pcremote/app/MainActivity;->subText:Landroid/widget/TextView;

    .line 639
    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->subText:Landroid/widget/TextView;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 640
    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->subText:Landroid/widget/TextView;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 641
    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->subText:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 642
    const-string v5, ""

    const/16 v6, 0xe

    sget v7, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {p0, v5, v6, v7, v3}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    .line 643
    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 644
    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    const/4 v6, 0x6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLines(I)V

    .line 645
    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    const/16 v6, 0xa

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v5, v3, v6, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 646
    iget-object v5, p0, Lcom/pcremote/app/MainActivity;->statsText:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 647
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/16 v6, 0xc

    invoke-virtual {p0, v5, v6, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    if-eqz v2, :cond_596

    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 651
    :goto_187
    const/16 v5, 0xf

    sget v6, Lcom/pcremote/app/MainActivity;->TEXT:I

    invoke-virtual {p0, v2, v5, v6, v3}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    .line 652
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {p0, v5, v6}, Lcom/pcremote/app/MainActivity;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 653
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    const/16 v5, 0xe

    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xe

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xa

    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 654
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLines(I)V

    .line 655
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 656
    iget-object v2, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/16 v6, 0xc

    invoke-virtual {p0, v5, v6, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 659
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 660
    const-string v5, "Type a command: open chrome, volume 30\u2026"

    invoke-virtual {p0, v5, v3}, Lcom/pcremote/app/MainActivity;->input(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    .line 661
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 662
    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 663
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 664
    const-string v6, "Send"

    sget v7, Lcom/pcremote/app/MainActivity;->BLUE:I

    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v6

    .line 665
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x38

    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    const/4 v9, -0x1

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 666
    const/16 v8, 0x8

    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 667
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 668
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    const/16 v8, 0xa

    invoke-virtual {p0, v7, v8, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 669
    new-instance v2, Lcom/pcremote/app/MainActivity$14;

    invoke-direct {v2, p0, v5}, Lcom/pcremote/app/MainActivity$14;-><init>(Lcom/pcremote/app/MainActivity;Landroid/widget/EditText;)V

    .line 679
    new-instance v7, Lcom/pcremote/app/MainActivity$15;

    invoke-direct {v7, p0, v2}, Lcom/pcremote/app/MainActivity$15;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 682
    new-instance v6, Lcom/pcremote/app/MainActivity$16;

    invoke-direct {v6, p0, v2}, Lcom/pcremote/app/MainActivity$16;-><init>(Lcom/pcremote/app/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 688
    const-string v2, "What can I say?"

    const/16 v5, 0xe

    sget v6, Lcom/pcremote/app/MainActivity;->BLUE:I

    invoke-virtual {p0, v2, v5, v6, v3}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 689
    invoke-virtual {p0, v11}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {p0, v11}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v5, v6, v3, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 690
    new-instance v5, Lcom/pcremote/app/MainActivity$17;

    invoke-direct {v5, p0}, Lcom/pcremote/app/MainActivity$17;-><init>(Lcom/pcremote/app/MainActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 693
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 695
    const-string v2, "Power"

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 696
    const/4 v2, 0x6

    new-array v2, v2, [Landroid/widget/Button;

    const-string v5, "Shut down"

    sget v6, Lcom/pcremote/app/MainActivity;->RED:I

    const-string v7, "shutdown"

    .line 697
    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->confirmCmd(Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v3

    const-string v5, "Restart"

    sget v6, Lcom/pcremote/app/MainActivity;->AMBER:I

    const-string v7, "restart"

    .line 698
    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->confirmCmd(Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v10

    const/4 v5, 0x2

    const-string v6, "Sleep"

    sget v7, Lcom/pcremote/app/MainActivity;->BLUE:I

    const-string v8, "sleep"

    .line 699
    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->confirmCmd(Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v8

    invoke-virtual {p0, v6, v7, v8}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    aput-object v6, v2, v5

    const-string v5, "Lock"

    sget v6, Lcom/pcremote/app/MainActivity;->BLUE:I

    const-string v7, "lock"

    const-string v8, ""

    .line 700
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v12

    const-string v5, "Sign out"

    sget v6, Lcom/pcremote/app/MainActivity;->BLUE:I

    const-string v7, "logoff"

    .line 701
    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->confirmCmd(Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v11

    const/4 v5, 0x5

    const-string v6, "Cancel"

    sget v7, Lcom/pcremote/app/MainActivity;->GREY:I

    const-string v8, "cancel"

    const-string v9, ""

    .line 702
    invoke-virtual {p0, v8, v9}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v8

    invoke-virtual {p0, v6, v7, v8}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    aput-object v6, v2, v5

    .line 696
    invoke-virtual {p0, v12, v2}, Lcom/pcremote/app/MainActivity;->grid(I[Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 704
    const-string v2, "Sound & music"

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 705
    const/4 v2, 0x6

    new-array v2, v2, [Landroid/widget/Button;

    const-string v5, "Volume \u2212"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "volume"

    const-string v8, "down"

    .line 706
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v3

    const-string v5, "Mute"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "volume"

    const-string v8, "mute"

    .line 707
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v10

    const/4 v5, 0x2

    const-string v6, "Volume +"

    sget v7, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v8, "volume"

    const-string v9, "up"

    .line 708
    invoke-virtual {p0, v8, v9}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v8

    invoke-virtual {p0, v6, v7, v8}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    aput-object v6, v2, v5

    const-string v5, "Previous"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "media"

    const-string v8, "previous"

    .line 709
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v12

    const-string v5, "Play / Pause"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "media"

    const-string v8, "playpause"

    .line 710
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v2, v11

    const/4 v5, 0x5

    const-string v6, "Next"

    sget v7, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v8, "media"

    const-string v9, "next"

    .line 711
    invoke-virtual {p0, v8, v9}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v8

    invoke-virtual {p0, v6, v7, v8}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    aput-object v6, v2, v5

    .line 705
    invoke-virtual {p0, v12, v2}, Lcom/pcremote/app/MainActivity;->grid(I[Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 712
    const-string v2, "Set volume: 50%"

    const/16 v5, 0xe

    sget v6, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {p0, v2, v5, v6, v3}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 713
    invoke-virtual {p0, v11}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v6, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 714
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 715
    new-instance v5, Landroid/widget/SeekBar;

    invoke-direct {v5, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 716
    const/16 v6, 0x64

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 717
    const/16 v6, 0x32

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 718
    new-instance v6, Lcom/pcremote/app/MainActivity$18;

    invoke-direct {v6, p0, v2}, Lcom/pcremote/app/MainActivity$18;-><init>(Lcom/pcremote/app/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 723
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 725
    const-string v1, "Open"

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 726
    const/16 v1, 0x9

    new-array v1, v1, [Landroid/widget/Button;

    const-string v2, "Chrome"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v6, "open"

    const-string v7, "chrome"

    .line 727
    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v6

    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "YouTube"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v6, "open"

    const-string v7, "youtube"

    .line 728
    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v6

    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v10

    const/4 v2, 0x2

    const-string v5, "Spotify"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "open"

    const-string v8, "spotify"

    .line 729
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v1, v2

    const-string v2, "Notepad"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v6, "open"

    const-string v7, "notepad"

    .line 730
    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v6

    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v12

    const-string v2, "Files"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v6, "open"

    const-string v7, "file explorer"

    .line 731
    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v6

    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v11

    const/4 v2, 0x5

    const-string v5, "Calculator"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "open"

    const-string v8, "calculator"

    .line 732
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v1, v2

    const/4 v2, 0x6

    const-string v5, "Task Manager"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "open"

    const-string v8, "task manager"

    .line 733
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v1, v2

    const/4 v2, 0x7

    const-string v5, "Settings"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "open"

    const-string v8, "settings"

    .line 734
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v1, v2

    const/16 v2, 0x8

    const-string v5, "Other\u2026"

    sget v6, Lcom/pcremote/app/MainActivity;->BLUE:I

    new-instance v7, Lcom/pcremote/app/MainActivity$19;

    invoke-direct {v7, p0}, Lcom/pcremote/app/MainActivity$19;-><init>(Lcom/pcremote/app/MainActivity;)V

    .line 735
    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v1, v2

    .line 726
    invoke-virtual {p0, v12, v1}, Lcom/pcremote/app/MainActivity;->grid(I[Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 743
    const-string v1, "Screen & windows"

    invoke-virtual {p0, v1}, Lcom/pcremote/app/MainActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 744
    const/4 v1, 0x6

    new-array v1, v1, [Landroid/widget/Button;

    const-string v2, "Screenshot"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v6, "screenshot"

    const-string v7, ""

    .line 745
    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v6

    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "Open apps"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v6, "apps"

    const-string v7, ""

    .line 746
    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v6

    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v10

    const/4 v2, 0x2

    const-string v5, "Desktop"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "desktop"

    const-string v8, ""

    .line 747
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v1, v2

    const-string v2, "Type text"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    new-instance v6, Lcom/pcremote/app/MainActivity$20;

    invoke-direct {v6, p0}, Lcom/pcremote/app/MainActivity$20;-><init>(Lcom/pcremote/app/MainActivity;)V

    .line 748
    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v12

    const-string v2, "Message"

    sget v5, Lcom/pcremote/app/MainActivity;->CARD2:I

    new-instance v6, Lcom/pcremote/app/MainActivity$21;

    invoke-direct {v6, p0}, Lcom/pcremote/app/MainActivity$21;-><init>(Lcom/pcremote/app/MainActivity;)V

    .line 751
    invoke-virtual {p0, v2, v5, v6}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    aput-object v2, v1, v11

    const/4 v2, 0x5

    const-string v5, "Screen off"

    sget v6, Lcom/pcremote/app/MainActivity;->CARD2:I

    const-string v7, "screenoff"

    const-string v8, ""

    .line 758
    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->cmd(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View$OnClickListener;

    move-result-object v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/pcremote/app/MainActivity;->btn(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    aput-object v5, v1, v2

    .line 744
    invoke-virtual {p0, v12, v1}, Lcom/pcremote/app/MainActivity;->grid(I[Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 760
    const-string v1, "Refresh status"

    sget v2, Lcom/pcremote/app/MainActivity;->CARD:I

    invoke-virtual {p0, v1, v2}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v1

    .line 761
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v5, 0x14

    invoke-virtual {p0, v2, v5, v3}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 762
    invoke-static {p0, v0, p1}, Lcom/pcremote/app/WolClick;->addButton(Lcom/pcremote/app/MainActivity;Landroid/widget/LinearLayout;Lcom/pcremote/app/MainActivity$Pc;)V

    new-instance v0, Lcom/pcremote/app/MainActivity$22;

    invoke-direct {v0, p0}, Lcom/pcremote/app/MainActivity$22;-><init>(Lcom/pcremote/app/MainActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 767
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 768
    sget v0, Lcom/pcremote/app/MainActivity;->BG:I

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 769
    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 770
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 771
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    const/16 v5, 0x8

    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v0, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 772
    sget v0, Lcom/pcremote/app/MainActivity;->CARD:I

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 773
    const-string v0, "Mouse"

    sget v5, Lcom/pcremote/app/MainActivity;->BLUE:I

    invoke-virtual {p0, v0, v5}, Lcom/pcremote/app/MainActivity;->bigBarButton(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v0

    .line 774
    new-instance v5, Lcom/pcremote/app/MainActivity$23;

    invoke-direct {v5, p0, p1}, Lcom/pcremote/app/MainActivity$23;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 777
    const-string v5, "Voice"

    sget v6, Lcom/pcremote/app/MainActivity;->PURPLE:I

    invoke-virtual {p0, v5, v6}, Lcom/pcremote/app/MainActivity;->bigBarButton(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    .line 778
    new-instance v6, Lcom/pcremote/app/MainActivity$24;

    invoke-direct {v6, p0}, Lcom/pcremote/app/MainActivity$24;-><init>(Lcom/pcremote/app/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 781
    const-string v6, "Power"

    sget v7, Lcom/pcremote/app/MainActivity;->RED:I

    invoke-virtual {p0, v6, v7}, Lcom/pcremote/app/MainActivity;->bigBarButton(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v6

    .line 782
    new-instance v7, Lcom/pcremote/app/MainActivity$25;

    invoke-direct {v7, p0}, Lcom/pcremote/app/MainActivity$25;-><init>(Lcom/pcremote/app/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 785
    const-string v7, "Unlock"

    sget v8, Lcom/pcremote/app/MainActivity;->AMBER:I

    invoke-virtual {p0, v7, v8}, Lcom/pcremote/app/MainActivity;->bigBarButton(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v7

    .line 786
    new-instance v8, Lcom/pcremote/app/MainActivity$26;

    invoke-direct {v8, p0, p1}, Lcom/pcremote/app/MainActivity$26;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 789
    new-array v8, v11, [Landroid/widget/Button;

    aput-object v7, v8, v3

    aput-object v0, v8, v10

    const/4 v0, 0x2

    aput-object v5, v8, v0

    aput-object v6, v8, v12

    move v0, v3

    .line 790
    :goto_56f
    array-length v5, v8

    if-ge v0, v5, :cond_59a

    .line 791
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 792
    if-lez v0, :cond_584

    const/16 v6, 0xa

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 793
    :cond_584
    aget-object v6, v8, v0

    invoke-virtual {v2, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 790
    add-int/lit8 v0, v0, 0x1

    goto :goto_56f

    .line 621
    :cond_58c
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    .line 622
    goto/16 :goto_bf

    .line 650
    :cond_596
    const-string v2, "Ready."

    goto/16 :goto_187

    .line 795
    :cond_59a
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 797
    const/16 v0, 0x44c

    invoke-virtual {p0, v1, v0}, Lcom/pcremote/app/MainActivity;->centered(Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->setContentView(Landroid/view/View;)V

    .line 798
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 799
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    .line 800
    return-void
.end method

.method showReply(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1257
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->screen:Ljava/lang/String;

    const-string v1, "pc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->replyText:Landroid/widget/TextView;

    invoke-static {v0, p1}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 1258
    :cond_13
    return-void
.end method

.method showScreenshot(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1263
    :try_start_0
    invoke-static {p1}, Lcom/pcremote/app/Crypto;->b64decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 1264
    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_38

    move-result-object v0

    .line 1269
    new-instance v1, Landroid/app/Dialog;

    const v2, 0x103000a

    invoke-direct {v1, p0, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 1270
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1271
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1272
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1273
    const/high16 v0, -0x1000000

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 1274
    new-instance v0, Lcom/pcremote/app/MainActivity$37;

    invoke-direct {v0, p0, v1}, Lcom/pcremote/app/MainActivity$37;-><init>(Lcom/pcremote/app/MainActivity;Landroid/app/Dialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1277
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1278
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1279
    const-string v0, "Tap to close. Turn your phone sideways for a bigger view."

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    .line 1280
    :goto_37
    return-void

    .line 1265
    :catch_38
    move-exception v0

    .line 1266
    const-string v0, "Couldn\'t show the screenshot"

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_37
.end method

.method showWindows(Lorg/json/JSONArray;)V
    .registers 12

    .prologue
    .line 1283
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1284
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v0

    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1285
    const/4 v0, 0x1

    new-array v2, v0, [Landroid/app/AlertDialog;

    .line 1286
    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_38

    :cond_2a
    const-string v0, "Nothing open."

    const/16 v3, 0xf

    sget v4, Lcom/pcremote/app/MainActivity;->MUTED:I

    const/4 v5, 0x0

    invoke-virtual {p0, v0, v3, v4, v5}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1287
    :cond_38
    const/4 v0, 0x0

    :goto_39
    if-eqz p1, :cond_142

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_142

    .line 1288
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 1289
    if-nez v3, :cond_4a

    .line 1287
    :goto_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 1290
    :cond_4a
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1291
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1292
    sget v5, Lcom/pcremote/app/MainActivity;->CARD:I

    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {p0, v5, v6}, Lcom/pcremote/app/MainActivity;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1293
    const/16 v5, 0xc

    invoke-virtual {p0, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x8

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x8

    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1294
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1295
    const-string v6, "title"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xe

    sget v8, Lcom/pcremote/app/MainActivity;->TEXT:I

    const/4 v9, 0x1

    invoke-virtual {p0, v6, v7, v8, v9}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 1296
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1297
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1298
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1299
    const-string v6, "name"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xc

    sget v8, Lcom/pcremote/app/MainActivity;->MUTED:I

    const/4 v9, 0x0

    invoke-virtual {p0, v6, v7, v8, v9}, Lcom/pcremote/app/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1300
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1301
    const-string v5, "Show"

    sget v6, Lcom/pcremote/app/MainActivity;->BLUE:I

    invoke-virtual {p0, v5, v6}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    .line 1302
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 1303
    const/16 v6, 0xa

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x6

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xa

    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    const/4 v9, 0x6

    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1304
    new-instance v6, Lcom/pcremote/app/MainActivity$38;

    invoke-direct {v6, p0, v2, v3}, Lcom/pcremote/app/MainActivity$38;-><init>(Lcom/pcremote/app/MainActivity;[Landroid/app/AlertDialog;Lorg/json/JSONObject;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1310
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1311
    const-string v5, "\u2715"

    sget v6, Lcom/pcremote/app/MainActivity;->RED:I

    invoke-virtual {p0, v5, v6}, Lcom/pcremote/app/MainActivity;->button(Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v5

    .line 1312
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 1313
    const/16 v6, 0xe

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x6

    invoke-virtual {p0, v7}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xe

    invoke-virtual {p0, v8}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v8

    const/4 v9, 0x6

    invoke-virtual {p0, v9}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1314
    new-instance v6, Lcom/pcremote/app/MainActivity$39;

    invoke-direct {v6, p0, v2, v3}, Lcom/pcremote/app/MainActivity$39;-><init>(Lcom/pcremote/app/MainActivity;[Landroid/app/AlertDialog;Lorg/json/JSONObject;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1320
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x2

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1321
    const/4 v6, 0x6

    invoke-virtual {p0, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1322
    invoke-virtual {v4, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1323
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    const/4 v5, 0x0

    const/16 v6, 0x8

    invoke-virtual {p0, v3, v5, v6}, Lcom/pcremote/app/MainActivity;->gap(Landroid/widget/LinearLayout$LayoutParams;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_47

    .line 1325
    :cond_142
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1326
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1327
    const/4 v1, 0x0

    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Open apps on "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1328
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    if-eqz v0, :cond_181

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->current:Lcom/pcremote/app/MainActivity$Pc;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    :goto_163
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1329
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "Done"

    const/4 v4, 0x0

    .line 1330
    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1331
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    aput-object v0, v2, v1

    .line 1332
    return-void

    .line 1328
    :cond_181
    const-string v0, "the PC"

    goto :goto_163
.end method

.method startUnlock(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 6

    .prologue
    .line 1426
    if-nez p1, :cond_3

    .line 1505
    :goto_2
    return-void

    .line 1427
    :cond_3
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->isSetUp(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->hadOldSetup(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1428
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->remove(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 1429
    const-string v0, "Please set up fingerprint unlock once more"

    const-string v1, "This version also lets you use your phone\'s PIN when the fingerprint is locked out, which needs a new key. It only takes a moment."

    const-string v2, "Set up"

    new-instance v3, Lcom/pcremote/app/MainActivity$45;

    invoke-direct {v3, p0, p1}, Lcom/pcremote/app/MainActivity$45;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/pcremote/app/MainActivity;->confirmDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_2

    .line 1436
    :cond_2d
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->isSetUp(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 1437
    const-string v0, "Set up fingerprint unlock?"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Save the PIN or password you use on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'s sign-in screen. It\'s locked with your fingerprint on this phone."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Set up"

    new-instance v3, Lcom/pcremote/app/MainActivity$46;

    invoke-direct {v3, p0, p1}, Lcom/pcremote/app/MainActivity$46;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/pcremote/app/MainActivity;->confirmDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_2

    .line 1446
    :cond_5f
    :try_start_5f
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->decryptCipher(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljavax/crypto/Cipher;
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_66} :catch_8e

    move-result-object v0

    .line 1451
    if-nez v0, :cond_ab

    .line 1452
    const-string v0, "Set up fingerprint unlock again"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Your phone\'s fingerprints changed, so the saved PIN/password for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " was deleted for safety. Please set it up again."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    .line 1455
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->refreshViews()V

    goto/16 :goto_2

    .line 1447
    :catch_8e
    move-exception v0

    .line 1448
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t use the saved PIN/password: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1458
    :cond_ab
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unlock "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Touch the fingerprint sensor"

    new-instance v3, Lcom/pcremote/app/MainActivity$47;

    invoke-direct {v3, p0, p1}, Lcom/pcremote/app/MainActivity$47;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    invoke-virtual {p0, v1, v2, v0, v3}, Lcom/pcremote/app/MainActivity;->fingerprint(Ljava/lang/String;Ljava/lang/String;Ljavax/crypto/Cipher;Lcom/pcremote/app/MainActivity$CipherCallback;)V

    goto/16 :goto_2
.end method

.method startVoice()V
    .registers 4

    .prologue
    .line 1591
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1592
    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1593
    const-string v1, "android.speech.extra.LANGUAGE"

    const-string v2, "en-US"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1594
    const-string v1, "android.speech.extra.PROMPT"

    const-string v2, "e.g. \u201copen chrome\u201d, \u201cvolume 30\u201d, \u201cshut down\u201d"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1595
    const-string v1, "android.speech.extra.MAX_RESULTS"

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1597
    const/4 v1, 0x1

    :try_start_23
    invoke-virtual {p0, v0, v1}, Lcom/pcremote/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_26
    .catch Landroid/content/ActivityNotFoundException; {:try_start_23 .. :try_end_26} :catch_27

    .line 1601
    :goto_26
    return-void

    .line 1598
    :catch_27
    move-exception v0

    .line 1599
    const-string v0, "No speech recognition on this phone. Install the Google app and try again."

    invoke-virtual {p0, v0}, Lcom/pcremote/app/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_26
.end method

.method statsFor(Lcom/pcremote/app/MainActivity$Pc;)Ljava/lang/String;
    .registers 8

    .prologue
    .line 825
    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->status:Lorg/json/JSONObject;

    .line 826
    if-nez v1, :cond_7

    const-string v0, ""

    .line 839
    :goto_6
    return-object v0

    .line 827
    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 828
    const-string v0, "CPU      "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "cpu"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "%\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 829
    const-string v0, "Memory   "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "ram"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "% of "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "ram_total_gb"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " GB\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 830
    const-string v0, "battery"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e9

    const-string v0, "battery"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e9

    .line 831
    const-string v0, "Battery  "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "battery"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "% "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 832
    const-string v0, "charging"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e6

    const-string v0, "(charging)"

    :goto_76
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 836
    :goto_7f
    const-string v0, "Uptime   "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "uptime"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/pcremote/app/MainActivity;->duration(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 837
    const-string v0, "idle"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c1

    const-string v0, "idle"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c1

    const-string v0, "Idle     "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "idle"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/pcremote/app/MainActivity;->duration(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 838
    :cond_c1
    const-string v0, "user"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_dc

    const-string v0, "User     "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "user"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 839
    :cond_dc
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    .line 832
    :cond_e6
    const-string v0, "(on battery)"

    goto :goto_76

    .line 834
    :cond_e9
    const-string v0, "Disk     "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "disk"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "% used, "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "disk_free_gb"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " GB free\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_7f
.end method

.method text(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 7

    .prologue
    .line 1712
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1713
    invoke-static {v0, p1}, Lcom/pcremote/app/Style;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 1714
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1715
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1716
    if-eqz p4, :cond_16

    invoke-static {}, Lcom/pcremote/app/Style;->medium()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1717
    :cond_16
    return-object v0
.end method

.method toast(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1690
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/pcremote/app/Style;->makeToast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method unlockSettings(Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 6

    .prologue
    .line 1508
    iget-object v0, p0, Lcom/pcremote/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p1, Lcom/pcremote/app/MainActivity$Pc;->code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/pcremote/app/Vault;->isSetUp(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 1509
    invoke-virtual {p0, p1}, Lcom/pcremote/app/MainActivity;->setupUnlock(Lcom/pcremote/app/MainActivity$Pc;)V

    .line 1525
    :goto_d
    return-void

    .line 1512
    :cond_e
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Fingerprint unlock for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/pcremote/app/MainActivity$Pc;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1513
    invoke-static {v0, v1}, Lcom/pcremote/app/Style;->setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "Change the saved PIN/password"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "Remove fingerprint unlock"

    aput-object v3, v1, v2

    new-instance v2, Lcom/pcremote/app/MainActivity$48;

    invoke-direct {v2, p0, p1}, Lcom/pcremote/app/MainActivity$48;-><init>(Lcom/pcremote/app/MainActivity;Lcom/pcremote/app/MainActivity$Pc;)V

    .line 1514
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1524
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_d
.end method

.method versionName()Ljava/lang/String;
    .registers 4

    .prologue
    .line 148
    :try_start_0
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    .line 150
    :goto_f
    return-object v0

    .line 149
    :catch_10
    move-exception v0

    .line 150
    const-string v0, "?"

    goto :goto_f
.end method

.method wide()Z
    .registers 3

    .prologue
    .line 367
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->widthDp()I

    move-result v0

    const/16 v1, 0x258

    if-lt v0, v1, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method widthDp()I
    .registers 2

    .prologue
    .line 362
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    return v0
.end method
