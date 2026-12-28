.class final Lexplorer/YearKt$YearScreen$10$1$older$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$10$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/util/List<",
        "+",
        "Ljava/time/YearMonth;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$10$1$older$1\n+ 2 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 5 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n18#2:5558\n11546#3,9:5559\n13472#3:5568\n13473#3:5571\n11555#3:5572\n1#4:5569\n1#4:5570\n1056#5:5573\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$10$1$older$1\n*L\n357#1:5558\n357#1:5559,9\n357#1:5568\n357#1:5571\n357#1:5572\n357#1:5570\n360#1:5573\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Ljava/time/YearMonth;",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "explorer.YearKt$YearScreen$10$1$older$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $months:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/time/YearMonth;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/time/YearMonth;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$10$1$older$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$10$1$older$1;->$app:Landroid/content/Context;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$10$1$older$1;->$months:Ljava/util/List;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lexplorer/YearKt$YearScreen$10$1$older$1;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$10$1$older$1;->$app:Landroid/content/Context;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$10$1$older$1;->$months:Ljava/util/List;

    invoke-direct {v0, v1, v2, p2}, Lexplorer/YearKt$YearScreen$10$1$older$1;-><init>(Landroid/content/Context;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/YearKt$YearScreen$10$1$older$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$10$1$older$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Ljava/time/YearMonth;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$10$1$older$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$YearScreen$10$1$older$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$YearScreen$10$1$older$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 356
    iget v0, v1, Lexplorer/YearKt$YearScreen$10$1$older$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v0, v1, Lexplorer/YearKt$YearScreen$10$1$older$1;->L$0:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    .line 357
    .local v3, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    new-instance v0, Ljava/io/File;

    iget-object v4, v1, Lexplorer/YearKt$YearScreen$10$1$older$1;->$app:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v5, "no_backup/workout-cache-v1"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .local v0, "$this$orEmpty$iv":[Ljava/lang/Object;
    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$orEmpty":I
    const/4 v5, 0x0

    if-nez v0, :cond_0

    new-array v6, v5, [Ljava/lang/String;

    move-object v0, v6

    .line 357
    .end local v4    # "$i$f$orEmpty":I
    .local v0, "$this$mapNotNull$iv":[Ljava/lang/Object;
    :cond_0
    iget-object v4, v1, Lexplorer/YearKt$YearScreen$10$1$older$1;->$months:Ljava/util/List;

    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$mapNotNull":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v0, "$this$mapNotNullTo$iv$iv":[Ljava/lang/Object;
    .local v7, "destination$iv$iv":Ljava/util/Collection;
    const/4 v8, 0x0

    .line 5567
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v0

    .end local v0    # "$this$mapNotNullTo$iv$iv":[Ljava/lang/Object;
    .local v9, "$this$forEach$iv$iv$iv":[Ljava/lang/Object;
    const/4 v10, 0x0

    .line 5568
    .local v10, "$i$f$forEach":I
    array-length v11, v9

    move v12, v5

    :goto_0
    if-ge v12, v11, :cond_7

    aget-object v0, v9, v12

    .local v0, "element$iv$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 5567
    .local v13, "$i$a$-forEach-ArraysKt___ArraysKt$mapNotNullTo$1$iv$iv":I
    nop

    .local v0, "name":Ljava/lang/String;
    const/4 v14, 0x0

    .line 358
    .local v14, "$i$a$-mapNotNull-YearKt$YearScreen$10$1$older$1$1":I
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v15

    const/16 v5, 0xb

    const/4 v1, 0x0

    if-ne v15, v5, :cond_5

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v5, ".zip"

    const/4 v15, 0x2

    move-object/from16 v16, v2

    const/4 v2, 0x0

    .end local v2    # "$result":Ljava/lang/Object;
    .local v16, "$result":Ljava/lang/Object;
    invoke-static {v0, v5, v2, v15, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_3

    .line 359
    :cond_1
    :try_start_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 5569
    const/4 v5, 0x0

    .line 359
    .local v5, "$i$a$-runCatching-YearKt$YearScreen$10$1$older$1$1$1":I
    const/4 v15, 0x7

    invoke-static {v0, v15}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Ljava/time/YearMonth;->parse(Ljava/lang/CharSequence;)Ljava/time/YearMonth;

    move-result-object v15

    .end local v0    # "name":Ljava/lang/String;
    .end local v5    # "$i$a$-runCatching-YearKt$YearScreen$10$1$older$1$1$1":I
    invoke-static {v15}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v0, v1

    :cond_2
    check-cast v0, Ljava/time/YearMonth;

    if-eqz v0, :cond_4

    move-object v5, v0

    .line 5569
    .local v5, "it":Ljava/time/YearMonth;
    const/4 v15, 0x0

    .line 359
    .local v15, "$i$a$-takeIf-YearKt$YearScreen$10$1$older$1$1$2":I
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v1, v17

    check-cast v1, Ljava/time/YearMonth;

    invoke-virtual {v5, v1}, Ljava/time/YearMonth;->compareTo(Ljava/time/YearMonth;)I

    move-result v1

    if-gez v1, :cond_3

    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    move v1, v2

    .end local v5    # "it":Ljava/time/YearMonth;
    .end local v15    # "$i$a$-takeIf-YearKt$YearScreen$10$1$older$1$1$2":I
    :goto_2
    if-eqz v1, :cond_4

    move-object v1, v0

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    goto :goto_4

    .line 358
    .end local v16    # "$result":Ljava/lang/Object;
    .restart local v0    # "name":Ljava/lang/String;
    .restart local v2    # "$result":Ljava/lang/Object;
    :cond_5
    move-object/from16 v16, v2

    const/4 v2, 0x0

    .end local v0    # "name":Ljava/lang/String;
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v16    # "$result":Ljava/lang/Object;
    :goto_3
    const/4 v1, 0x0

    .line 5567
    .end local v14    # "$i$a$-mapNotNull-YearKt$YearScreen$10$1$older$1$1":I
    :goto_4
    if-eqz v1, :cond_6

    move-object v0, v1

    .line 5570
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 5567
    .local v1, "$i$a$-let-ArraysKt___ArraysKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 5568
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-ArraysKt___ArraysKt$mapNotNullTo$1$1$iv$iv":I
    .end local v13    # "$i$a$-forEach-ArraysKt___ArraysKt$mapNotNullTo$1$iv$iv":I
    :cond_6
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p0

    move v5, v2

    move-object/from16 v2, v16

    goto :goto_0

    .line 5571
    .end local v16    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    :cond_7
    move-object/from16 v16, v2

    .line 5572
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v9    # "$this$forEach$iv$iv$iv":[Ljava/lang/Object;
    .end local v10    # "$i$f$forEach":I
    .restart local v16    # "$result":Ljava/lang/Object;
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$i$f$mapNotNullTo":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 5559
    nop

    .end local v6    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 360
    .local v0, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 5573
    .local v1, "$i$f$sortedBy":I
    new-instance v2, Lexplorer/YearKt$YearScreen$10$1$older$1$invokeSuspend$$inlined$sortedBy$1;

    invoke-direct {v2}, Lexplorer/YearKt$YearScreen$10$1$older$1$invokeSuspend$$inlined$sortedBy$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 360
    .end local v0    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedBy":I
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
