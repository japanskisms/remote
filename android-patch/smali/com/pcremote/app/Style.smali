.class public Lcom/pcremote/app/Style;
.super Ljava/lang/Object;
.source "Style.java"

# Modern look helpers: strips emoji from text shown on screen (including replies from the
# PC), medium-weight font, and rounded backgrounds with a touch ripple.


# Emoji and emoji-like symbols (pictographs, misc symbols, most dingbats, media-control
# symbols), with a following variation selector / joiner and spaces. Keeps ordinary
# symbols used on purpose: arrows, backspace (U+232B), return (U+21B5), the menu dots
# (U+22EE), the close cross (U+2715), check-free bullets and the status dot (U+25CF).
.field static final EMOJI:Ljava/lang/String; = "(?:[\\x{1F000}-\\x{1FAFF}\\x{2600}-\\x{26FF}\\x{2700}-\\x{2714}\\x{2716}-\\x{27BF}\\x{23E9}-\\x{23FE}\\x{27F3}\\x{2B50}\\x{2B55}\\x{2328}\\x{21BB}][\\x{FE0F}\\x{200D}]*)+ *"

.field static medium:Landroid/graphics/Typeface;


.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method


.method public static clean(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 3
    instance-of v0, p0, Ljava/lang/String;
    if-eqz v0, :keep
    :try_start
    move-object v0, p0
    check-cast v0, Ljava/lang/String;
    sget-object v1, Lcom/pcremote/app/Style;->EMOJI:Ljava/lang/String;
    const-string v2, ""
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :try_end
    .catch Ljava/lang/RuntimeException; {:try_start .. :try_end} :keep
    return-object v0
    :keep
    return-object p0
.end method


# Drop-in replacements for the calls that put text on screen.
.method public static setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .locals 0
    invoke-static {p1}, Lcom/pcremote/app/Style;->clean(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public static setMessage(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    .locals 0
    invoke-static {p1}, Lcom/pcremote/app/Style;->clean(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object p0
    return-object p0
.end method

.method public static setTitle(Landroid/app/AlertDialog$Builder;Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    .locals 0
    invoke-static {p1}, Lcom/pcremote/app/Style;->clean(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object p0
    return-object p0
.end method

.method public static makeToast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    .locals 0
    invoke-static {p1}, Lcom/pcremote/app/Style;->clean(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object p0
    return-object p0
.end method


.method public static medium()Landroid/graphics/Typeface;
    .locals 2
    sget-object v0, Lcom/pcremote/app/Style;->medium:Landroid/graphics/Typeface;
    if-nez v0, :done
    const-string v0, "sans-serif-medium"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v0
    sput-object v0, Lcom/pcremote/app/Style;->medium:Landroid/graphics/Typeface;
    :done
    return-object v0
.end method


# Rounded background with a light touch ripple.
.method public static background(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 3
    const v0, 0x30ffffff
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;
    const/4 v2, 0x0
    invoke-direct {v1, v0, p0, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-object v1
.end method

.method public static setDialogMessage(Landroid/app/AlertDialog;Ljava/lang/CharSequence;)V
    .locals 0
    invoke-static {p1}, Lcom/pcremote/app/Style;->clean(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V
    return-void
.end method
