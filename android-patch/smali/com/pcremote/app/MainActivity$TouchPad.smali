.class final Lcom/pcremote/app/MainActivity$TouchPad;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pcremote/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "TouchPad"
.end annotation


# instance fields
.field downAt:J

.field dragging:Z

.field final flush:Ljava/lang/Runnable;

.field ignoreUntilUp:Z

.field lastX:F

.field lastY:F

.field maxPointers:I

.field moveX:F

.field moveY:F

.field moved:Z

.field final paint:Landroid/graphics/Paint;

.field final pc:Lcom/pcremote/app/MainActivity$Pc;

.field final rect:Landroid/graphics/RectF;

.field scrollX:F

.field scrollY:F

.field speed:F

.field startX:F

.field startY:F

.field final synthetic this$0:Lcom/pcremote/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/pcremote/app/MainActivity;Landroid/content/Context;Lcom/pcremote/app/MainActivity$Pc;)V
    .registers 6

    .prologue
    .line 1083
    iput-object p1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    .line 1084
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1055
    const/high16 v0, 0x40000000    # 2.0f

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->speed:F

    .line 1061
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    .line 1062
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->rect:Landroid/graphics/RectF;

    .line 1064
    new-instance v0, Lcom/pcremote/app/MainActivity$TouchPad$1;

    invoke-direct {v0, p0}, Lcom/pcremote/app/MainActivity$TouchPad$1;-><init>(Lcom/pcremote/app/MainActivity$TouchPad;)V

    iput-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->flush:Ljava/lang/Runnable;

    .line 1085
    iput-object p3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->pc:Lcom/pcremote/app/MainActivity$Pc;

    .line 1086
    return-void
.end method


# virtual methods
.method avgX(Landroid/view/MotionEvent;)F
    .registers 5

    .prologue
    .line 1181
    const/4 v1, 0x0

    .line 1182
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ge v0, v2, :cond_10

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1183
    :cond_10
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    int-to-float v0, v0

    div-float v0, v1, v0

    return v0
.end method

