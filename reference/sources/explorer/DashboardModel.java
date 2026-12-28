package explorer;

import android.app.Activity;
import android.app.Application;
import android.net.Uri;
import androidx.lifecycle.AndroidViewModel;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import explorer.DashboardModel;
import java.io.BufferedWriter;
import java.io.FileNotFoundException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* compiled from: DashboardModel.kt */
@Metadata(d1 = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\u001b\u001a\u00020\u001cH\u0002J\u0018\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u00102\u0006\u0010 \u001a\u00020!H\u0002J(\u0010\"\u001a\u00020\u001e2\n\b\u0002\u0010#\u001a\u0004\u0018\u00010$2\b\b\u0002\u0010%\u001a\u00020\u00162\n\b\u0002\u0010&\u001a\u0004\u0018\u00010\u0010J\u0006\u0010'\u001a\u00020\u001eJ\r\u0010(\u001a\u0004\u0018\u00010\u001e¢\u0006\u0002\u0010)J\u0010\u0010*\u001a\u00020\u001e2\b\u0010+\u001a\u0004\u0018\u00010,J\u0006\u0010-\u001a\u00020\u001eR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\n0\f¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0016\u0010\u000f\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00100\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0019\u0010\u0011\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00100\f¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000eR\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u00020\u0016X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0018\"\u0004\b\u0019\u0010\u001a¨\u0006."}, d2 = {"Lexplorer/DashboardModel;", "Landroidx/lifecycle/AndroidViewModel;", "app", "Landroid/app/Application;", "<init>", "(Landroid/app/Application;)V", "manager", "Lexplorer/SamsungHealthManager;", "mutable", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lexplorer/Snapshot;", "state", "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", "notice", "", "message", "getMessage", "scan", "Lkotlinx/coroutines/Job;", "pendingFull", "", "getPendingFull", "()Z", "setPendingFull", "(Z)V", "repository", "Lexplorer/HealthRepository;", "publish", "", "name", "p", "Lexplorer/Panel;", "refresh", "activity", "Landroid/app/Activity;", "outdoor", "category", "history", "cancel", "()Lkotlin/Unit;", "export", "uri", "Landroid/net/Uri;", "dismiss", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class DashboardModel extends AndroidViewModel {
    public static final int $stable = 8;
    private final SamsungHealthManager manager;
    private final StateFlow<String> message;
    private final MutableStateFlow<Snapshot> mutable;
    private final MutableStateFlow<String> notice;
    private boolean pendingFull;
    private Job scan;
    private final StateFlow<Snapshot> state;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DashboardModel(Application app) {
        super(app);
        Intrinsics.checkNotNullParameter(app, "app");
        this.manager = new SamsungHealthManager(app);
        this.mutable = StateFlowKt.MutableStateFlow(new Snapshot(null, null, null, null, null, false, false, false, 255, null));
        this.state = kotlinx.coroutines.flow.FlowKt.asStateFlow(this.mutable);
        this.notice = StateFlowKt.MutableStateFlow((Object) null);
        this.message = kotlinx.coroutines.flow.FlowKt.asStateFlow(this.notice);
        refresh$default(this, null, false, null, 7, null);
    }

    public final StateFlow<Snapshot> getState() {
        return this.state;
    }

    public final StateFlow<String> getMessage() {
        return this.message;
    }

    public final boolean getPendingFull() {
        return this.pendingFull;
    }

    public final void setPendingFull(boolean z) {
        this.pendingFull = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HealthRepository repository() {
        return new SamsungHealthRepository(this.manager.getStore(), ((Snapshot) this.state.getValue()).getConnection().getPermissions(), new Function1() { // from class: explorer.DashboardModel$$ExternalSyntheticLambda0
            public final Object invoke(Object obj) {
                return DashboardModel.repository$lambda$1(this.f$0, (Query) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit repository$lambda$1(DashboardModel this$0, Query q) {
        Object value;
        Snapshot snapshot;
        Intrinsics.checkNotNullParameter(q, "q");
        MutableStateFlow mutableStateFlow = this$0.mutable;
        do {
            value = mutableStateFlow.getValue();
            snapshot = (Snapshot) value;
        } while (!mutableStateFlow.compareAndSet(value, Snapshot.copy$default(snapshot, null, null, CollectionsKt.plus(snapshot.getQueries(), q), null, null, false, false, false, 251, null)));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void publish(String name, Panel p) {
        Object value;
        Snapshot snapshot;
        MutableStateFlow mutableStateFlow = this.mutable;
        do {
            value = mutableStateFlow.getValue();
            snapshot = (Snapshot) value;
        } while (!mutableStateFlow.compareAndSet(value, Snapshot.copy$default(snapshot, null, MapsKt.plus(snapshot.getPanels(), TuplesKt.to(name, p)), null, null, null, false, false, false, 253, null)));
    }

    public static /* synthetic */ void refresh$default(DashboardModel dashboardModel, Activity activity, boolean z, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            activity = null;
        }
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            str = null;
        }
        dashboardModel.refresh(activity, z, str);
    }

    public final void refresh(Activity activity, boolean outdoor, String category) {
        if (((Snapshot) this.state.getValue()).getBusy() || ((Snapshot) this.state.getValue()).getScanning()) {
            return;
        }
        this.mutable.setValue(new Snapshot(null, null, null, null, ((Snapshot) this.state.getValue()).getLastRefresh(), true, false, outdoor, 79, null));
        BuildersKt.launch$default(ViewModelKt.getViewModelScope((ViewModel) this), (CoroutineContext) null, (CoroutineStart) null, new C00181(activity, category, outdoor, null), 3, (Object) null);
    }

    /* compiled from: DashboardModel.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.DashboardModel$refresh$1", f = "DashboardModel.kt", i = {}, l = {63, 67}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.DashboardModel$refresh$1, reason: invalid class name and case insensitive filesystem */
    static final class C00181 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Activity $activity;
        final /* synthetic */ String $category;
        final /* synthetic */ boolean $outdoor;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00181(Activity activity, String str, boolean z, Continuation<? super C00181> continuation) {
            super(2, continuation);
            this.$activity = activity;
            this.$category = str;
            this.$outdoor = z;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return DashboardModel.this.new C00181(this.$activity, this.$category, this.$outdoor, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:104:0x01b9 A[SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:24:0x008e A[Catch: all -> 0x027a, Exception -> 0x027e, TRY_LEAVE, TryCatch #4 {Exception -> 0x027e, all -> 0x027a, blocks: (B:19:0x004d, B:20:0x0059, B:22:0x0084, B:24:0x008e, B:33:0x011e, B:34:0x0130, B:36:0x0136, B:37:0x0156), top: B:98:0x004d }] */
        /* JADX WARN: Removed duplicated region for block: B:33:0x011e A[Catch: all -> 0x027a, Exception -> 0x027e, TRY_ENTER, TryCatch #4 {Exception -> 0x027e, all -> 0x027a, blocks: (B:19:0x004d, B:20:0x0059, B:22:0x0084, B:24:0x008e, B:33:0x011e, B:34:0x0130, B:36:0x0136, B:37:0x0156), top: B:98:0x004d }] */
        /* JADX WARN: Removed duplicated region for block: B:46:0x019a A[Catch: all -> 0x0023, Exception -> 0x0026, TryCatch #1 {all -> 0x0023, blocks: (B:7:0x0016, B:41:0x0177, B:43:0x018f, B:57:0x01bc, B:58:0x01c3, B:46:0x019a, B:47:0x019e, B:49:0x01a4, B:73:0x0280, B:74:0x028c, B:8:0x001c, B:15:0x002f), top: B:96:0x0009 }] */
        /* JADX WARN: Removed duplicated region for block: B:49:0x01a4 A[Catch: all -> 0x0023, Exception -> 0x0026, TryCatch #1 {all -> 0x0023, blocks: (B:7:0x0016, B:41:0x0177, B:43:0x018f, B:57:0x01bc, B:58:0x01c3, B:46:0x019a, B:47:0x019e, B:49:0x01a4, B:73:0x0280, B:74:0x028c, B:8:0x001c, B:15:0x002f), top: B:96:0x0009 }] */
        /* JADX WARN: Removed duplicated region for block: B:57:0x01bc A[Catch: all -> 0x0023, Exception -> 0x0026, TryCatch #1 {all -> 0x0023, blocks: (B:7:0x0016, B:41:0x0177, B:43:0x018f, B:57:0x01bc, B:58:0x01c3, B:46:0x019a, B:47:0x019e, B:49:0x01a4, B:73:0x0280, B:74:0x028c, B:8:0x001c, B:15:0x002f), top: B:96:0x0009 }] */
        /* JADX WARN: Removed duplicated region for block: B:64:0x0220 A[LOOP:2: B:62:0x021a->B:64:0x0220, LOOP_END] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r31) throws java.lang.Throwable {
            /*
                Method dump skipped, instructions count: 1008
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.DashboardModel.C00181.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* compiled from: DashboardModel.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.DashboardModel$refresh$1$3", f = "DashboardModel.kt", i = {}, l = {67}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.DashboardModel$refresh$1$3, reason: invalid class name */
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ boolean $outdoor;
            int label;
            final /* synthetic */ DashboardModel this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(DashboardModel dashboardModel, boolean z, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = dashboardModel;
                this.$outdoor = z;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, this.$outdoor, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            /* compiled from: DashboardModel.kt */
            @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
            /* renamed from: explorer.DashboardModel$refresh$1$3$1, reason: invalid class name and collision with other inner class name */
            /* synthetic */ class C00001 extends FunctionReferenceImpl implements Function2<String, Panel, Unit> {
                C00001(Object obj) {
                    super(2, obj, DashboardModel.class, "publish", "publish(Ljava/lang/String;Lexplorer/Panel;)V", 0);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                    invoke((String) p1, (Panel) p2);
                    return Unit.INSTANCE;
                }

                public final void invoke(String p0, Panel p1) {
                    Intrinsics.checkNotNullParameter(p0, "p0");
                    Intrinsics.checkNotNullParameter(p1, "p1");
                    ((DashboardModel) this.receiver).publish(p0, p1);
                }
            }

            public final Object invokeSuspend(Object $result) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                switch (this.label) {
                    case 0:
                        ResultKt.throwOnFailure($result);
                        this.label = 1;
                        if (this.this$0.repository().refresh(this.$outdoor, new C00001(this.this$0), (Continuation) this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        break;
                    case 1:
                        ResultKt.throwOnFailure($result);
                        break;
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                return Unit.INSTANCE;
            }
        }
    }

    public final void history() {
        Object value;
        if (((Snapshot) this.state.getValue()).getScanning() || ((Snapshot) this.state.getValue()).getBusy()) {
            return;
        }
        MutableStateFlow mutableStateFlow = this.mutable;
        do {
            value = mutableStateFlow.getValue();
        } while (!mutableStateFlow.compareAndSet(value, Snapshot.copy$default((Snapshot) value, null, null, null, null, null, false, true, false, 191, null)));
        this.scan = BuildersKt.launch$default(ViewModelKt.getViewModelScope((ViewModel) this), (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass2(null), 3, (Object) null);
    }

    /* compiled from: DashboardModel.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.DashboardModel$history$2", f = "DashboardModel.kt", i = {}, l = {90}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.DashboardModel$history$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return DashboardModel.this.new AnonymousClass2(continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r2v0, types: [int] */
        /* JADX WARN: Type inference failed for: r2v1 */
        /* JADX WARN: Type inference failed for: r2v2 */
        /* JADX WARN: Type inference failed for: r2v3 */
        /* JADX WARN: Type inference failed for: r2v6, types: [explorer.DashboardModel] */
        public final Object invokeSuspend(Object $result) {
            Object value;
            Object value2;
            MutableStateFlow mutableStateFlow;
            Object value3;
            Object value4;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            ?? r2 = this.label;
            MutableStateFlow mutableStateFlow2 = "History";
            try {
                try {
                    switch (r2) {
                        case 0:
                            ResultKt.throwOnFailure($result);
                            this.label = 1;
                            if (BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass1(DashboardModel.this, null), (Continuation) this) != coroutine_suspended) {
                                break;
                            } else {
                                return coroutine_suspended;
                            }
                        case 1:
                            ResultKt.throwOnFailure($result);
                            break;
                        default:
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    do {
                        value4 = mutableStateFlow.getValue();
                    } while (!mutableStateFlow.compareAndSet(value4, Snapshot.copy$default((Snapshot) value4, null, null, null, null, null, false, false, false, 191, null)));
                } catch (CancellationException e) {
                    DashboardModel.this.publish(mutableStateFlow2, new Panel(CollectionsKt.listOf(new Metric(mutableStateFlow2, "Cancelled", Status.UNKNOWN)), null, null, null, null, null, false, null, 254, null));
                    MutableStateFlow mutableStateFlow3 = DashboardModel.this.mutable;
                    do {
                        value2 = mutableStateFlow3.getValue();
                    } while (!mutableStateFlow3.compareAndSet(value2, Snapshot.copy$default((Snapshot) value2, null, null, null, null, null, false, false, false, 191, null)));
                    return Unit.INSTANCE;
                } catch (Exception e2) {
                    DashboardModel.this.publish(mutableStateFlow2, new Panel(CollectionsKt.listOf(SamsungHealthRepositoryKt.errorRow(mutableStateFlow2, e2)), null, null, null, null, null, false, null, 254, null));
                    MutableStateFlow mutableStateFlow4 = DashboardModel.this.mutable;
                    do {
                        value = mutableStateFlow4.getValue();
                    } while (!mutableStateFlow4.compareAndSet(value, Snapshot.copy$default((Snapshot) value, null, null, null, null, null, false, false, false, 191, null)));
                    return Unit.INSTANCE;
                }
                return Unit.INSTANCE;
            } finally {
                mutableStateFlow = DashboardModel.this.mutable;
                do {
                    value3 = mutableStateFlow.getValue();
                } while (!mutableStateFlow.compareAndSet(value3, Snapshot.copy$default((Snapshot) value3, null, null, null, null, null, false, false, false, 191, null)));
            }
        }

        /* compiled from: DashboardModel.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.DashboardModel$history$2$1", f = "DashboardModel.kt", i = {}, l = {90}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.DashboardModel$history$2$1, reason: invalid class name */
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ DashboardModel this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(DashboardModel dashboardModel, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = dashboardModel;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final Unit invokeSuspend$lambda$0(DashboardModel this$0, Panel it) {
                this$0.publish("History", it);
                return Unit.INSTANCE;
            }

            public final Object invokeSuspend(Object $result) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                switch (this.label) {
                    case 0:
                        ResultKt.throwOnFailure($result);
                        HealthRepository healthRepositoryRepository = this.this$0.repository();
                        final DashboardModel dashboardModel = this.this$0;
                        this.label = 1;
                        if (healthRepositoryRepository.history(new Function1() { // from class: explorer.DashboardModel$history$2$1$$ExternalSyntheticLambda0
                            public final Object invoke(Object obj) {
                                return DashboardModel.AnonymousClass2.AnonymousClass1.invokeSuspend$lambda$0(dashboardModel, (Panel) obj);
                            }
                        }, (Continuation) this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        break;
                    case 1:
                        ResultKt.throwOnFailure($result);
                        break;
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                return Unit.INSTANCE;
            }
        }
    }

    public final Unit cancel() {
        Job job = this.scan;
        if (job == null) {
            return null;
        }
        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        return Unit.INSTANCE;
    }

    public final void export(Uri uri) {
        boolean full = this.pendingFull;
        this.pendingFull = false;
        if (uri == null) {
            return;
        }
        Snapshot snapshot = (Snapshot) this.state.getValue();
        BuildersKt.launch$default(ViewModelKt.getViewModelScope((ViewModel) this), Dispatchers.getIO(), (CoroutineStart) null, new AnonymousClass1(uri, snapshot, full, null), 2, (Object) null);
    }

    /* compiled from: DashboardModel.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.DashboardModel$export$1", f = "DashboardModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.DashboardModel$export$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $full;
        final /* synthetic */ Snapshot $snapshot;
        final /* synthetic */ Uri $uri;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Uri uri, Snapshot snapshot, boolean z, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$uri = uri;
            this.$snapshot = snapshot;
            this.$full = z;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return DashboardModel.this.new AnonymousClass1(this.$uri, this.$snapshot, this.$full, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws FileNotFoundException {
            String str;
            OutputStream outputStreamOpenOutputStream;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    MutableStateFlow mutableStateFlow = DashboardModel.this.notice;
                    try {
                        outputStreamOpenOutputStream = DashboardModel.this.getApplication().getContentResolver().openOutputStream(this.$uri, "wt");
                    } catch (Exception e) {
                        str = "Export failed · " + e.getClass().getSimpleName();
                    }
                    if (outputStreamOpenOutputStream == null) {
                        throw new IllegalStateException("Required value was null.".toString());
                    }
                    Writer outputStreamWriter = new OutputStreamWriter(outputStreamOpenOutputStream, Charsets.UTF_8);
                    BufferedWriter bufferedWriter = outputStreamWriter instanceof BufferedWriter ? (BufferedWriter) outputStreamWriter : new BufferedWriter(outputStreamWriter, 8192);
                    try {
                        HealthDataExporter.INSTANCE.write(this.$snapshot, this.$full, bufferedWriter);
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(bufferedWriter, (Throwable) null);
                        str = "JSON saved";
                        mutableStateFlow.setValue(str);
                        return Unit.INSTANCE;
                    } finally {
                    }
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final void dismiss() {
        this.notice.setValue((Object) null);
    }
}
