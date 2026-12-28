package explorer;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import androidx.activity.ComponentActivity;
import androidx.activity.EdgeToEdge;
import androidx.activity.SystemBarStyle;
import androidx.activity.compose.ActivityResultRegistryKt;
import androidx.activity.compose.BackHandlerKt;
import androidx.activity.compose.ComponentActivityKt;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.layout.WindowInsetsPadding_androidKt;
import androidx.compose.foundation.lazy.LazyDslKt;
import androidx.compose.foundation.lazy.LazyItemScope;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.material3.AndroidAlertDialog_androidKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.ColorSchemeKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.MaterialThemeKt;
import androidx.compose.material3.Shapes;
import androidx.compose.material3.SurfaceKt;
import androidx.compose.material3.Typography;
import androidx.compose.material3.pulltorefresh.PullToRefreshKt;
import androidx.compose.material3.pulltorefresh.PullToRefreshState;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionContext;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.saveable.RememberSaveableKt;
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.window.DialogProperties;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ViewModelLazy;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import androidx.lifecycle.compose.FlowExtKt;
import androidx.lifecycle.viewmodel.CreationExtras;
import explorer.MainActivity;
import java.util.List;
import kotlin.Lazy;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.reflect.KFunction;
import kotlin.text.StringsKt;

/* compiled from: MainActivity.kt */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rH\u0014R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u000e²\u0006\n\u0010\u000f\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\n\u0010\u0011\u001a\u00020\u0012X\u008a\u0084\u0002²\u0006\f\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u008a\u0084\u0002²\u0006\n\u0010\u0015\u001a\u00020\u0010X\u008a\u008e\u0002"}, d2 = {"Lexplorer/MainActivity;", "Landroidx/activity/ComponentActivity;", "<init>", "()V", "model", "Lexplorer/DashboardModel;", "getModel", "()Lexplorer/DashboardModel;", "model$delegate", "Lkotlin/Lazy;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "app_debug", "explorerOpen", "", "state", "Lexplorer/Snapshot;", "message", "", "choose"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class MainActivity extends ComponentActivity {
    public static final int $stable = 8;

    /* renamed from: model$delegate, reason: from kotlin metadata */
    private final Lazy model;

    /* JADX WARN: Multi-variable type inference failed */
    protected void onActivityResult(int i, int i2, Intent intent) {
        if (i == 13654) {
            YearKt.racePhotoResult(i2, intent);
            return;
        }
        if (i == 13653) {
            if (i2 != -1 || intent == null) {
                return;
            }
            YearKt.saveRecovery(this, intent);
            return;
        }
        if (i == 13652) {
            if (i2 != -1 || intent == null) {
                return;
            }
            YearKt.writePlanGuide(this, intent);
            return;
        }
        if (i != 13651) {
            super.onActivityResult(i, i2, intent);
        } else {
            if (i2 != -1 || intent == null) {
                return;
            }
            YearKt.receivePlan(intent);
        }
    }

    public MainActivity() {
        final MainActivity mainActivity = this;
        final Function0 function0 = null;
        this.model = new ViewModelLazy(Reflection.getOrCreateKotlinClass(DashboardModel.class), new Function0<ViewModelStore>() { // from class: explorer.MainActivity$special$$inlined$viewModels$default$2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* renamed from: invoke, reason: merged with bridge method [inline-methods] */
            public final ViewModelStore m20invoke() {
                return mainActivity.getViewModelStore();
            }
        }, new Function0<ViewModelProvider.Factory>() { // from class: explorer.MainActivity$special$$inlined$viewModels$default$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* renamed from: invoke, reason: merged with bridge method [inline-methods] */
            public final ViewModelProvider.Factory m19invoke() {
                return mainActivity.getDefaultViewModelProviderFactory();
            }
        }, new Function0<CreationExtras>() { // from class: explorer.MainActivity$special$$inlined$viewModels$default$3
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* renamed from: invoke, reason: merged with bridge method [inline-methods] */
            public final CreationExtras m21invoke() {
                CreationExtras creationExtras;
                Function0 function02 = function0;
                return (function02 == null || (creationExtras = (CreationExtras) function02.invoke()) == null) ? mainActivity.getDefaultViewModelCreationExtras() : creationExtras;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final DashboardModel getModel() {
        return (DashboardModel) this.model.getValue();
    }

    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable$default(this, (SystemBarStyle) null, (SystemBarStyle) null, 3, (Object) null);
        ComponentActivityKt.setContent$default(this, (CompositionContext) null, ComposableLambdaKt.composableLambdaInstance(694044931, true, new AnonymousClass1()), 1, (Object) null);
    }

    /* compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.MainActivity$onCreate$1, reason: invalid class name */
    static final class AnonymousClass1 implements Function2<Composer, Integer, Unit> {
        AnonymousClass1() {
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) throws NumberFormatException {
            invoke((Composer) p1, ((Number) p2).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final MutableState invoke$lambda$1$lambda$0() {
            return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
        }

        private static final boolean invoke$lambda$2(MutableState<Boolean> mutableState) {
            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
        }

        private static final void invoke$lambda$3(MutableState<Boolean> mutableState, boolean z) {
            mutableState.setValue(Boolean.valueOf(z));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$6$lambda$5(MainActivity this$0, MutableState $explorerOpen$delegate) {
            WindowInsetsControllerCompat insetsController = WindowCompat.getInsetsController(this$0.getWindow(), this$0.getWindow().getDecorView());
            invoke$lambda$2($explorerOpen$delegate);
            insetsController.setAppearanceLightStatusBars(false);
            invoke$lambda$2($explorerOpen$delegate);
            insetsController.setAppearanceLightNavigationBars(false);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$8$lambda$7(MutableState $explorerOpen$delegate) {
            invoke$lambda$3($explorerOpen$delegate, true);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$10$lambda$9(MutableState $explorerOpen$delegate) {
            invoke$lambda$3($explorerOpen$delegate, false);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Snapshot invoke$lambda$11(State<Snapshot> state) {
            return (Snapshot) state.getValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final String invoke$lambda$12(State<String> state) {
            return (String) state.getValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final MutableState invoke$lambda$15$lambda$14() {
            return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean invoke$lambda$16(MutableState<Boolean> mutableState) {
            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invoke$lambda$17(MutableState<Boolean> mutableState, boolean z) {
            mutableState.setValue(Boolean.valueOf(z));
        }

        public final void invoke(Composer $composer, int $changed) throws NumberFormatException {
            ComposerKt.sourceInformation($composer, "C50@1676L25,50@1659L42,51@1725L300,51@1714L311,62@2182L24,62@2170L36,63@2244L29,64@2315L29,69@2596L13,67@2461L167,71@2672L25,71@2655L42,72@2734L184,72@2710L208,85@3198L16869,78@2931L17136:MainActivity.kt#vwezlt");
            if (($changed & 3) == 2 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(694044931, $changed, -1, "explorer.MainActivity.onCreate.<anonymous> (MainActivity.kt:50)");
            }
            Object[] objArr = new Object[0];
            $composer.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue = $composer.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function0() { // from class: explorer.MainActivity$onCreate$1$$ExternalSyntheticLambda0
                    public final Object invoke() {
                        return MainActivity.AnonymousClass1.invoke$lambda$1$lambda$0();
                    }
                };
                $composer.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            $composer.endReplaceGroup();
            final MutableState explorerOpen$delegate = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, $composer, 3072, 6);
            $composer.startReplaceGroup(-1633490746);
            ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance = $composer.changedInstance(MainActivity.this) | $composer.changed(explorerOpen$delegate);
            final MainActivity mainActivity = MainActivity.this;
            Object objRememberedValue2 = $composer.rememberedValue();
            if (zChangedInstance || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object obj2 = new Function0() { // from class: explorer.MainActivity$onCreate$1$$ExternalSyntheticLambda1
                    public final Object invoke() {
                        return MainActivity.AnonymousClass1.invoke$lambda$6$lambda$5(mainActivity, explorerOpen$delegate);
                    }
                };
                $composer.updateRememberedValue(obj2);
                objRememberedValue2 = obj2;
            }
            $composer.endReplaceGroup();
            EffectsKt.SideEffect((Function0) objRememberedValue2, $composer, 0);
            $composer.startReplaceGroup(1257261146);
            ComposerKt.sourceInformation($composer, "59@2086L23,59@2075L34");
            if (!invoke$lambda$2(explorerOpen$delegate)) {
                $composer.startReplaceGroup(5004770);
                ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
                boolean zChanged = $composer.changed(explorerOpen$delegate);
                Object objRememberedValue3 = $composer.rememberedValue();
                if (zChanged || objRememberedValue3 == Composer.Companion.getEmpty()) {
                    Object obj3 = new Function0() { // from class: explorer.MainActivity$onCreate$1$$ExternalSyntheticLambda2
                        public final Object invoke() {
                            return MainActivity.AnonymousClass1.invoke$lambda$8$lambda$7(explorerOpen$delegate);
                        }
                    };
                    $composer.updateRememberedValue(obj3);
                    objRememberedValue3 = obj3;
                }
                $composer.endReplaceGroup();
                FlowKt.runnerHost((Function0) objRememberedValue3, $composer, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                $composer.endReplaceGroup();
                return;
            }
            $composer.endReplaceGroup();
            $composer.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChanged2 = $composer.changed(explorerOpen$delegate);
            Object objRememberedValue4 = $composer.rememberedValue();
            if (zChanged2 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                Object obj4 = new Function0() { // from class: explorer.MainActivity$onCreate$1$$ExternalSyntheticLambda3
                    public final Object invoke() {
                        return MainActivity.AnonymousClass1.invoke$lambda$10$lambda$9(explorerOpen$delegate);
                    }
                };
                $composer.updateRememberedValue(obj4);
                objRememberedValue4 = obj4;
            }
            $composer.endReplaceGroup();
            BackHandlerKt.BackHandler(false, (Function0) objRememberedValue4, $composer, 0, 1);
            State state$delegate = FlowExtKt.collectAsStateWithLifecycle(MainActivity.this.getModel().getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, $composer, 0, 7);
            State message$delegate = FlowExtKt.collectAsStateWithLifecycle(MainActivity.this.getModel().getMessage(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, $composer, 0, 7);
            ClipboardManager clipboard = (ClipboardManager) MainActivity.this.getSystemService(ClipboardManager.class);
            ActivityResultContract createDocument = new ActivityResultContracts.CreateDocument("application/json");
            DashboardModel model = MainActivity.this.getModel();
            $composer.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance2 = $composer.changedInstance(model);
            Object objRememberedValue5 = $composer.rememberedValue();
            if (zChangedInstance2 || objRememberedValue5 == Composer.Companion.getEmpty()) {
                Object obj5 = (KFunction) new MainActivity$onCreate$1$create$1$1(model);
                $composer.updateRememberedValue(obj5);
                objRememberedValue5 = obj5;
            }
            $composer.endReplaceGroup();
            ManagedActivityResultLauncher create = ActivityResultRegistryKt.rememberLauncherForActivityResult(createDocument, (KFunction) objRememberedValue5, $composer, 0);
            Object[] objArr2 = new Object[0];
            $composer.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue6 = $composer.rememberedValue();
            if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                Object obj6 = new Function0() { // from class: explorer.MainActivity$onCreate$1$$ExternalSyntheticLambda4
                    public final Object invoke() {
                        return MainActivity.AnonymousClass1.invoke$lambda$15$lambda$14();
                    }
                };
                $composer.updateRememberedValue(obj6);
                objRememberedValue6 = obj6;
            }
            $composer.endReplaceGroup();
            MutableState choose$delegate = (MutableState) RememberSaveableKt.rememberSaveable(objArr2, (Saver) null, (String) null, (Function0) objRememberedValue6, $composer, 3072, 6);
            String strInvoke$lambda$12 = invoke$lambda$12(message$delegate);
            $composer.startReplaceGroup(-1633490746);
            ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChanged3 = $composer.changed(message$delegate) | $composer.changedInstance(MainActivity.this);
            MainActivity mainActivity2 = MainActivity.this;
            Object objRememberedValue7 = $composer.rememberedValue();
            if (zChanged3 || objRememberedValue7 == Composer.Companion.getEmpty()) {
                Object obj7 = (Function2) new MainActivity$onCreate$1$4$1(message$delegate, mainActivity2, null);
                $composer.updateRememberedValue(obj7);
                objRememberedValue7 = obj7;
            }
            $composer.endReplaceGroup();
            EffectsKt.LaunchedEffect(strInvoke$lambda$12, (Function2) objRememberedValue7, $composer, 0);
            MaterialThemeKt.MaterialTheme(ColorSchemeKt.darkColorScheme-C-Xl9yA$default(MainActivityKt.getLime(), 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, ColorKt.Color(4278980113L), 0L, ColorKt.Color(4279835680L), 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, -40962, 15, (Object) null), (Shapes) null, (Typography) null, ComposableLambdaKt.rememberComposableLambda(-1029087785, true, new AnonymousClass5(choose$delegate, MainActivity.this, create, state$delegate, clipboard), $composer, 54), $composer, 3072, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }

        /* compiled from: MainActivity.kt */
        @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
        /* renamed from: explorer.MainActivity$onCreate$1$5, reason: invalid class name */
        static final class AnonymousClass5 implements Function2<Composer, Integer, Unit> {
            final /* synthetic */ MutableState<Boolean> $choose$delegate;
            final /* synthetic */ ClipboardManager $clipboard;
            final /* synthetic */ ManagedActivityResultLauncher<String, Uri> $create;
            final /* synthetic */ State<Snapshot> $state$delegate;
            final /* synthetic */ MainActivity this$0;

            AnonymousClass5(MutableState<Boolean> mutableState, MainActivity mainActivity, ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher, State<Snapshot> state, ClipboardManager clipboardManager) {
                this.$choose$delegate = mutableState;
                this.this$0 = mainActivity;
                this.$create = managedActivityResultLauncher;
                this.$state$delegate = state;
                this.$clipboard = clipboardManager;
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                invoke((Composer) p1, ((Number) p2).intValue());
                return Unit.INSTANCE;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static final Unit invoke$lambda$1$lambda$0(MutableState $choose$delegate) {
                AnonymousClass1.invoke$lambda$17($choose$delegate, false);
                return Unit.INSTANCE;
            }

            /* compiled from: MainActivity.kt */
            @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
            /* renamed from: explorer.MainActivity$onCreate$1$5$2, reason: invalid class name */
            static final class AnonymousClass2 implements Function2<Composer, Integer, Unit> {
                final /* synthetic */ MutableState<Boolean> $choose$delegate;
                final /* synthetic */ ManagedActivityResultLauncher<String, Uri> $create;
                final /* synthetic */ MainActivity this$0;

                AnonymousClass2(MutableState<Boolean> mutableState, MainActivity mainActivity, ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher) {
                    this.$choose$delegate = mutableState;
                    this.this$0 = mainActivity;
                    this.$create = managedActivityResultLauncher;
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                    invoke((Composer) p1, ((Number) p2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer $composer, int $changed) {
                    ComposerKt.sourceInformation($composer, "C97@3811L218,96@3757L393:MainActivity.kt#vwezlt");
                    if (($changed & 3) == 2 && $composer.getSkipping()) {
                        $composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-2147375132, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:96)");
                    }
                    $composer.startReplaceGroup(-1746271574);
                    ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
                    boolean zChanged = $composer.changed(this.$choose$delegate) | $composer.changedInstance(this.this$0) | $composer.changedInstance(this.$create);
                    final MainActivity mainActivity = this.this$0;
                    final ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher = this.$create;
                    final MutableState<Boolean> mutableState = this.$choose$delegate;
                    Object objRememberedValue = $composer.rememberedValue();
                    if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                        Object obj = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$2$$ExternalSyntheticLambda0
                            public final Object invoke() {
                                return MainActivity.AnonymousClass1.AnonymousClass5.AnonymousClass2.invoke$lambda$1$lambda$0(mainActivity, managedActivityResultLauncher, mutableState);
                            }
                        };
                        $composer.updateRememberedValue(obj);
                        objRememberedValue = obj;
                    }
                    $composer.endReplaceGroup();
                    ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableSingletons$MainActivityKt.INSTANCE.getLambda$1985412321$app_debug(), $composer, 805306368, 510);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }

                /* JADX INFO: Access modifiers changed from: private */
                public static final Unit invoke$lambda$1$lambda$0(MainActivity this$0, ManagedActivityResultLauncher $create, MutableState $choose$delegate) {
                    AnonymousClass1.invoke$lambda$17($choose$delegate, false);
                    this$0.getModel().setPendingFull(true);
                    $create.launch("running-full.json");
                    return Unit.INSTANCE;
                }
            }

            /* compiled from: MainActivity.kt */
            @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
            /* renamed from: explorer.MainActivity$onCreate$1$5$3, reason: invalid class name */
            static final class AnonymousClass3 implements Function2<Composer, Integer, Unit> {
                final /* synthetic */ MutableState<Boolean> $choose$delegate;
                final /* synthetic */ ManagedActivityResultLauncher<String, Uri> $create;
                final /* synthetic */ MainActivity this$0;

                AnonymousClass3(MutableState<Boolean> mutableState, MainActivity mainActivity, ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher) {
                    this.$choose$delegate = mutableState;
                    this.this$0 = mainActivity;
                    this.$create = managedActivityResultLauncher;
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                    invoke((Composer) p1, ((Number) p2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer $composer, int $changed) {
                    ComposerKt.sourceInformation($composer, "C108@4302L225,107@4248L405:MainActivity.kt#vwezlt");
                    if (($changed & 3) == 2 && $composer.getSkipping()) {
                        $composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(422749926, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:107)");
                    }
                    $composer.startReplaceGroup(-1746271574);
                    ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
                    boolean zChanged = $composer.changed(this.$choose$delegate) | $composer.changedInstance(this.this$0) | $composer.changedInstance(this.$create);
                    final MainActivity mainActivity = this.this$0;
                    final ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher = this.$create;
                    final MutableState<Boolean> mutableState = this.$choose$delegate;
                    Object objRememberedValue = $composer.rememberedValue();
                    if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                        Object obj = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$3$$ExternalSyntheticLambda0
                            public final Object invoke() {
                                return MainActivity.AnonymousClass1.AnonymousClass5.AnonymousClass3.invoke$lambda$1$lambda$0(mainActivity, managedActivityResultLauncher, mutableState);
                            }
                        };
                        $composer.updateRememberedValue(obj);
                        objRememberedValue = obj;
                    }
                    $composer.endReplaceGroup();
                    ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableSingletons$MainActivityKt.INSTANCE.getLambda$260570083$app_debug(), $composer, 805306368, 510);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }

                /* JADX INFO: Access modifiers changed from: private */
                public static final Unit invoke$lambda$1$lambda$0(MainActivity this$0, ManagedActivityResultLauncher $create, MutableState $choose$delegate) {
                    AnonymousClass1.invoke$lambda$17($choose$delegate, false);
                    this$0.getModel().setPendingFull(false);
                    $create.launch("running-diagnostic.json");
                    return Unit.INSTANCE;
                }
            }

            /* compiled from: MainActivity.kt */
            @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
            /* renamed from: explorer.MainActivity$onCreate$1$5$4, reason: invalid class name */
            static final class AnonymousClass4 implements Function2<Composer, Integer, Unit> {
                final /* synthetic */ MutableState<Boolean> $choose$delegate;
                final /* synthetic */ ClipboardManager $clipboard;
                final /* synthetic */ State<Snapshot> $state$delegate;
                final /* synthetic */ MainActivity this$0;

                AnonymousClass4(MainActivity mainActivity, State<Snapshot> state, MutableState<Boolean> mutableState, ClipboardManager clipboardManager) {
                    this.this$0 = mainActivity;
                    this.$state$delegate = state;
                    this.$choose$delegate = mutableState;
                    this.$clipboard = clipboardManager;
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                    invoke((Composer) p1, ((Number) p2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer $composer, int $changed) {
                    ComposerKt.sourceInformation($composer, "C121@4897L42,123@5018L15017,119@4819L15216:MainActivity.kt#vwezlt");
                    if (($changed & 3) == 2 && $composer.getSkipping()) {
                        $composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1381643100, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:119)");
                    }
                    boolean busy = AnonymousClass1.invoke$lambda$11(this.$state$delegate).getBusy();
                    $composer.startReplaceGroup(-1633490746);
                    ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
                    boolean zChangedInstance = $composer.changedInstance(this.this$0) | $composer.changed(this.$state$delegate);
                    final MainActivity mainActivity = this.this$0;
                    final State<Snapshot> state = this.$state$delegate;
                    Object objRememberedValue = $composer.rememberedValue();
                    if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                        Object obj = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$4$$ExternalSyntheticLambda0
                            public final Object invoke() {
                                return MainActivity.AnonymousClass1.AnonymousClass5.AnonymousClass4.invoke$lambda$1$lambda$0(mainActivity, state);
                            }
                        };
                        $composer.updateRememberedValue(obj);
                        objRememberedValue = obj;
                    }
                    $composer.endReplaceGroup();
                    PullToRefreshKt.PullToRefreshBox(busy, (Function0) objRememberedValue, WindowInsetsPadding_androidKt.safeDrawingPadding(Modifier.Companion), (PullToRefreshState) null, (Alignment) null, (Function3) null, ComposableLambdaKt.rememberComposableLambda(-936704330, true, new AnonymousClass2(this.$state$delegate, this.this$0, this.$choose$delegate, this.$clipboard), $composer, 54), $composer, 1572864, 56);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }

                /* JADX INFO: Access modifiers changed from: private */
                public static final Unit invoke$lambda$1$lambda$0(MainActivity this$0, State $state$delegate) {
                    DashboardModel.refresh$default(this$0.getModel(), null, AnonymousClass1.invoke$lambda$11($state$delegate).getOutdoor(), null, 5, null);
                    return Unit.INSTANCE;
                }

                /* compiled from: MainActivity.kt */
                @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
                /* renamed from: explorer.MainActivity$onCreate$1$5$4$2, reason: invalid class name */
                static final class AnonymousClass2 implements Function3<BoxScope, Composer, Integer, Unit> {
                    final /* synthetic */ MutableState<Boolean> $choose$delegate;
                    final /* synthetic */ ClipboardManager $clipboard;
                    final /* synthetic */ State<Snapshot> $state$delegate;
                    final /* synthetic */ MainActivity this$0;

                    AnonymousClass2(State<Snapshot> state, MainActivity mainActivity, MutableState<Boolean> mutableState, ClipboardManager clipboardManager) {
                        this.$state$delegate = state;
                        this.this$0 = mainActivity;
                        this.$choose$delegate = mutableState;
                        this.$clipboard = clipboardManager;
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                        invoke((BoxScope) p1, (Composer) p2, ((Number) p3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(BoxScope $this$PullToRefreshBox, Composer $composer, int $changed) {
                        Intrinsics.checkNotNullParameter($this$PullToRefreshBox, "$this$PullToRefreshBox");
                        ComposerKt.sourceInformation($composer, "C128@5280L14733,124@5044L14969:MainActivity.kt#vwezlt");
                        if (($changed & 17) == 16 && $composer.getSkipping()) {
                            $composer.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-936704330, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:124)");
                        }
                        Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
                        PaddingValues paddingValues = PaddingKt.PaddingValues-0680j_4(Dp.constructor-impl(16));
                        Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(12));
                        $composer.startReplaceGroup(-1224400529);
                        ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
                        boolean zChanged = $composer.changed(this.$state$delegate) | $composer.changedInstance(this.this$0) | $composer.changed(this.$choose$delegate) | $composer.changedInstance(this.$clipboard);
                        final MainActivity mainActivity = this.this$0;
                        final State<Snapshot> state = this.$state$delegate;
                        final MutableState<Boolean> mutableState = this.$choose$delegate;
                        final ClipboardManager clipboardManager = this.$clipboard;
                        Object objRememberedValue = $composer.rememberedValue();
                        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                            Object obj = new Function1() { // from class: explorer.MainActivity$onCreate$1$5$4$2$$ExternalSyntheticLambda1
                                public final Object invoke(Object obj2) {
                                    return MainActivity.AnonymousClass1.AnonymousClass5.AnonymousClass4.AnonymousClass2.invoke$lambda$2$lambda$1(mainActivity, state, mutableState, clipboardManager, (LazyListScope) obj2);
                                }
                            };
                            $composer.updateRememberedValue(obj);
                            objRememberedValue = obj;
                        }
                        $composer.endReplaceGroup();
                        LazyDslKt.LazyColumn(modifierFillMaxSize$default, (LazyListState) null, paddingValues, false, vertical, (Alignment.Horizontal) null, (FlingBehavior) null, false, (OverscrollEffect) null, (Function1) objRememberedValue, $composer, 24966, 490);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final Unit invoke$lambda$2$lambda$1(final MainActivity this$0, final State $state$delegate, MutableState $choose$delegate, final ClipboardManager $clipboard, LazyListScope $this$LazyColumn) {
                        Intrinsics.checkNotNullParameter($this$LazyColumn, "$this$LazyColumn");
                        LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(-502937279, true, new MainActivity$onCreate$1$5$4$2$1$1$1(this$0, $state$delegate, $choose$delegate)), 3, (Object) null);
                        LazyListScope.items$default($this$LazyColumn, SamsungHealthRepositoryKt.getSections().size(), new Function1() { // from class: explorer.MainActivity$onCreate$1$5$4$2$$ExternalSyntheticLambda0
                            public final Object invoke(Object obj) {
                                return MainActivity.AnonymousClass1.AnonymousClass5.AnonymousClass4.AnonymousClass2.invoke$lambda$2$lambda$1$lambda$0(((Integer) obj).intValue());
                            }
                        }, (Function1) null, ComposableLambdaKt.composableLambdaInstance(-63555368, true, new Function4<LazyItemScope, Integer, Composer, Integer, Unit>() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$3
                            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
                                invoke((LazyItemScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
                                return Unit.INSTANCE;
                            }

                            /* compiled from: MainActivity.kt */
                            @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
                            /* renamed from: explorer.MainActivity$onCreate$1$5$4$2$1$1$3$1, reason: invalid class name */
                            static final class AnonymousClass1 implements Function2<Composer, Integer, Unit> {
                                final /* synthetic */ String $key;
                                final /* synthetic */ Panel $p;
                                final /* synthetic */ Run $run;
                                final /* synthetic */ State<Snapshot> $state$delegate;
                                final /* synthetic */ MainActivity this$0;

                                AnonymousClass1(String str, MainActivity mainActivity, State<Snapshot> state, Panel panel, Run run) {
                                    this.$key = str;
                                    this.this$0 = mainActivity;
                                    this.$state$delegate = state;
                                    this.$p = panel;
                                    this.$run = run;
                                }

                                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) throws NoWhenBranchMatchedException {
                                    invoke((Composer) p1, ((Number) p2).intValue());
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$1$lambda$0(MainActivity this$0, State $state$delegate) {
                                    DashboardModel.refresh$default(this$0.getModel(), null, !MainActivity.AnonymousClass1.invoke$lambda$11($state$delegate).getOutdoor(), null, 5, null);
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$3$lambda$2(MainActivity this$0) {
                                    this$0.getModel().cancel();
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$5$lambda$4(MainActivity this$0) {
                                    this$0.getModel().history();
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final String invoke$lambda$10$lambda$9$lambda$8(List $samples, int j) {
                                    Sample s = (Sample) $samples.get(j);
                                    String strLocal$default = ModelKt.local$default(s.getTime(), null, 1, null);
                                    Double bpm = s.getBpm();
                                    String strF = bpm != null ? ModelKt.f(bpm.doubleValue()) : null;
                                    Double cadence = s.getCadence();
                                    String strF2 = cadence != null ? ModelKt.f(cadence.doubleValue()) : null;
                                    Double speedMps = s.getSpeedMps();
                                    String strF3 = speedMps != null ? ModelKt.f(speedMps.doubleValue()) : null;
                                    String strPaceLabel = ModelKt.paceLabel(s.getSpeedMps());
                                    Double watts = s.getWatts();
                                    return MainActivityKt.line$default(CollectionsKt.listOf(new Object[]{strLocal$default, strF, strF2, strF3, strPaceLabel, watts != null ? ModelKt.f(watts.doubleValue()) : null, s.getCount()}), 0, 1, null);
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final String invoke$lambda$14$lambda$13$lambda$12(List $fixes, int j) {
                                    Fix f = (Fix) $fixes.get(j);
                                    String strLocal$default = ModelKt.local$default(f.getTime(), null, 1, null);
                                    Float fValueOf = Float.valueOf((float) f.getLat());
                                    Float fValueOf2 = Float.valueOf((float) f.getLon());
                                    Double altitudeM = f.getAltitudeM();
                                    String strF = altitudeM != null ? ModelKt.f(altitudeM.doubleValue()) : null;
                                    Double accuracyM = f.getAccuracyM();
                                    return MainActivityKt.line(CollectionsKt.listOf(new Object[]{strLocal$default, fValueOf, fValueOf2, strF, accuracyM != null ? ModelKt.f(accuracyM.doubleValue()) : null}), 14);
                                }

                                /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
                                /* JADX WARN: Removed duplicated region for block: B:217:0x06dd A[PHI: r11 r13
                                  0x06dd: PHI (r11v18 androidx.compose.runtime.Composer) = 
                                  (r11v10 androidx.compose.runtime.Composer)
                                  (r11v5 androidx.compose.runtime.Composer)
                                  (r11v5 androidx.compose.runtime.Composer)
                                  (r11v5 androidx.compose.runtime.Composer)
                                  (r11v5 androidx.compose.runtime.Composer)
                                  (r11v5 androidx.compose.runtime.Composer)
                                 binds: [B:205:0x0655, B:152:0x0523, B:123:0x0484, B:106:0x0430, B:94:0x03d9, B:91:0x03ce] A[DONT_GENERATE, DONT_INLINE]
                                  0x06dd: PHI (r13v9 int) = (r13v1 int), (r13v3 int), (r13v4 int), (r13v5 int), (r13v8 int), (r13v10 int) binds: [B:205:0x0655, B:152:0x0523, B:123:0x0484, B:106:0x0430, B:94:0x03d9, B:91:0x03ce] A[DONT_GENERATE, DONT_INLINE]] */
                                /* JADX WARN: Removed duplicated region for block: B:219:0x06ec  */
                                /* JADX WARN: Removed duplicated region for block: B:221:0x06f2  */
                                /* JADX WARN: Removed duplicated region for block: B:33:0x0114  */
                                /*
                                    Code decompiled incorrectly, please refer to instructions dump.
                                    To view partially-correct add '--show-bad-code' argument
                                */
                                public final void invoke(androidx.compose.runtime.Composer r40, int r41) throws kotlin.NoWhenBranchMatchedException {
                                    /*
                                        Method dump skipped, instructions count: 1824
                                        To view this dump add '--comments-level debug' option
                                    */
                                    throw new UnsupportedOperationException("Method not decompiled: explorer.MainActivity$onCreate$1$5$4$2$1$1$3.AnonymousClass1.invoke(androidx.compose.runtime.Composer, int):void");
                                }
                            }

                            public final void invoke(LazyItemScope $this$items, int i, Composer $composer, int $changed) {
                                Intrinsics.checkNotNullParameter($this$items, "$this$items");
                                ComposerKt.sourceInformation($composer, "C217@10651L7650,217@10587L7714:MainActivity.kt#vwezlt");
                                int $dirty = $changed;
                                if (($changed & 48) == 0) {
                                    $dirty |= $composer.changed(i) ? 32 : 16;
                                }
                                int $dirty2 = $dirty;
                                if (($dirty2 & 145) == 144 && $composer.getSkipping()) {
                                    $composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-63555368, $dirty2, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:214)");
                                }
                                String key = SamsungHealthRepositoryKt.getSections().get(i);
                                Panel p = MainActivity.AnonymousClass1.invoke$lambda$11($state$delegate).getPanels().get(key);
                                Panel panel = MainActivity.AnonymousClass1.invoke$lambda$11($state$delegate).getPanels().get("Run");
                                Run run = panel != null ? panel.getRun() : null;
                                boolean z = false;
                                boolean z2 = Intrinsics.areEqual(key, "Today") || Intrinsics.areEqual(key, "Run");
                                if (p != null && p.getLoading()) {
                                    z = true;
                                }
                                MainActivityKt.Expand(key, z2, z, ComposableLambdaKt.rememberComposableLambda(-132827410, true, new AnonymousClass1(key, this$0, $state$delegate, p, run), $composer, 54), $composer, 3072, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }), 4, (Object) null);
                        LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(1233553962, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$4

                            /* compiled from: MainActivity.kt */
                            @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
                            /* renamed from: explorer.MainActivity$onCreate$1$5$4$2$1$1$4$1, reason: invalid class name */
                            static final class AnonymousClass1 implements Function2<Composer, Integer, Unit> {
                                final /* synthetic */ ClipboardManager $clipboard;
                                final /* synthetic */ State<Snapshot> $state$delegate;

                                AnonymousClass1(ClipboardManager clipboardManager, State<Snapshot> state) {
                                    this.$clipboard = clipboardManager;
                                    this.$state$delegate = state;
                                }

                                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                                    invoke((Composer) p1, ((Number) p2).intValue());
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$2$lambda$1(ClipboardManager $clipboard, String $diagnostic) {
                                    if ($clipboard != null) {
                                        $clipboard.setPrimaryClip(ClipData.newPlainText("Diagnostics", $diagnostic));
                                    }
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer $composer, int $changed) {
                                    Composer composer = $composer;
                                    ComposerKt.sourceInformation(composer, "C336@18476L39,337@18559L241,337@18552L354,350@19397L526,350@19346L577:MainActivity.kt#vwezlt");
                                    if (($changed & 3) == 2 && composer.getSkipping()) {
                                        composer.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-1676012096, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:336)");
                                    }
                                    Snapshot snapshotInvoke$lambda$11 = MainActivity.AnonymousClass1.invoke$lambda$11(this.$state$delegate);
                                    int i = 5004770;
                                    composer.startReplaceGroup(5004770);
                                    ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
                                    boolean zChanged = composer.changed(snapshotInvoke$lambda$11);
                                    State<Snapshot> state = this.$state$delegate;
                                    Object objRememberedValue = $composer.rememberedValue();
                                    if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                        Object objDiagnostics = DashboardModelKt.diagnostics(MainActivity.AnonymousClass1.invoke$lambda$11(state));
                                        $composer.updateRememberedValue(objDiagnostics);
                                        objRememberedValue = objDiagnostics;
                                    }
                                    final String diagnostic = (String) objRememberedValue;
                                    composer.endReplaceGroup();
                                    composer.startReplaceGroup(-1633490746);
                                    ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
                                    boolean zChangedInstance = composer.changedInstance(this.$clipboard) | composer.changed(diagnostic);
                                    final ClipboardManager clipboardManager = this.$clipboard;
                                    Object objRememberedValue2 = $composer.rememberedValue();
                                    if (zChangedInstance || objRememberedValue2 == Composer.Companion.getEmpty()) {
                                        Object obj = 
                                        /*  JADX ERROR: Method code generation error
                                            jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x0098: CONSTRUCTOR (r10v0 'obj' java.lang.Object) = 
                                              (r4v2 'clipboardManager' android.content.ClipboardManager A[DONT_INLINE])
                                              (r1v7 'diagnostic' java.lang.String A[D('diagnostic' java.lang.String), DONT_INLINE])
                                             A[DECLARE_VAR, MD:(android.content.ClipboardManager, java.lang.String):void (m)] (LINE:338) call: explorer.MainActivity$onCreate$1$5$4$2$1$1$4$1$$ExternalSyntheticLambda0.<init>(android.content.ClipboardManager, java.lang.String):void type: CONSTRUCTOR in method: explorer.MainActivity$onCreate$1$5$4$2$1$1$4.1.invoke(androidx.compose.runtime.Composer, int):void, file: /tmp/classes4.dex
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                            	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                            	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:298)
                                            	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:277)
                                            	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:410)
                                            	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:335)
                                            	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:301)
                                            	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
                                            	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
                                            	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
                                            	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
                                            Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: explorer.MainActivity$onCreate$1$5$4$2$1$1$4$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                            	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:304)
                                            	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                            	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                            	... 25 more
                                            */
                                        /*
                                            Method dump skipped, instructions count: 492
                                            To view this dump add '--comments-level debug' option
                                        */
                                        throw new UnsupportedOperationException("Method not decompiled: explorer.MainActivity$onCreate$1$5$4$2$1$1$4.AnonymousClass1.invoke(androidx.compose.runtime.Composer, int):void");
                                    }

                                    /* JADX INFO: Access modifiers changed from: private */
                                    public static final Unit invoke$lambda$5$lambda$4(String $diagnostic, LazyListScope $this$LazyColumn) {
                                        Intrinsics.checkNotNullParameter($this$LazyColumn, "$this$LazyColumn");
                                        final List lines = StringsKt.lines($diagnostic);
                                        LazyListScope.items$default($this$LazyColumn, lines.size(), (Function1) null, (Function1) null, ComposableLambdaKt.composableLambdaInstance(-113942046, true, 
                                        /*  JADX ERROR: Method code generation error
                                            jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x0025: INVOKE 
                                              (r9v0 '$this$LazyColumn' androidx.compose.foundation.lazy.LazyListScope A[D('$this$LazyColumn' androidx.compose.foundation.lazy.LazyListScope)])
                                              (wrap:int:0x000c: INVOKE (r0v3 'lines' java.util.List A[D('lines' java.util.List)]) INTERFACE call: java.util.List.size():int A[MD:():int (c), WRAPPED] (LINE:353))
                                              (wrap:kotlin.jvm.functions.Function1:?: CAST (kotlin.jvm.functions.Function1) (null kotlin.jvm.functions.Function1))
                                              (wrap:kotlin.jvm.functions.Function1:?: CAST (kotlin.jvm.functions.Function1) (null kotlin.jvm.functions.Function1))
                                              (wrap:kotlin.jvm.functions.Function4:0x0019: INVOKE 
                                              (-113942046 int)
                                              true
                                              (wrap:kotlin.jvm.functions.Function4<androidx.compose.foundation.lazy.LazyItemScope, java.lang.Integer, androidx.compose.runtime.Composer, java.lang.Integer, kotlin.Unit>:0x0012: CONSTRUCTOR (r0v3 'lines' java.util.List A[D('lines' java.util.List), DONT_INLINE]) A[MD:(java.util.List<java.lang.String>):void (m), WRAPPED] call: explorer.MainActivity$onCreate$1$5$4$2$1$1$4$1$3$1$1.<init>(java.util.List):void type: CONSTRUCTOR)
                                             STATIC call: androidx.compose.runtime.internal.ComposableLambdaKt.composableLambdaInstance(int, boolean, java.lang.Object):androidx.compose.runtime.internal.ComposableLambda A[WRAPPED])
                                              (6 int)
                                              (wrap:java.lang.Object:?: CAST (java.lang.Object) (null java.lang.Object))
                                             STATIC call: androidx.compose.foundation.lazy.LazyListScope.items$default(androidx.compose.foundation.lazy.LazyListScope, int, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function4, int, java.lang.Object):void (LINE:353) in method: explorer.MainActivity$onCreate$1$5$4$2$1$1$4.1.invoke$lambda$5$lambda$4(java.lang.String, androidx.compose.foundation.lazy.LazyListScope):kotlin.Unit, file: /tmp/classes4.dex
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                            	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                            	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:298)
                                            	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:277)
                                            	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:410)
                                            	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:335)
                                            	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:301)
                                            	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
                                            	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
                                            	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
                                            	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
                                            Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: explorer.MainActivity$onCreate$1$5$4$2$1$1$4$1$3$1$1, state: NOT_LOADED
                                            	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:304)
                                            	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                            	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                            	at jadx.core.codegen.InsnGen.addWrappedArg(InsnGen.java:145)
                                            	at jadx.core.codegen.InsnGen.addArg(InsnGen.java:121)
                                            	at jadx.core.codegen.InsnGen.addArg(InsnGen.java:108)
                                            	at jadx.core.codegen.InsnGen.generateMethodArguments(InsnGen.java:1143)
                                            	at jadx.core.codegen.InsnGen.makeInvoke(InsnGen.java:910)
                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:422)
                                            	at jadx.core.codegen.InsnGen.addWrappedArg(InsnGen.java:145)
                                            	at jadx.core.codegen.InsnGen.addArg(InsnGen.java:121)
                                            	at jadx.core.codegen.InsnGen.addArg(InsnGen.java:108)
                                            	at jadx.core.codegen.InsnGen.generateMethodArguments(InsnGen.java:1143)
                                            	at jadx.core.codegen.InsnGen.makeInvoke(InsnGen.java:910)
                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:422)
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                            	... 15 more
                                            */
                                        /*
                                            java.lang.String r0 = "$this$LazyColumn"
                                            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r9, r0)
                                            r0 = r8
                                            java.lang.CharSequence r0 = (java.lang.CharSequence) r0
                                            java.util.List r0 = kotlin.text.StringsKt.lines(r0)
                                            int r2 = r0.size()
                                            explorer.MainActivity$onCreate$1$5$4$2$1$1$4$1$3$1$1 r1 = new explorer.MainActivity$onCreate$1$5$4$2$1$1$4$1$3$1$1
                                            r1.<init>(r0)
                                            r3 = -113942046(0xfffffffff93561e2, float:-5.886194E34)
                                            r4 = 1
                                            androidx.compose.runtime.internal.ComposableLambda r1 = androidx.compose.runtime.internal.ComposableLambdaKt.composableLambdaInstance(r3, r4, r1)
                                            r5 = r1
                                            kotlin.jvm.functions.Function4 r5 = (kotlin.jvm.functions.Function4) r5
                                            r6 = 6
                                            r7 = 0
                                            r3 = 0
                                            r4 = 0
                                            r1 = r9
                                            androidx.compose.foundation.lazy.LazyListScope.items$default(r1, r2, r3, r4, r5, r6, r7)
                                            kotlin.Unit r9 = kotlin.Unit.INSTANCE
                                            return r9
                                        */
                                        throw new UnsupportedOperationException("Method not decompiled: explorer.MainActivity$onCreate$1$5$4$2$1$1$4.AnonymousClass1.invoke$lambda$5$lambda$4(java.lang.String, androidx.compose.foundation.lazy.LazyListScope):kotlin.Unit");
                                    }
                                }

                                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                                    invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
                                    Intrinsics.checkNotNullParameter($this$item, "$this$item");
                                    ComposerKt.sourceInformation($composer, "C335@18421L1536,335@18399L1558:MainActivity.kt#vwezlt");
                                    if (($changed & 17) == 16 && $composer.getSkipping()) {
                                        $composer.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1233553962, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:335)");
                                    }
                                    MainActivityKt.Expand("Diagnostics", false, false, ComposableLambdaKt.rememberComposableLambda(-1676012096, true, new AnonymousClass1($clipboard, $state$delegate), $composer, 54), $composer, 3078, 6);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }), 3, (Object) null);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Object invoke$lambda$2$lambda$1$lambda$0(int it) {
                            return SamsungHealthRepositoryKt.getSections().get(it);
                        }
                    }
                }

                /* JADX WARN: Type inference failed for: r0v1 */
                /* JADX WARN: Type inference failed for: r0v2, types: [boolean, int] */
                /* JADX WARN: Type inference failed for: r0v5 */
                public final void invoke(Composer $composer, int $changed) {
                    ?? r0;
                    Composer composer = $composer;
                    ComposerKt.sourceInformation(composer, "C118@4773L11,118@4797L15256,118@4719L15334:MainActivity.kt#vwezlt");
                    if (($changed & 3) == 2 && composer.getSkipping()) {
                        composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1029087785, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous> (MainActivity.kt:86)");
                    }
                    composer.startReplaceGroup(-1110881243);
                    ComposerKt.sourceInformation(composer, "88@3304L18,95@3727L449,106@4218L461,87@3248L1454");
                    if (AnonymousClass1.invoke$lambda$16(this.$choose$delegate)) {
                        composer.startReplaceGroup(5004770);
                        ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
                        boolean zChanged = composer.changed(this.$choose$delegate);
                        final MutableState<Boolean> mutableState = this.$choose$delegate;
                        Object objRememberedValue = $composer.rememberedValue();
                        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                            Object obj = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$$ExternalSyntheticLambda0
                                public final Object invoke() {
                                    return MainActivity.AnonymousClass1.AnonymousClass5.invoke$lambda$1$lambda$0(mutableState);
                                }
                            };
                            $composer.updateRememberedValue(obj);
                            objRememberedValue = obj;
                        }
                        composer.endReplaceGroup();
                        r0 = 1;
                        AndroidAlertDialog_androidKt.AlertDialog-Oix01E0((Function0) objRememberedValue, ComposableLambdaKt.rememberComposableLambda(-2147375132, true, new AnonymousClass2(this.$choose$delegate, this.this$0, this.$create), composer, 54), (Modifier) null, ComposableLambdaKt.rememberComposableLambda(422749926, true, new AnonymousClass3(this.$choose$delegate, this.this$0, this.$create), composer, 54), (Function2) null, ComposableSingletons$MainActivityKt.INSTANCE.m5getLambda$1302092312$app_debug(), ComposableSingletons$MainActivityKt.INSTANCE.m7getLambda$17029783$app_debug(), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, $composer, 1772592, 0, 16276);
                        composer = $composer;
                    } else {
                        r0 = 1;
                    }
                    composer.endReplaceGroup();
                    SurfaceKt.Surface-T9BRK9s(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, (int) r0, (Object) null), (Shape) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getBackground-0d7_KjU(), 0L, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(1381643100, (boolean) r0, new AnonymousClass4(this.this$0, this.$state$delegate, this.$choose$delegate, this.$clipboard), composer, 54), composer, 12582918, 122);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }
        }
    }
