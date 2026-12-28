package explorer;

import android.app.Activity;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyItemScope;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import explorer.MainActivity;
import explorer.MainActivity$onCreate$1$5$4$2$1$1$1;
import java.time.Instant;
import java.util.Collection;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: MainActivity.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class MainActivity$onCreate$1$5$4$2$1$1$1 implements Function3<LazyItemScope, Composer, Integer, Unit> {
    final /* synthetic */ MutableState<Boolean> $choose$delegate;
    final /* synthetic */ State<Snapshot> $state$delegate;
    final /* synthetic */ MainActivity this$0;

    MainActivity$onCreate$1$5$4$2$1$1$1(MainActivity mainActivity, State<Snapshot> state, MutableState<Boolean> mutableState) {
        this.this$0 = mainActivity;
        this.$state$delegate = state;
        this.$choose$delegate = mutableState;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final Unit invoke$lambda$4$lambda$3(MainActivity mainActivity) {
        DashboardModel.refresh$default(mainActivity.getModel(), (Activity) mainActivity, false, "Exercise", 2, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final Unit invoke$lambda$6$lambda$5(MainActivity mainActivity, State $state$delegate) {
        DashboardModel.refresh$default(mainActivity.getModel(), (Activity) mainActivity, MainActivity.AnonymousClass1.invoke$lambda$11($state$delegate).getOutdoor(), null, 4, null);
        return Unit.INSTANCE;
    }

    /* compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.MainActivity$onCreate$1$5$4$2$1$1$1$6, reason: invalid class name */
    static final class AnonymousClass6 implements Function2<Composer, Integer, Unit> {
        final /* synthetic */ Connection $c;
        final /* synthetic */ boolean $ready;
        final /* synthetic */ State<Snapshot> $state$delegate;
        final /* synthetic */ MainActivity this$0;

        AnonymousClass6(Connection connection, MainActivity mainActivity, State<Snapshot> state, boolean z) {
            this.$c = connection;
            this.this$0 = mainActivity;
            this.$state$delegate = state;
            this.$ready = z;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
            invoke((Composer) p1, ((Number) p2).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Multi-variable type inference failed */
        public static final Unit invoke$lambda$2$lambda$1$lambda$0(MainActivity mainActivity, String $name, State $state$delegate) {
            mainActivity.getModel().refresh((Activity) mainActivity, MainActivity.AnonymousClass1.invoke$lambda$11($state$delegate).getOutdoor(), $name);
            return Unit.INSTANCE;
        }

        public final void invoke(Composer $composer, int $changed) {
            Composer composer = $composer;
            ComposerKt.sourceInformation(composer, "C*172@7952L356,180@8413L638,171@7896L1155:MainActivity.kt#vwezlt");
            if (($changed & 3) == 2 && composer.getSkipping()) {
                composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(34816599, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:167)");
            }
            Iterable<String> iterableSorted = CollectionsKt.sorted(SetsKt.plus(this.$c.getPermissions().keySet(), this.$c.getCheckErrors().keySet()));
            Connection connection = this.$c;
            final MainActivity mainActivity = this.this$0;
            final State<Snapshot> state = this.$state$delegate;
            boolean z = this.$ready;
            for (final String str : iterableSorted) {
                final String str2 = connection.getCheckErrors().get(str);
                final boolean zAreEqual = Intrinsics.areEqual(connection.getPermissions().get(str), true);
                composer.startReplaceGroup(-1746271574);
                ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
                boolean zChangedInstance = composer.changedInstance(mainActivity) | composer.changed(state) | composer.changed(str);
                Object objRememberedValue = $composer.rememberedValue();
                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                    Object obj = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$1$6$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return MainActivity$onCreate$1$5$4$2$1$1$1.AnonymousClass6.invoke$lambda$2$lambda$1$lambda$0(mainActivity, str, state);
                        }
                    };
                    $composer.updateRememberedValue(obj);
                    objRememberedValue = obj;
                }
                composer.endReplaceGroup();
                State<Snapshot> state2 = state;
                boolean z2 = z;
                ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, z2, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1169924036, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$1$6$1$2
                    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                        invoke((RowScope) p1, (Composer) p2, ((Number) p3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope $this$TextButton, Composer $composer2, int $changed2) {
                        long lime;
                        Intrinsics.checkNotNullParameter($this$TextButton, "$this$TextButton");
                        ComposerKt.sourceInformation($composer2, "C181@8459L550:MainActivity.kt#vwezlt");
                        if (($changed2 & 17) == 16 && $composer2.getSkipping()) {
                            $composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1169924036, $changed2, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:181)");
                        }
                        String str3 = str;
                        String str4 = str2;
                        if (str4 == null) {
                            str4 = zAreEqual ? "Granted" : "Request read";
                        }
                        String str5 = str3 + " · " + str4;
                        if (str2 != null) {
                            lime = MainActivityKt.getRed();
                        } else {
                            lime = zAreEqual ? MainActivityKt.getLime() : MainActivityKt.getOrange();
                        }
                        TextKt.Text--4IGK_g(str5, (Modifier) null, lime, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer2, 0, 0, 131066);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), composer, 805306368, 506);
                composer = $composer;
                mainActivity = mainActivity;
                z = z2;
                state = state2;
                connection = connection;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$8$lambda$7(MainActivity this$0, State $state$delegate) {
        DashboardModel.refresh$default(this$0.getModel(), null, MainActivity.AnonymousClass1.invoke$lambda$11($state$delegate).getOutdoor(), null, 5, null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$10$lambda$9(MutableState $choose$delegate) {
        MainActivity.AnonymousClass1.invoke$lambda$17($choose$delegate, true);
        return Unit.INSTANCE;
    }

    public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
        boolean z;
        boolean z2;
        int i;
        Intrinsics.checkNotNullParameter($this$item, "$this$item");
        ComposerKt.sourceInformation($composer, "C134@5613L10,132@5481L192,136@5706L495,146@6234L393,153@6775L59,152@6731L356,160@7172L51,159@7120L369,166@7555L1568,166@7522L1601,194@9208L42,193@9156L340,201@9581L17,200@9529L347,207@9909L48,208@9990L45,209@10068L46,210@10147L53,211@10233L32:MainActivity.kt#vwezlt");
        if (($changed & 17) == 16 && $composer.getSkipping()) {
            $composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-502937279, $changed, -1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:130)");
        }
        Connection c = MainActivity.AnonymousClass1.invoke$lambda$11(this.$state$delegate).getConnection();
        boolean ready = (MainActivity.AnonymousClass1.invoke$lambda$11(this.$state$delegate).getBusy() || MainActivity.AnonymousClass1.invoke$lambda$11(this.$state$delegate).getScanning()) ? false : true;
        TextKt.Text--4IGK_g("Running Data Explorer · 1.08", (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography($composer, MaterialTheme.$stable).getHeadlineMedium(), $composer, 6, 0, 65534);
        String str = "Samsung Health · " + c.getStatus();
        Iterable iterableValues = c.getPermissions().values();
        if (!(iterableValues instanceof Collection) || !((Collection) iterableValues).isEmpty()) {
            Iterator it = iterableValues.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z = true;
                    break;
                } else if (((Boolean) it.next()).booleanValue()) {
                    z = false;
                    break;
                }
            }
        } else {
            z = true;
        }
        TextKt.Text--4IGK_g(str, (Modifier) null, (z || !c.getCheckErrors().isEmpty()) ? MainActivityKt.getOrange() : MainActivityKt.getLime(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 0, 0, 131066);
        String sdk = c.getSdk();
        String str2 = "—";
        if (sdk == null) {
            sdk = "—";
        }
        String health = c.getHealth();
        if (health == null) {
            health = "—";
        }
        Instant lastRefresh = MainActivity.AnonymousClass1.invoke$lambda$11(this.$state$delegate).getLastRefresh();
        if (lastRefresh != null) {
            z2 = true;
            String strLocal$default = ModelKt.local$default(lastRefresh, null, 1, null);
            if (strLocal$default != null) {
                str2 = strLocal$default;
            }
        } else {
            z2 = true;
        }
        Iterable iterableValues2 = c.getPermissions().values();
        if ((iterableValues2 instanceof Collection) && ((Collection) iterableValues2).isEmpty()) {
            i = 0;
        } else {
            i = 0;
            Iterator it2 = iterableValues2.iterator();
            while (it2.hasNext()) {
                if (((Boolean) it2.next()).booleanValue() && (i = i + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        TextKt.Text--4IGK_g("SDK " + sdk + "   Health " + health + "\nLast refresh " + str2 + "\nREAD " + i + " / " + (c.getPermissions().size() + c.getCheckErrors().size()) + " granted · " + MainActivity.AnonymousClass1.invoke$lambda$11(this.$state$delegate).getZone(), (Modifier) null, MainActivityKt.getMuted(), 0L, (FontStyle) null, (FontWeight) null, MainActivityKt.getMono(), 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 1573248, 0, 131002);
        Composer composer = $composer;
        String error = c.getError();
        composer.startReplaceGroup(2008622686);
        ComposerKt.sourceInformation(composer, "*151@6675L21");
        if (error != null) {
            TextKt.Text--4IGK_g(error, (Modifier) null, MainActivityKt.getRed(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 384, 0, 131066);
            composer = $composer;
            Unit unit = Unit.INSTANCE;
        }
        composer.endReplaceGroup();
        composer.startReplaceGroup(5004770);
        ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
        boolean zChangedInstance = composer.changedInstance(this.this$0);
        final MainActivity mainActivity = this.this$0;
        Object objRememberedValue = $composer.rememberedValue();
        if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
            Object obj = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$1$$ExternalSyntheticLambda0
                public final Object invoke() {
                    return MainActivity$onCreate$1$5$4$2$1$1$1.invoke$lambda$4$lambda$3(mainActivity);
                }
            };
            $composer.updateRememberedValue(obj);
            objRememberedValue = obj;
        }
        composer.endReplaceGroup();
        ButtonKt.Button((Function0) objRememberedValue, SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ready, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableSingletons$MainActivityKt.INSTANCE.getLambda$1301020497$app_debug(), composer, 805306416, 504);
        composer.startReplaceGroup(-1633490746);
        ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
        boolean zChangedInstance2 = composer.changedInstance(this.this$0) | composer.changed(this.$state$delegate);
        final MainActivity mainActivity2 = this.this$0;
        final State<Snapshot> state = this.$state$delegate;
        Object objRememberedValue2 = $composer.rememberedValue();
        if (zChangedInstance2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
            Object obj2 = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$1$$ExternalSyntheticLambda1
                public final Object invoke() {
                    return MainActivity$onCreate$1$5$4$2$1$1$1.invoke$lambda$6$lambda$5(mainActivity2, state);
                }
            };
            $composer.updateRememberedValue(obj2);
            objRememberedValue2 = obj2;
        }
        composer.endReplaceGroup();
        ButtonKt.OutlinedButton((Function0) objRememberedValue2, SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ready, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableSingletons$MainActivityKt.INSTANCE.getLambda$1604102159$app_debug(), composer, 805306416, 504);
        MainActivityKt.Expand("Individual permissions", false, false, ComposableLambdaKt.rememberComposableLambda(34816599, true, new AnonymousClass6(c, this.this$0, this.$state$delegate, ready), composer, 54), composer, 3078, 6);
        composer.startReplaceGroup(-1633490746);
        ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
        boolean zChangedInstance3 = composer.changedInstance(this.this$0) | composer.changed(this.$state$delegate);
        final MainActivity mainActivity3 = this.this$0;
        final State<Snapshot> state2 = this.$state$delegate;
        Object objRememberedValue3 = $composer.rememberedValue();
        if (zChangedInstance3 || objRememberedValue3 == Composer.Companion.getEmpty()) {
            Object obj3 = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$1$$ExternalSyntheticLambda2
                public final Object invoke() {
                    return MainActivity$onCreate$1$5$4$2$1$1$1.invoke$lambda$8$lambda$7(mainActivity3, state2);
                }
            };
            $composer.updateRememberedValue(obj3);
            objRememberedValue3 = obj3;
        }
        composer.endReplaceGroup();
        ButtonKt.OutlinedButton((Function0) objRememberedValue3, SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ready, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableSingletons$MainActivityKt.INSTANCE.m6getLambda$1345605960$app_debug(), composer, 805306416, 504);
        composer.startReplaceGroup(5004770);
        ComposerKt.sourceInformation(composer, "CC(remember):MainActivity.kt#9igjgp");
        boolean zChanged = composer.changed(this.$choose$delegate);
        final MutableState<Boolean> mutableState = this.$choose$delegate;
        Object objRememberedValue4 = $composer.rememberedValue();
        if (zChanged || objRememberedValue4 == Composer.Companion.getEmpty()) {
            Object obj4 = new Function0() { // from class: explorer.MainActivity$onCreate$1$5$4$2$1$1$1$$ExternalSyntheticLambda3
                public final Object invoke() {
                    return MainActivity$onCreate$1$5$4$2$1$1$1.invoke$lambda$10$lambda$9(mutableState);
                }
            };
            $composer.updateRememberedValue(obj4);
            objRememberedValue4 = obj4;
        }
        Function0 function0 = (Function0) objRememberedValue4;
        composer.endReplaceGroup();
        ButtonKt.OutlinedButton(function0, SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ready && !MainActivity.AnonymousClass1.invoke$lambda$11(this.$state$delegate).getPanels().isEmpty(), (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableSingletons$MainActivityKt.INSTANCE.m4getLambda$1034214889$app_debug(), composer, 805306416, 504);
        TextKt.Text--4IGK_g("Direct from Samsung Health", (Modifier) null, MainActivityKt.getLime(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 390, 0, 131066);
        TextKt.Text--4IGK_g("Calculated or estimated", (Modifier) null, MainActivityKt.getBlue(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 390, 0, 131066);
        TextKt.Text--4IGK_g("No value or unsupported", (Modifier) null, MainActivityKt.getMuted(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 390, 0, 131066);
        TextKt.Text--4IGK_g("Permission missing or unknown", (Modifier) null, MainActivityKt.getOrange(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 390, 0, 131066);
        TextKt.Text--4IGK_g("Read failed", (Modifier) null, MainActivityKt.getRed(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 390, 0, 131066);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }
}
