package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimatableKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.material3.ColorSchemeKt;
import androidx.compose.material3.MaterialThemeKt;
import androidx.compose.material3.Shapes;
import androidx.compose.material3.SurfaceKt;
import androidx.compose.material3.Typography;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.saveable.RememberSaveableKt;
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.window.AndroidDialog_androidKt;
import androidx.compose.ui.window.DialogProperties;
import explorer.PlanEditorKt;
import java.time.LocalDate;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: PlanEditor.kt */
@Metadata(d1 = {"\u0000D\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0005\u001aA\u0010\u0000\u001a\u00020\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00010\tH\u0003¢\u0006\u0004\b\n\u0010\u000b\u001aO\u0010\f\u001a\u00020\u00012\u0006\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u00102\f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00120\u00032\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00010\u00142\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00010\tH\u0007¢\u0006\u0002\u0010\u0016\u001a)\u0010\u0017\u001a\u00020\u00012\u0006\u0010\u0018\u001a\u00020\u00042\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00010\tH\u0003¢\u0006\u0002\u0010\u0019¨\u0006\u001a²\u0006\n\u0010\u001b\u001a\u00020\u001cX\u008a\u008e\u0002²\u0006\n\u0010\u001d\u001a\u00020\u0004X\u008a\u008e\u0002²\u0006\n\u0010\u001e\u001a\u00020\u0004X\u008a\u008e\u0002²\u0006\n\u0010\u001f\u001a\u00020\u0004X\u008a\u008e\u0002²\u0006\n\u0010 \u001a\u00020\u0004X\u008a\u008e\u0002²\u0006\n\u0010!\u001a\u00020\u001cX\u008a\u008e\u0002"}, d2 = {"Choices", "", "options", "", "", "selected", "accent", "Landroidx/compose/ui/graphics/Color;", "select", "Lkotlin/Function1;", "Choices-FNF3uiM", "(Ljava/util/List;Ljava/lang/String;JLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "PlanEditor", "day", "Ljava/time/LocalDate;", "initial", "Lexplorer/Mark;", "sessions", "Lexplorer/SessionRef;", "dismiss", "Lkotlin/Function0;", "save", "(Ljava/time/LocalDate;Lexplorer/Mark;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "DistanceWheel", "value", "(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "app_debug", "strength", "", "run", "split", "distance", "note", "typing"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class PlanEditorKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Choices_FNF3uiM$lambda$5(List list, String str, long j, Function1 function1, int i, Composer composer, int i2) {
        m41ChoicesFNF3uiM(list, str, j, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit DistanceWheel$lambda$38(String str, Function1 function1, int i, Composer composer, int i2) {
        DistanceWheel(str, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit DistanceWheel$lambda$47(String str, Function1 function1, int i, Composer composer, int i2) {
        DistanceWheel(str, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanEditor$lambda$30(LocalDate localDate, Mark mark, List list, Function0 function0, Function1 function1, int i, Composer composer, int i2) {
        PlanEditor(localDate, mark, list, function0, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:101:0x0416  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x01b8  */
    /* renamed from: Choices-FNF3uiM, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m41ChoicesFNF3uiM(final java.util.List<java.lang.String> r84, final java.lang.String r85, final long r86, final kotlin.jvm.functions.Function1<? super java.lang.String, kotlin.Unit> r88, androidx.compose.runtime.Composer r89, final int r90) {
        /*
            Method dump skipped, instructions count: 1072
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanEditorKt.m41ChoicesFNF3uiM(java.util.List, java.lang.String, long, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Choices_FNF3uiM$lambda$4$lambda$3$lambda$1$lambda$0(Function1 $select, String $choice) {
        $select.invoke($choice);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r24v0 */
    /* JADX WARN: Type inference failed for: r24v5 */
    /* JADX WARN: Type inference failed for: r24v6 */
    /* JADX WARN: Type inference failed for: r24v8 */
    public static final void PlanEditor(final LocalDate localDate, final Mark mark, final List<SessionRef> list, final Function0<Unit> function0, final Function1<? super Mark, Unit> function1, Composer composer, final int i) {
        ?? r24;
        boolean z;
        List<SessionRef> list2;
        boolean z2;
        boolean zIsRun;
        boolean zContains;
        Object obj;
        MutableState mutableState;
        Composer composer2;
        boolean z3;
        Intrinsics.checkNotNullParameter(localDate, "day");
        Intrinsics.checkNotNullParameter(list, "sessions");
        Intrinsics.checkNotNullParameter(function0, "dismiss");
        Intrinsics.checkNotNullParameter(function1, "save");
        Composer composerStartRestartGroup = composer.startRestartGroup(-2147365698);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(PlanEditor)P(!1,2,4)44@1809L56,44@1792L73,45@1898L147,45@1881L164,47@2080L72,47@2063L89,48@2190L44,48@2173L61,49@2268L43,49@2251L60,55@2770L27,56@2835L2123,56@2802L2156:PlanEditor.kt#vwezlt");
        int i2 = i;
        if ((i & 6) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(localDate) ? 4 : 2;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(mark) ? 32 : 16;
        }
        if ((i & 384) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(list) ? 256 : 128;
        }
        if ((i & 3072) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function0) ? 2048 : 1024;
        }
        if ((i & 24576) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function1) ? 16384 : 8192;
        }
        int i3 = i2;
        if ((i3 & 9363) != 9362 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-2147365698, i3, -1, "explorer.PlanEditor (PlanEditor.kt:43)");
            }
            Object[] objArr = new Object[0];
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PlanEditor.kt#9igjgp");
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(mark);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                Function0 function02 = new Function0() { // from class: explorer.PlanEditorKt$$ExternalSyntheticLambda0
                    public final Object invoke() {
                        return PlanEditorKt.PlanEditor$lambda$7$lambda$6(mark);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function02);
                objRememberedValue = function02;
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState2 = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, composerStartRestartGroup, 0, 6);
            Object[] objArr2 = new Object[0];
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PlanEditor.kt#9igjgp");
            boolean zChangedInstance2 = composerStartRestartGroup.changedInstance(mark);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Function0 function03 = new Function0() { // from class: explorer.PlanEditorKt$$ExternalSyntheticLambda4
                    public final Object invoke() {
                        return PlanEditorKt.PlanEditor$lambda$12$lambda$11(mark);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function03);
                objRememberedValue2 = function03;
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState3 = (MutableState) RememberSaveableKt.rememberSaveable(objArr2, (Saver) null, (String) null, (Function0) objRememberedValue2, composerStartRestartGroup, 0, 6);
            Object[] objArr3 = new Object[0];
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PlanEditor.kt#9igjgp");
            boolean zChangedInstance3 = composerStartRestartGroup.changedInstance(mark);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance3 || objRememberedValue3 == Composer.Companion.getEmpty()) {
                Function0 function04 = new Function0() { // from class: explorer.PlanEditorKt$$ExternalSyntheticLambda5
                    public final Object invoke() {
                        return PlanEditorKt.PlanEditor$lambda$16$lambda$15(mark);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function04);
                objRememberedValue3 = function04;
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState4 = (MutableState) RememberSaveableKt.rememberSaveable(objArr3, (Saver) null, (String) null, (Function0) objRememberedValue3, composerStartRestartGroup, 0, 6);
            Object[] objArr4 = new Object[0];
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PlanEditor.kt#9igjgp");
            boolean zChangedInstance4 = composerStartRestartGroup.changedInstance(mark);
            Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance4 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                Function0 function05 = new Function0() { // from class: explorer.PlanEditorKt$$ExternalSyntheticLambda6
                    public final Object invoke() {
                        return PlanEditorKt.PlanEditor$lambda$20$lambda$19(mark);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function05);
                objRememberedValue4 = function05;
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState5 = (MutableState) RememberSaveableKt.rememberSaveable(objArr4, (Saver) null, (String) null, (Function0) objRememberedValue4, composerStartRestartGroup, 0, 6);
            Object[] objArr5 = new Object[0];
            composerStartRestartGroup.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PlanEditor.kt#9igjgp");
            boolean zChangedInstance5 = composerStartRestartGroup.changedInstance(mark);
            Object objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance5 || objRememberedValue5 == Composer.Companion.getEmpty()) {
                Function0 function06 = new Function0() { // from class: explorer.PlanEditorKt$$ExternalSyntheticLambda7
                    public final Object invoke() {
                        return PlanEditorKt.PlanEditor$lambda$24$lambda$23(mark);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function06);
                objRememberedValue5 = function06;
            }
            composerStartRestartGroup.endReplaceGroup();
            MutableState mutableState6 = (MutableState) RememberSaveableKt.rememberSaveable(objArr5, (Saver) null, (String) null, (Function0) objRememberedValue5, composerStartRestartGroup, 0, 6);
            final long jColor = ColorKt.Color(PlanEditor$lambda$8(mutableState2) ? 4294958848L : 4294913963L);
            List<SessionRef> list3 = list;
            if (!(list3 instanceof Collection) || !list3.isEmpty()) {
                Iterator it = list3.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        r24 = 1;
                        z = false;
                        break;
                    }
                    SessionRef sessionRef = (SessionRef) it.next();
                    if (PlanEditor$lambda$8(mutableState2)) {
                        z2 = true;
                        list2 = list3;
                        zIsRun = Intrinsics.areEqual(sessionRef.getType(), "OTHER");
                    } else {
                        list2 = list3;
                        z2 = true;
                        zIsRun = ModelKt.isRun(sessionRef.getType(), false);
                    }
                    if (zIsRun) {
                        z = z2 ? 1 : 0;
                        r24 = z2;
                        break;
                    }
                    list3 = list2;
                }
            } else {
                z = false;
                r24 = 1;
            }
            boolean z4 = z;
            if (PlanEditor$lambda$8(mutableState2)) {
                zContains = (mark != null ? mark.getKind() : null) == ActivityKind.Strength ? r24 : false;
            } else {
                ActivityKind[] activityKindArr = new ActivityKind[2];
                activityKindArr[0] = ActivityKind.Run;
                activityKindArr[r24] = ActivityKind.PB;
                zContains = CollectionsKt.contains(CollectionsKt.listOf(activityKindArr), mark != null ? mark.getKind() : null);
            }
            boolean z5 = zContains ? (mark == null || mark.getFilled() != (z3 = r24)) ? false : z3 : z4;
            try {
                Result.Companion companion = Result.Companion;
                obj = Result.constructor-impl(WorkoutKt.workoutPlan(PlanEditor$lambda$8(mutableState2) ? PlanEditor$lambda$17(mutableState4) : PlanEditor$lambda$13(mutableState3), PlanEditor$lambda$21(mutableState5), PlanEditor$lambda$25(mutableState6), z5));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.Companion;
                obj = Result.constructor-impl(ResultKt.createFailure(th));
            }
            if (Result.isFailure-impl(obj)) {
                obj = null;
            }
            final Mark mark2 = (Mark) obj;
            composerStartRestartGroup.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation(composerStartRestartGroup, "CC(remember):PlanEditor.kt#9igjgp");
            Object objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                mutableState = mutableState6;
                objRememberedValue6 = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            } else {
                mutableState = mutableState6;
            }
            final Animatable animatable = (Animatable) objRememberedValue6;
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState7 = mutableState;
            AndroidDialog_androidKt.Dialog(function0, (DialogProperties) null, ComposableLambdaKt.rememberComposableLambda(-165201643, true, new Function2<Composer, Integer, Unit>() { // from class: explorer.PlanEditorKt.PlanEditor.1
                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                    invoke((Composer) p1, ((Number) p2).intValue());
                    return Unit.INSTANCE;
                }

                /* compiled from: PlanEditor.kt */
                @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
                /* renamed from: explorer.PlanEditorKt$PlanEditor$1$2, reason: invalid class name */
                static final class AnonymousClass2 implements Function2<Composer, Integer, Unit> {
                    final /* synthetic */ long $accent;
                    final /* synthetic */ LocalDate $day;
                    final /* synthetic */ Function0<Unit> $dismiss;
                    final /* synthetic */ MutableState<String> $distance$delegate;
                    final /* synthetic */ MutableState<String> $note$delegate;
                    final /* synthetic */ Animatable<Float, AnimationVector1D> $pop;
                    final /* synthetic */ Mark $result;
                    final /* synthetic */ MutableState<String> $run$delegate;
                    final /* synthetic */ Function1<Mark, Unit> $save;
                    final /* synthetic */ MutableState<String> $split$delegate;
                    final /* synthetic */ MutableState<Boolean> $strength$delegate;

                    /* JADX WARN: Multi-variable type inference failed */
                    AnonymousClass2(Animatable<Float, AnimationVector1D> animatable, long j, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<String> mutableState3, MutableState<String> mutableState4, MutableState<String> mutableState5, Mark mark, Function1<? super Mark, Unit> function1, LocalDate localDate, Function0<Unit> function0) {
                        this.$pop = animatable;
                        this.$accent = j;
                        this.$strength$delegate = mutableState;
                        this.$split$delegate = mutableState2;
                        this.$run$delegate = mutableState3;
                        this.$distance$delegate = mutableState4;
                        this.$note$delegate = mutableState5;
                        this.$result = mark;
                        this.$save = function1;
                        this.$day = localDate;
                        this.$dismiss = function0;
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                        invoke((Composer) p1, ((Number) p2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer $composer, int $changed) {
                        ComposerKt.sourceInformation($composer, "C59@3058L239,66@3380L1562,59@3018L1924:PlanEditor.kt#vwezlt");
                        if (($changed & 3) == 2 && $composer.getSkipping()) {
                            $composer.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-653437719, $changed, -1, "explorer.PlanEditor.<anonymous>.<anonymous> (PlanEditor.kt:59)");
                        }
                        Modifier modifier = Modifier.Companion;
                        $composer.startReplaceGroup(5004770);
                        ComposerKt.sourceInformation($composer, "CC(remember):PlanEditor.kt#9igjgp");
                        boolean zChangedInstance = $composer.changedInstance(this.$pop);
                        final Animatable<Float, AnimationVector1D> animatable = this.$pop;
                        Object objRememberedValue = $composer.rememberedValue();
                        if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                            Object obj = new Function1() { // from class: explorer.PlanEditorKt$PlanEditor$1$2$$ExternalSyntheticLambda0
                                public final Object invoke(Object obj2) {
                                    return PlanEditorKt.AnonymousClass1.AnonymousClass2.invoke$lambda$1$lambda$0(animatable, (GraphicsLayerScope) obj2);
                                }
                            };
                            $composer.updateRememberedValue(obj);
                            objRememberedValue = obj;
                        }
                        $composer.endReplaceGroup();
                        SurfaceKt.Surface-T9BRK9s(GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) objRememberedValue), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(28)), Color.Companion.getWhite-0d7_KjU(), ColorKt.Color(4280558629L), 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(810076206, true, new C00012(this.$accent, this.$strength$delegate, this.$split$delegate, this.$run$delegate, this.$distance$delegate, this.$note$delegate, this.$result, this.$save, this.$day, this.$dismiss), $composer, 54), $composer, 12586368, 112);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final Unit invoke$lambda$1$lambda$0(Animatable $pop, GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        float t = ((Number) $pop.getValue()).floatValue();
                        $this$graphicsLayer.setAlpha(RangesKt.coerceIn(2 * t, 0.0f, 1.0f));
                        $this$graphicsLayer.setScaleX((0.26f * t) + 0.74f);
                        $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
                        float f = 1;
                        $this$graphicsLayer.setTranslationY((f - t) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(68)));
                        $this$graphicsLayer.setRotationZ((t - f) * 5.0f);
                        return Unit.INSTANCE;
                    }

                    /* compiled from: PlanEditor.kt */
                    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
                    /* renamed from: explorer.PlanEditorKt$PlanEditor$1$2$2, reason: invalid class name and collision with other inner class name */
                    static final class C00012 implements Function2<Composer, Integer, Unit> {
                        final /* synthetic */ long $accent;
                        final /* synthetic */ LocalDate $day;
                        final /* synthetic */ Function0<Unit> $dismiss;
                        final /* synthetic */ MutableState<String> $distance$delegate;
                        final /* synthetic */ MutableState<String> $note$delegate;
                        final /* synthetic */ Mark $result;
                        final /* synthetic */ MutableState<String> $run$delegate;
                        final /* synthetic */ Function1<Mark, Unit> $save;
                        final /* synthetic */ MutableState<String> $split$delegate;
                        final /* synthetic */ MutableState<Boolean> $strength$delegate;

                        /* JADX WARN: Multi-variable type inference failed */
                        C00012(long j, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<String> mutableState3, MutableState<String> mutableState4, MutableState<String> mutableState5, Mark mark, Function1<? super Mark, Unit> function1, LocalDate localDate, Function0<Unit> function0) {
                            this.$accent = j;
                            this.$strength$delegate = mutableState;
                            this.$split$delegate = mutableState2;
                            this.$run$delegate = mutableState3;
                            this.$distance$delegate = mutableState4;
                            this.$note$delegate = mutableState5;
                            this.$result = mark;
                            this.$save = function1;
                            this.$day = localDate;
                            this.$dismiss = function0;
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                            invoke((Composer) p1, ((Number) p2).intValue());
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$15$lambda$2$lambda$1(MutableState $strength$delegate, String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            PlanEditorKt.PlanEditor$lambda$9($strength$delegate, Intrinsics.areEqual(it, "Strength"));
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$15$lambda$4$lambda$3(MutableState $split$delegate, String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            PlanEditorKt.PlanEditor$lambda$18($split$delegate, it);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$15$lambda$6$lambda$5(MutableState $run$delegate, String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            PlanEditorKt.PlanEditor$lambda$14($run$delegate, it);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$15$lambda$8$lambda$7(MutableState $run$delegate, String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            PlanEditorKt.PlanEditor$lambda$14($run$delegate, it);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$15$lambda$10$lambda$9(MutableState $distance$delegate, String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            PlanEditorKt.PlanEditor$lambda$22($distance$delegate, it);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$15$lambda$12$lambda$11(MutableState $note$delegate, String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            PlanEditorKt.PlanEditor$lambda$26($note$delegate, it);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$15$lambda$14$lambda$13(Mark $result, Function1 $save) {
                            if ($result != null) {
                                $save.invoke($result);
                            }
                            return Unit.INSTANCE;
                        }

                        /* JADX WARN: Removed duplicated region for block: B:103:0x0607  */
                        /* JADX WARN: Removed duplicated region for block: B:106:0x0654  */
                        /* JADX WARN: Removed duplicated region for block: B:109:? A[RETURN, SYNTHETIC] */
                        /* JADX WARN: Removed duplicated region for block: B:43:0x03b6  */
                        /* JADX WARN: Removed duplicated region for block: B:44:0x03b8  */
                        /* JADX WARN: Removed duplicated region for block: B:47:0x03d2  */
                        /* JADX WARN: Removed duplicated region for block: B:51:0x03de  */
                        /* JADX WARN: Removed duplicated region for block: B:55:0x0407  */
                        /* JADX WARN: Removed duplicated region for block: B:63:0x045b  */
                        /* JADX WARN: Removed duplicated region for block: B:88:0x0569  */
                        /* JADX WARN: Removed duplicated region for block: B:92:0x0573  */
                        /* JADX WARN: Removed duplicated region for block: B:95:0x05c5  */
                        /* JADX WARN: Removed duplicated region for block: B:96:0x05c8  */
                        /* JADX WARN: Removed duplicated region for block: B:99:0x05fd  */
                        /*
                            Code decompiled incorrectly, please refer to instructions dump.
                            To view partially-correct add '--show-bad-code' argument
                        */
                        public final void invoke(androidx.compose.runtime.Composer r108, int r109) {
                            /*
                                Method dump skipped, instructions count: 1624
                                To view this dump add '--comments-level debug' option
                            */
                            throw new UnsupportedOperationException("Method not decompiled: explorer.PlanEditorKt.AnonymousClass1.AnonymousClass2.C00012.invoke(androidx.compose.runtime.Composer, int):void");
                        }
                    }
                }

                public final void invoke(Composer $composer, int $changed) {
                    ComposerKt.sourceInformation($composer, "C57@2866L58,57@2845L79,58@3004L1948,58@2933L2019:PlanEditor.kt#vwezlt");
                    if (($changed & 3) == 2 && $composer.getSkipping()) {
                        $composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-165201643, $changed, -1, "explorer.PlanEditor.<anonymous> (PlanEditor.kt:57)");
                    }
                    Unit unit = Unit.INSTANCE;
                    $composer.startReplaceGroup(5004770);
                    ComposerKt.sourceInformation($composer, "CC(remember):PlanEditor.kt#9igjgp");
                    boolean zChangedInstance6 = $composer.changedInstance(animatable);
                    Animatable<Float, AnimationVector1D> animatable2 = animatable;
                    Object objRememberedValue7 = $composer.rememberedValue();
                    if (zChangedInstance6 || objRememberedValue7 == Composer.Companion.getEmpty()) {
                        Object obj2 = (Function2) new PlanEditorKt$PlanEditor$1$1$1(animatable2, null);
                        $composer.updateRememberedValue(obj2);
                        objRememberedValue7 = obj2;
                    }
                    $composer.endReplaceGroup();
                    EffectsKt.LaunchedEffect(unit, (Function2) objRememberedValue7, $composer, 6);
                    MaterialThemeKt.MaterialTheme(ColorSchemeKt.lightColorScheme-C-Xl9yA$default(ColorKt.Color(4287955146L), 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, -2, 15, (Object) null), (Shapes) null, (Typography) null, ComposableLambdaKt.rememberComposableLambda(-653437719, true, new AnonymousClass2(animatable, jColor, mutableState2, mutableState4, mutableState3, mutableState5, mutableState7, mark2, function1, localDate, function0), $composer, 54), $composer, 3072, 6);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, ((i3 >> 9) & 14) | 384, 2);
            composer2 = composerStartRestartGroup;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            composer2 = composerStartRestartGroup;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.PlanEditorKt$$ExternalSyntheticLambda8
                public final Object invoke(Object obj2, Object obj3) {
                    return PlanEditorKt.PlanEditor$lambda$30(localDate, mark, list, function0, function1, i, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState PlanEditor$lambda$7$lambda$6(Mark $initial) {
        return SnapshotStateKt.mutableStateOf$default(Boolean.valueOf(($initial != null ? $initial.getKind() : null) == ActivityKind.Strength), (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean PlanEditor$lambda$8(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanEditor$lambda$9(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0031  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final androidx.compose.runtime.MutableState PlanEditor$lambda$12$lambda$11(explorer.Mark r6) {
        /*
            r0 = 0
            if (r6 == 0) goto L8
            explorer.ActivityKind r1 = r6.getKind()
            goto L9
        L8:
            r1 = r0
        L9:
            explorer.ActivityKind r2 = explorer.ActivityKind.PB
            r3 = 2
            if (r1 != r2) goto L11
            java.lang.String r1 = "PB"
            goto L33
        L11:
            if (r6 == 0) goto L31
            java.lang.String r1 = r6.getPlan()
            if (r1 == 0) goto L31
            java.lang.String r2 = "K "
            java.lang.String r1 = kotlin.text.StringsKt.substringAfter$default(r1, r2, r0, r3, r0)
            if (r1 == 0) goto L31
            r2 = r1
            r4 = 0
            java.util.List r5 = explorer.WorkoutKt.getRunOptions()
            boolean r2 = r5.contains(r2)
            if (r2 == 0) goto L2e
            goto L2f
        L2e:
            r1 = r0
        L2f:
            if (r1 != 0) goto L33
        L31:
            java.lang.String r1 = "Easy"
        L33:
            androidx.compose.runtime.MutableState r0 = androidx.compose.runtime.SnapshotStateKt.mutableStateOf$default(r1, r0, r3, r0)
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanEditorKt.PlanEditor$lambda$12$lambda$11(explorer.Mark):androidx.compose.runtime.MutableState");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String PlanEditor$lambda$13(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanEditor$lambda$14(MutableState<String> mutableState, String str) {
        mutableState.setValue(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState PlanEditor$lambda$16$lambda$15(Mark $initial) {
        return SnapshotStateKt.mutableStateOf$default(Intrinsics.areEqual($initial != null ? $initial.getPlan() : null, "Lower body") ? "Lower" : "Upper", (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String PlanEditor$lambda$17(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanEditor$lambda$18(MutableState<String> mutableState, String str) {
        mutableState.setValue(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState PlanEditor$lambda$20$lambda$19(Mark $initial) {
        return SnapshotStateKt.mutableStateOf$default(WorkoutKt.initialKm($initial != null ? $initial.getPlan() : null), (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String PlanEditor$lambda$21(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanEditor$lambda$22(MutableState<String> mutableState, String str) {
        mutableState.setValue(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState PlanEditor$lambda$24$lambda$23(Mark $initial) {
        String note = $initial != null ? $initial.getNote() : null;
        if (note == null) {
            note = "";
        }
        return SnapshotStateKt.mutableStateOf$default(note, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String PlanEditor$lambda$25(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanEditor$lambda$26(MutableState<String> mutableState, String str) {
        mutableState.setValue(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0230  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0240  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0261  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x02ad  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x030f  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x03a1  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void DistanceWheel(final java.lang.String r61, final kotlin.jvm.functions.Function1<? super java.lang.String, kotlin.Unit> r62, androidx.compose.runtime.Composer r63, final int r64) {
        /*
            Method dump skipped, instructions count: 1362
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanEditorKt.DistanceWheel(java.lang.String, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState DistanceWheel$lambda$32$lambda$31() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean DistanceWheel$lambda$33(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    private static final void DistanceWheel$lambda$34(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit DistanceWheel$lambda$37$lambda$36$lambda$35(MutableState $typing$delegate) {
        DistanceWheel$lambda$34($typing$delegate, !DistanceWheel$lambda$33($typing$delegate));
        return Unit.INSTANCE;
    }
}
