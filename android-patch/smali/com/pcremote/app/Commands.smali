.class public final Lcom/pcremote/app/Commands;
.super Ljava/lang/Object;
.source "Commands.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/pcremote/app/Commands$Cmd;
    }
.end annotation


# static fields
.field public static final EXAMPLES:[Ljava/lang/String;

.field static final MEDIA_WORDS:Ljava/lang/String; = "(the )?(music|song|track|video|playback|media)"


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 28
    const/16 v0, 0x15

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "open chrome"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "open notepad"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "open youtube"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "close chrome"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "search for weather in Zagreb"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "play lofi on youtube"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "volume 30"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "mute"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "next song"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "pause"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "type hello world"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "say dinner is ready"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "take a screenshot"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "what\'s open"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "show desktop"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "lock"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "shut down"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "restart"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "cancel"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "status"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "unlock"

    aput-object v2, v0, v1

    sput-object v0, Lcom/pcremote/app/Commands;->EXAMPLES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse(Ljava/lang/String;)Lcom/pcremote/app/Commands$Cmd;
    .registers 8

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 37
    if-nez p0, :cond_7

    move-object v0, v1

    .line 126
    :goto_6
    return-object v0

    .line 38
    :cond_7
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\s+"

    const-string v3, " "

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 39
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[?!.,]+$"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 40
    const-string v3, "^(please|hey|ok|okay|can you|could you|would you)\\s+"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 41
    const-string v3, "^(please|can you|could you)\\s+"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 42
    const-string v3, "\\s+(please|for me|now)$"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 43
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_45

    move-object v0, v1

    goto :goto_6

    .line 47
    :cond_45
    const-string v3, "(cancel|abort|never ?mind).*"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5d

    const-string v3, "(stop|cancel|abort) (the )?(shut ?down|restart|reboot).*"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5d

    const-string v3, "(don\'t|do not) (shut|turn|restart).*"

    .line 48
    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 49
    :cond_5d
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "cancel"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 53
    :cond_65
    const-string v3, "^(?:type|write|enter text)\\s+(.+)$"

    invoke-static {v3, v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_81

    .line 54
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "type"

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 56
    :cond_81
    const-string v3, "^(?:say|show (?:a )?message|message|tell (?:the )?(?:pc|computer))\\s+(.+)$"

    invoke-static {v3, v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 57
    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 58
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "message"

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 62
    :cond_9e
    const-string v0, ".*(screen ?shot|screen capture|show me the screen|what\'?s on (the |my )?screen|show (the |my )?screen|see (the |my )?screen).*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_af

    .line 63
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "screenshot"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 65
    :cond_af
    const-string v0, ".*(what\'?s open|what is open|open (apps|windows|programs)|running (apps|programs)|list (apps|windows)|which apps|show (apps|windows)).*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 66
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "apps"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 68
    :cond_c0
    const-string v0, ".*(show (the )?desktop|minimi[sz]e (all|everything)|hide (all|everything)).*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 69
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "desktop"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 73
    :cond_d1
    const-string v0, "^(?:play|watch|find|search|search for|look up) (.+?) on youtube$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_f1

    const-string v0, "^(?:search |find )?(?:on )?youtube (?:for )?(.+)$"

    .line 74
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_ff

    .line 75
    :cond_f1
    new-instance v1, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "youtube"

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_6

    .line 77
    :cond_ff
    const-string v0, "^(?:search|google|look up|search google)(?: for| on google for)? (.+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_11c

    .line 78
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "search"

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 82
    :cond_11c
    const-string v0, "(?:set |turn |change )?(?:the )?volume (?:to |at )?(\\d{1,3})(?: ?%| percent)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_139

    .line 83
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "volume"

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 85
    :cond_139
    const-string v0, "unmute.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14c

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "volume"

    const-string v2, "unmute"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 86
    :cond_14c
    const-string v0, "(mute|silence|be quiet|quiet)( (it|the (pc|computer|sound|volume)))?"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15c

    const-string v0, "turn (off|down) the (sound|volume) completely"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_167

    .line 87
    :cond_15c
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "volume"

    const-string v2, "mute"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 89
    :cond_167
    const-string v0, ".*(volume up|louder|turn (it |the volume |the sound )?up|increase (the )?volume|raise (the )?volume).*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17a

    .line 90
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "volume"

    const-string v2, "up"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 92
    :cond_17a
    const-string v0, ".*(volume down|quieter|softer|turn (it |the volume |the sound )?down|decrease (the )?volume|lower (the )?volume).*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18d

    .line 93
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "volume"

    const-string v2, "down"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 97
    :cond_18d
    const-string v0, "(next|skip)( (the )?(music|song|track|video|playback|media))?|next one|skip (this|it)"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a0

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "media"

    const-string v2, "next"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 98
    :cond_1a0
    const-string v0, "(previous|last|go back)( (the )?(music|song|track|video|playback|media))?|back"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b3

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "media"

    const-string v2, "previous"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 99
    :cond_1b3
    const-string v0, "(pause|play|resume|continue|unpause)( (the )?(music|song|track|video|playback|media))?|play pause"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c6

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "media"

    const-string v2, "playpause"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 100
    :cond_1c6
    const-string v0, "stop( (the )?(music|song|track|video|playback|media))?"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d9

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "media"

    const-string v2, "stop"

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 103
    :cond_1d9
    const-string v0, ".*(turn|switch|shut) off (the )?(screen|monitor|display)s?.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e9

    const-string v0, ".*(screen|monitor|display)s? off.*"

    .line 104
    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f2

    :cond_1e9
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "screenoff"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 105
    :cond_1f2
    const-string v0, ".*\\b(restart|reboot)\\b.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_203

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "restart"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 106
    :cond_203
    const-string v0, ".*\\b(shut ?down|shut off|turn off|power off|switch off|power down)\\b.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21c

    const-string v0, ".*(screen|monitor|sound|volume|music).*"

    .line 107
    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21c

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "shutdown"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 108
    :cond_21c
    const-string v0, ".*\\b(hibernate)\\b.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22d

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "hibernate"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 109
    :cond_22d
    const-string v0, ".*\\b(sleep|suspend)\\b.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23e

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "sleep"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 110
    :cond_23e
    const-string v0, ".*\\b(sign out|sign off|log ?off|log ?out)\\b.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24f

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "logoff"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 111
    :cond_24f
    const-string v0, "(unlock|sign ?in|log ?in|login)( (the |my )?(pc|computer|screen|it))?"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_260

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "unlock"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 112
    :cond_260
    const-string v0, "lock.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_271

    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "lock"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 115
    :cond_271
    const-string v0, "^(?:open|launch|start|run|go to|bring up|load)(?: up)? (.+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_28e

    .line 116
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "open"

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 118
    :cond_28e
    const-string v0, "^(?:close|quit|exit|kill|end|stop)(?: the)? (.+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_2ab

    .line 119
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v1, "close"

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 123
    :cond_2ab
    const-string v0, ".*\\b(status|online|on|running|awake|battery|cpu|memory|ram|uptime|alive|check|refresh|how is|how\'s)\\b.*"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2bc

    .line 124
    new-instance v0, Lcom/pcremote/app/Commands$Cmd;

    const-string v2, "status"

    invoke-direct {v0, v2, v1}, Lcom/pcremote/app/Commands$Cmd;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_2bc
    move-object v0, v1

    .line 126
    goto/16 :goto_6
.end method
