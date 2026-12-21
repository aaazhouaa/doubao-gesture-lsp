.class public Lswipe/SwipeSettingsUI$AppPickerHelper;
.super Ljava/lang/Object;
.source "SwipeSettingsUI.java"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lswipe/SwipeSettingsUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppPickerHelper"
.end annotation


# instance fields
.field private final adapter:Landroid/widget/ArrayAdapter;

.field private final allLabels:Ljava/util/ArrayList;

.field private final allPkgs:Ljava/util/ArrayList;

.field private final cmdEt:Landroid/widget/EditText;

.field private final curPkgs:Ljava/util/ArrayList;

.field public dlg:Landroid/app/Dialog;

.field private final iconEt:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Ljava/util/ArrayList;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 2026
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2027
    iput-object p1, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->allLabels:Ljava/util/ArrayList;

    .line 2028
    iput-object p2, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->allPkgs:Ljava/util/ArrayList;

    .line 2029
    iput-object p3, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->adapter:Landroid/widget/ArrayAdapter;

    .line 2030
    iput-object p4, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->curPkgs:Ljava/util/ArrayList;

    .line 2031
    iput-object p5, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->cmdEt:Landroid/widget/EditText;

    .line 2032
    iput-object p6, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->iconEt:Landroid/widget/EditText;

    .line 2033
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 9

    .line 2040
    iget-object v0, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->adapter:Landroid/widget/ArrayAdapter;

    .line 2041
    if-eqz v0, :cond_6

    iget-object v1, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->allLabels:Ljava/util/ArrayList;

    if-eqz v1, :cond_6

    iget-object v2, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->allPkgs:Ljava/util/ArrayList;

    if-eqz v2, :cond_6

    iget-object v3, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->curPkgs:Ljava/util/ArrayList;

    if-nez v3, :cond_0

    goto :goto_2

    .line 2044
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, ""

    .line 2045
    :goto_0
    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    .line 2046
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 2047
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 2048
    if-gtz v4, :cond_2

    .line 2049
    return-void

    .line 2051
    :cond_2
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_5

    .line 2052
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 2053
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 2054
    if-eqz v6, :cond_4

    if-eqz v7, :cond_4

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 2055
    :cond_3
    invoke-virtual {v0, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 2056
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2051
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 2059
    :cond_5
    return-void

    .line 2042
    :cond_6
    :goto_2
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2063
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 2068
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->dlg:Landroid/app/Dialog;

    .line 2069
    if-eqz p1, :cond_0

    .line 2070
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 2072
    :cond_0
    iget-object p1, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->curPkgs:Ljava/util/ArrayList;

    .line 2073
    if-eqz p1, :cond_4

    if-ltz p3, :cond_4

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge p3, p2, :cond_4

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_1

    goto :goto_1

    .line 2076
    :cond_1
    iget-object p2, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->cmdEt:Landroid/widget/EditText;

    .line 2077
    if-eqz p2, :cond_2

    .line 2078
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "app:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2079
    sget-object p2, Lswipe/SwipeSettingsUI;->appPickerLabelEt:Landroid/widget/EditText;

    .line 2080
    if-eqz p2, :cond_2

    .line 2082
    :try_start_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p3

    .line 2083
    const/4 p4, 0x0

    invoke-virtual {p3, p1, p4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2085
    goto :goto_0

    .line 2084
    :catchall_0
    move-exception p2

    .line 2088
    :cond_2
    :goto_0
    iget-object p2, p0, Lswipe/SwipeSettingsUI$AppPickerHelper;->iconEt:Landroid/widget/EditText;

    .line 2089
    if-eqz p2, :cond_3

    .line 2090
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "pkg:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2091
    sget-object p1, Lswipe/SwipeSettingsUI;->toolbarIconStateText:Landroid/widget/TextView;

    .line 2092
    if-eqz p1, :cond_3

    .line 2093
    const-string p2, "\u6309\u94ae\u56fe\u6807\uff08\u5df2\u8bbe\u7f6e\uff09"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2096
    :cond_3
    return-void

    .line 2074
    :cond_4
    :goto_1
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2100
    return-void
.end method