.method avgY(Landroid/view/MotionEvent;)F
    .registers 5

    .prologue
    .line 1187
    const/4 v1, 0x0

    .line 1188
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ge v0, v2, :cond_10

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1189
    :cond_10
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    int-to-float v0, v0

    div-float v0, v1, v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .prologue
    .line 1090
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1091
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->flush:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1092
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 1096
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1097
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v0, v0, Lcom/pcremote/app/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->flush:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1098
    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->dragging:Z

    if-eqz v0, :cond_16

    const-string v0, "up"

    invoke-virtual {p0, v0, v2, v2}, Lcom/pcremote/app/MainActivity$TouchPad;->send(Ljava/lang/String;II)V

    .line 1099
    :cond_16
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .prologue
    const/16 v6, 0x18

    const/16 v4, 0x14

    const/4 v3, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    .line 1112
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/pcremote/app/MainActivity;->CARD:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1113
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->rect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1114
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v1, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v2, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1115
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    sget v1, Lcom/pcremote/app/MainActivity;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1116
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1117
    iget-object v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    const/16 v2, 0xf

    invoke-virtual {v1, v2}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1118
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    .line 1119
    const-string v1, "Touchpad"

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v3, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v0, v3

    iget-object v4, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1120
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    const/16 v3, 0xd

    invoke-virtual {v2, v3}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1121
    const-string v1, "Slide = move \u00b7 Tap = click"

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v0

    iget-object v4, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1122
    const-string v1, "Two-finger tap = right click"

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    invoke-virtual {v3, v6}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v0

    iget-object v4, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1123
    const-string v1, "Two fingers = scroll"

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    iget-object v3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1124
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11

    .prologue
    const/high16 v6, 0x40400000    # 3.0f

    const/4 v4, 0x0

    const/4 v8, 0x1

    .line 1128
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    .line 1129
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_122

    .line 1176
    :cond_f
    :goto_f
    :pswitch_f
    return v8

    .line 1131
    :pswitch_10
    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v8}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1132
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->startX:F

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastX:F

    .line 1133
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->startY:F

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastY:F

    .line 1134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->downAt:J

    .line 1135
    iput v8, p0, Lcom/pcremote/app/MainActivity$TouchPad;->maxPointers:I

    .line 1136
    iput-boolean v4, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moved:Z

    .line 1137
    iput-boolean v4, p0, Lcom/pcremote/app/MainActivity$TouchPad;->ignoreUntilUp:Z

    goto :goto_f

    .line 1140
    :pswitch_34
    iget v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->maxPointers:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->maxPointers:I

    .line 1141
    invoke-virtual {p0, p1}, Lcom/pcremote/app/MainActivity$TouchPad;->avgX(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastX:F

    .line 1142
    invoke-virtual {p0, p1}, Lcom/pcremote/app/MainActivity$TouchPad;->avgY(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastY:F

    goto :goto_f

    .line 1145
    :pswitch_49
    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->ignoreUntilUp:Z

    if-nez v0, :cond_f

    .line 1146
    if-le v2, v8, :cond_9e

    invoke-virtual {p0, p1}, Lcom/pcremote/app/MainActivity$TouchPad;->avgX(Landroid/view/MotionEvent;)F

    move-result v0

    move v1, v0

    :goto_54
    if-le v2, v8, :cond_a4

    invoke-virtual {p0, p1}, Lcom/pcremote/app/MainActivity$TouchPad;->avgY(Landroid/view/MotionEvent;)F

    move-result v0

    .line 1147
    :goto_5a
    iget v3, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastX:F

    sub-float v3, v1, v3

    iget v4, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastY:F

    sub-float v4, v0, v4

    .line 1148
    iput v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastX:F

    .line 1149
    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->lastY:F

    .line 1150
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->startX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v5, p0, Lcom/pcremote/app/MainActivity$TouchPad;->startY:F

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Lcom/pcremote/app/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_8c

    iput-boolean v8, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moved:Z

    .line 1151
    :cond_8c
    if-le v2, v8, :cond_a9

    .line 1152
    iget v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->scrollY:F

    mul-float v1, v4, v6

    add-float/2addr v0, v1

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->scrollY:F

    .line 1153
    iget v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->scrollX:F

    mul-float v1, v3, v6

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->scrollX:F

    goto/16 :goto_f

    .line 1146
    :cond_9e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    move v1, v0

    goto :goto_54

    :cond_a4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    goto :goto_5a

    .line 1155
    :cond_a9
    float-to-double v0, v3

    float-to-double v6, v4

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 1156
    iget v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->speed:F

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v5, 0x41c80000    # 25.0f

    div-float/2addr v0, v5

    add-float/2addr v0, v2

    mul-float/2addr v0, v1

    .line 1157
    iget v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moveX:F

    mul-float v2, v3, v0

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moveX:F

    .line 1158
    iget v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moveY:F

    mul-float/2addr v0, v4

    invoke-virtual {p0}, Lcom/pcremote/app/MainActivity$TouchPad;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moveY:F

    goto/16 :goto_f

    .line 1164
    :pswitch_e4
    iput-boolean v8, p0, Lcom/pcremote/app/MainActivity$TouchPad;->ignoreUntilUp:Z

    .line 1165
    iget v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->maxPointers:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_f

    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moved:Z

    if-nez v0, :cond_f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/pcremote/app/MainActivity$TouchPad;->downAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-gez v0, :cond_f

    .line 1166
    const-string v0, "right"

    invoke-virtual {p0, v0, v4, v4}, Lcom/pcremote/app/MainActivity$TouchPad;->send(Ljava/lang/String;II)V

    .line 1167
    const/4 v0, 0x3

    iput v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->maxPointers:I

    goto/16 :goto_f

    .line 1171
    :pswitch_106
    iget v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->maxPointers:I

    if-ne v0, v8, :cond_f

    iget-boolean v0, p0, Lcom/pcremote/app/MainActivity$TouchPad;->moved:Z

    if-nez v0, :cond_f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/pcremote/app/MainActivity$TouchPad;->downAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa

    cmp-long v0, v0, v2

    if-gez v0, :cond_f

    .line 1172
    const-string v0, "left"

    invoke-virtual {p0, v0, v4, v4}, Lcom/pcremote/app/MainActivity$TouchPad;->send(Ljava/lang/String;II)V

    goto/16 :goto_f

    .line 1129
    :pswitch_data_122
    .packed-switch 0x0
        :pswitch_10
        :pswitch_106
        :pswitch_49
        :pswitch_f
        :pswitch_f
        :pswitch_34
        :pswitch_e4
    .end packed-switch
.end method

.method send(Ljava/lang/String;II)V
    .registers 8

    .prologue
    .line 1103
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1104
    const-string v1, "x"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1105
    const-string v1, "y"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1106
    iget-object v1, p0, Lcom/pcremote/app/MainActivity$TouchPad;->this$0:Lcom/pcremote/app/MainActivity;

    iget-object v2, p0, Lcom/pcremote/app/MainActivity$TouchPad;->pc:Lcom/pcremote/app/MainActivity$Pc;

    const-string v3, "mouse"

    invoke-virtual {v1, v2, v3, p1, v0}, Lcom/pcremote/app/MainActivity;->fire(Lcom/pcremote/app/MainActivity$Pc;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_19

    .line 1108
    :goto_18
    return-void

    .line 1107
    :catch_19
    move-exception v0

    goto :goto_18
.end method
