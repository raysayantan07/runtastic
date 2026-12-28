package explorer;

import android.content.Context;
import android.content.SharedPreferences;
import android.media.AudioAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import androidx.activity.compose.BackHandlerKt;
import androidx.compose.animation.AnimationModifierKt;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimatableKt;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.foundation.BackgroundKt;
import androidx.compose.foundation.BorderKt;
import androidx.compose.foundation.CanvasKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.gestures.ForEachGestureKt;
import androidx.compose.foundation.gestures.TapGestureDetectorKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.BoxWithConstraintsKt;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.OffsetKt;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.layout.SpacerKt;
import androidx.compose.foundation.layout.WindowInsets;
import androidx.compose.foundation.layout.WindowInsetsKt;
import androidx.compose.foundation.layout.WindowInsetsPaddingKt;
import androidx.compose.foundation.layout.WindowInsetsSides;
import androidx.compose.foundation.layout.WindowInsetsSizeKt;
import androidx.compose.foundation.layout.WindowInsets_androidKt;
import androidx.compose.foundation.shape.GenericShape;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.FloatState;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.PrimitiveSnapshotStateKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.saveable.RememberSaveableKt;
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.geometry.CornerRadius;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.AndroidPath_androidKt;
import androidx.compose.ui.graphics.ClipOp;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.PathEffect;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.graphics.StrokeCap;
import androidx.compose.ui.graphics.TransformOriginKt;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.graphics.drawscope.DrawContext;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.drawscope.DrawStyle;
import androidx.compose.ui.graphics.drawscope.Stroke;
import androidx.compose.ui.hapticfeedback.HapticFeedback;
import androidx.compose.ui.hapticfeedback.HapticFeedbackType;
import androidx.compose.ui.input.pointer.AwaitPointerEventScope;
import androidx.compose.ui.input.pointer.PointerEventPass;
import androidx.compose.ui.input.pointer.PointerInputChange;
import androidx.compose.ui.input.pointer.PointerInputEventHandler;
import androidx.compose.ui.input.pointer.PointerInputScope;
import androidx.compose.ui.input.pointer.SuspendingPointerInputFilterKt;
import androidx.compose.ui.layout.LayoutCoordinates;
import androidx.compose.ui.layout.LayoutCoordinatesKt;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.layout.OnGloballyPositionedModifierKt;
import androidx.compose.ui.layout.OnRemeasuredModifierKt;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.semantics.LiveRegionMode;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.semantics.SemanticsModifierKt;
import androidx.compose.ui.semantics.SemanticsPropertiesKt;
import androidx.compose.ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.Font;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontFamilyKt;
import androidx.compose.ui.text.font.FontKt;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.text.style.TextOverflow;
import androidx.compose.ui.unit.Constraints;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.IntOffset;
import androidx.compose.ui.unit.IntSize;
import androidx.compose.ui.unit.LayoutDirection;
import androidx.compose.ui.unit.TextUnitKt;
import dev.running.explorer.R;
import explorer.PlanHomeKt;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
import java.time.chrono.ChronoLocalDate;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.RestrictedSuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Job;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000¬\u0001\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u001a6\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u00012\u001d\u0010\n\u001a\u0019\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\b0\u000b¢\u0006\u0002\b\rH\u0007¢\u0006\u0004\b\u000e\u0010\u000f\u001a3\u0010\u0010\u001a\u00020\b2\f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\f0\u00122\u0006\u0010\u0013\u001a\u00020\u00142\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\b0\u0012H\u0003¢\u0006\u0004\b\u0016\u0010\u0017\u001a-\u0010\u0018\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\f2\u0006\u0010\u0013\u001a\u00020\u00142\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\b0\u0012H\u0003¢\u0006\u0004\b\u0019\u0010\u001a\u001aC\u0010\u001b\u001a\u00020\b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u0013\u001a\u00020\u00142\f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\f0\u00122\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\b0\u0012H\u0003¢\u0006\u0004\b \u0010!\u001a\u0011\u0010#\u001a\u00020\u0001*\u00020$H\u0002¢\u0006\u0002\u0010%\u001a\u0010\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\u001fH\u0002\u001aÅ\u0001\u0010)\u001a\u00020\b2\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020\u00142\u0006\u0010-\u001a\u00020\u001f2\u0006\u0010.\u001a\u00020\u001f2\u0006\u0010/\u001a\u00020\u001f2\b\u00100\u001a\u0004\u0018\u0001012\f\u00102\u001a\b\u0012\u0004\u0012\u000204032\u0006\u00105\u001a\u00020\u001d2\u0006\u00106\u001a\u00020\u001f2\u0006\u00107\u001a\u00020\u001f2\b\u00108\u001a\u0004\u0018\u0001092\u0006\u0010:\u001a\u0002092\u0012\u0010;\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020\b0<2\f\u0010=\u001a\b\u0012\u0004\u0012\u00020\b0\u00122\u0012\u0010>\u001a\u000e\u0012\u0004\u0012\u000201\u0012\u0004\u0012\u00020\b0<2\u0006\u0010?\u001a\u00020\u001f2\f\u0010@\u001a\b\u0012\u0004\u0012\u00020\b0\u0012H\u0003¢\u0006\u0004\bA\u0010B\u001a[\u0010C\u001a\u00020\b*\u00020D2\u0006\u00106\u001a\u00020\u001f2\u0006\u0010?\u001a\u00020\u001f2\u0006\u0010E\u001a\u00020\u001f2\u0006\u0010F\u001a\u00020\u001f2\u0006\u0010G\u001a\u00020H2\u0012\u0010I\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020\b0<2\f\u0010J\u001a\b\u0012\u0004\u0012\u00020\b0\u0012H\u0003¢\u0006\u0002\u0010K\u001aI\u0010L\u001a\u00020\b2\u0006\u00106\u001a\u00020\u001f2\u0006\u0010E\u001a\u00020\u001f2\u0006\u0010F\u001a\u00020\u001f2\u0006\u0010M\u001a\u00020\u001f2\f\u0010I\u001a\b\u0012\u0004\u0012\u00020\b0\u00122\f\u0010J\u001a\b\u0012\u0004\u0012\u00020\b0\u0012H\u0003¢\u0006\u0002\u0010N\u001a\u0015\u0010O\u001a\u00020\b2\u0006\u00105\u001a\u00020\u001dH\u0003¢\u0006\u0002\u0010P\"\u0010\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0003\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0004\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0010\u0010\"\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002¨\u0006Q²\u0006\n\u0010R\u001a\u00020\u001fX\u008a\u008e\u0002²\u0006\n\u0010S\u001a\u00020\fX\u008a\u008e\u0002²\u0006\f\u0010T\u001a\u0004\u0018\u00010UX\u008a\u008e\u0002²\u0006\n\u0010V\u001a\u00020\u001fX\u008a\u008e\u0002²\u0006\u0012\u0010-\u001a\n W*\u0004\u0018\u00010+0+X\u008a\u008e\u0002²\u0006\n\u00106\u001a\u00020\u001fX\u008a\u008e\u0002²\u0006\n\u0010?\u001a\u00020\u001fX\u008a\u008e\u0002²\u0006\f\u0010X\u001a\u0004\u0018\u00010+X\u008a\u008e\u0002²\u0006\n\u0010Y\u001a\u00020HX\u008a\u008e\u0002²\u0006\f\u0010Z\u001a\u0004\u0018\u00010HX\u008a\u008e\u0002²\u0006\f\u00108\u001a\u0004\u0018\u000109X\u008a\u008e\u0002²\u0006\n\u0010[\u001a\u00020\fX\u008a\u0084\u0002²\u0006\n\u0010\\\u001a\u00020\fX\u008a\u0084\u0002²\u0006\u0010\u0010]\u001a\b\u0012\u0004\u0012\u00020\b0\u0012X\u008a\u0084\u0002²\u0006\u0010\u0010^\u001a\b\u0012\u0004\u0012\u00020\b0\u0012X\u008a\u0084\u0002²\u0006\u0016\u0010_\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020\b0<X\u008a\u0084\u0002²\u0006\n\u0010`\u001a\u00020\u001fX\u008a\u0084\u0002²\u0006\u0016\u0010a\u001a\u000e\u0012\u0004\u0012\u000201\u0012\u0004\u0012\u00020\b0<X\u008a\u0084\u0002²\u0006\n\u0010b\u001a\u00020HX\u008a\u008e\u0002²\u0006\n\u0010\\\u001a\u00020\fX\u008a\u008e\u0002²\u0006\n\u0010c\u001a\u00020\u001fX\u008a\u008e\u0002²\u0006\n\u0010d\u001a\u00020\u0014X\u008a\u0084\u0002²\u0006\f\u0010e\u001a\u0004\u0018\u00010fX\u008a\u008e\u0002²\u0006\f\u0010g\u001a\u0004\u0018\u00010hX\u008a\u008e\u0002²\u0006\n\u0010i\u001a\u00020jX\u008a\u008e\u0002²\u0006\n\u0010k\u001a\u00020lX\u008a\u008e\u0002"}, d2 = {"pink", "Landroidx/compose/ui/graphics/Color;", "J", "violet", "ink", "condensed", "Landroidx/compose/ui/text/font/FontFamily;", "PlanHome", "", "paper", "scene", "Lkotlin/Function2;", "", "Landroidx/compose/runtime/Composable;", "PlanHome-Iv8Zu3U", "(JLkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;I)V", "MovingTab", "progress", "Lkotlin/Function0;", "peek", "Landroidx/compose/ui/unit/Dp;", "toggle", "MovingTab-rAjV9yQ", "(Lkotlin/jvm/functions/Function0;FLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "PlanTab", "PlanTab-rAjV9yQ", "(FFLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "PlanCalendar", "previews", "Lexplorer/PreviewState;", "open", "", "PlanCalendar-942rkJo", "(Lexplorer/PreviewState;ZFLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "yellow", "tint", "Lexplorer/ActivityKind;", "(Lexplorer/ActivityKind;)J", "badge", "Landroidx/compose/foundation/shape/GenericShape;", "star", "HistoryDay", "date", "Ljava/time/LocalDate;", "side", "today", "future", "adjacent", "mark", "Lexplorer/Mark;", "sessions", "", "Lexplorer/SessionRef;", "state", "editing", "selected", "lifted", "", "index", "lift", "Lkotlin/Function1;", "choose", "commit", "direct", "editDay", "HistoryDay-vyfIt0E", "(Ljava/time/LocalDate;FZZZLexplorer/Mark;Ljava/util/List;Lexplorer/PreviewState;ZZLjava/lang/Integer;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V", "FooterControls", "Landroidx/compose/foundation/layout/BoxScope;", "details", "compact", "hint", "", "begin", "finish", "(Landroidx/compose/foundation/layout/BoxScope;ZZZZLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "PlanAction", "enabled", "(ZZZZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "PreviewOverlay", "(Lexplorer/PreviewState;Landroidx/compose/runtime/Composer;I)V", "app_debug", "expanded", "fraction", "motion", "Lkotlinx/coroutines/Job;", "menu", "kotlin.jvm.PlatformType", "first", "feedback", "editorDate", "alpha", "elevation", "click", "showEditor", "onLift", "canEdit", "onCommit", "lastHint", "busy", "width", "displayed", "Lexplorer/PreviewTarget;", "full", "Lexplorer/OpenDay;", "measured", "Landroidx/compose/ui/unit/IntSize;", "rect", "Landroidx/compose/ui/geometry/Rect;"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class PlanHomeKt {
    private static final long pink = ColorKt.Color(4294913963L);
    private static final long violet = ColorKt.Color(4287955146L);
    private static final long ink = ColorKt.Color(4280558629L);
    private static final FontFamily condensed = FontFamilyKt.FontFamily(new Font[]{FontKt.Font-YpTlLL0$default(R.font.anton, (FontWeight) null, 0, 0, 14, (Object) null)});
    private static final long yellow = ColorKt.Color(4294958848L);

    /* compiled from: PlanHome.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ActivityKind.values().length];
            try {
                iArr[ActivityKind.Run.ordinal()] = 1;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[ActivityKind.PB.ordinal()] = 2;
            } catch (NoSuchFieldError e2) {
            }
            try {
                iArr[ActivityKind.Strength.ordinal()] = 3;
            } catch (NoSuchFieldError e3) {
            }
            try {
                iArr[ActivityKind.Race.ordinal()] = 4;
            } catch (NoSuchFieldError e4) {
            }
            try {
                iArr[ActivityKind.Rest.ordinal()] = 5;
            } catch (NoSuchFieldError e5) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$164(BoxScope boxScope, boolean z, boolean z2, boolean z3, boolean z4, String str, Function1 function1, Function0 function0, int i, Composer composer, int i2) {
        FooterControls(boxScope, z, z2, z3, z4, str, function1, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HistoryDay_vyfIt0E$lambda$130(LocalDate localDate, float f, boolean z, boolean z2, boolean z3, Mark mark, List list, PreviewState previewState, boolean z4, boolean z5, Integer num, int i, Function1 function1, Function0 function0, Function1 function12, boolean z6, Function0 function02, int i2, int i3, Composer composer, int i4) throws NoWhenBranchMatchedException {
        m60HistoryDayvyfIt0E(localDate, f, z, z2, z3, mark, list, previewState, z4, z5, num, i, function1, function0, function12, z6, function02, composer, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MovingTab_rAjV9yQ$lambda$19(Function0 function0, float f, Function0 function02, int i, Composer composer, int i2) {
        m61MovingTabrAjV9yQ(function0, f, function02, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanAction$lambda$182(boolean z, boolean z2, boolean z3, boolean z4, Function0 function0, Function0 function02, int i, Composer composer, int i2) {
        PlanAction(z, z2, z3, z4, function0, function02, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanCalendar_942rkJo$lambda$84(PreviewState previewState, boolean z, float f, Function0 function0, Function0 function02, int i, Composer composer, int i2) {
        m62PlanCalendar942rkJo(previewState, z, f, function0, function02, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanHome_Iv8Zu3U$lambda$15(long j, Function4 function4, int i, Composer composer, int i2) {
        m63PlanHomeIv8Zu3U(j, function4, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanTab_rAjV9yQ$lambda$32(float f, float f2, Function0 function0, int i, Composer composer, int i2) {
        m64PlanTabrAjV9yQ(f, f2, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PreviewOverlay$lambda$197(PreviewState previewState, int i, Composer composer, int i2) {
        PreviewOverlay(previewState, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PreviewOverlay$lambda$198(PreviewState previewState, int i, Composer composer, int i2) {
        PreviewOverlay(previewState, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    private static void maybeTab(Function0 function0, float f, Function0 function02, Composer composer, int i) {
        if (f != 0.0f) {
            m61MovingTabrAjV9yQ(function0, f, function02, composer, i);
        }
    }

    public static final boolean touchPulse(Context context, long j, int i) {
        Vibrator vibrator = (Vibrator) context.getSystemService("vibrator");
        if (vibrator == null || !vibrator.hasVibrator()) {
            return false;
        }
        AudioAttributes.Builder builder = new AudioAttributes.Builder();
        builder.setUsage(13);
        builder.setContentType(4);
        vibrator.vibrate(VibrationEffect.createOneShot(j, i), builder.build());
        return true;
    }

    /* renamed from: PlanHome-Iv8Zu3U, reason: not valid java name */
    public static final void m63PlanHomeIv8Zu3U(final long paper, Function4<? super Float, ? super Float, ? super Composer, ? super Integer, Unit> function4, Composer $composer, final int $changed) {
        MutableState expanded$delegate;
        final Function4<? super Float, ? super Float, ? super Composer, ? super Integer, Unit> function42 = function4;
        Intrinsics.checkNotNullParameter(function42, "scene");
        Composer $composer2 = $composer.startRestartGroup(923114649);
        ComposerKt.sourceInformation($composer2, "C(PlanHome)P(0:c#ui.graphics.Color)48@1862L25,48@1845L42,49@1908L57,50@1982L24,51@2025L39,63@2393L17,63@2366L44,64@2428L27,65@2548L301,65@2460L2432:PlanHome.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(paper) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changedInstance(function42) ? 32 : 16;
        }
        if (($dirty & 19) == 18 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(923114649, $dirty, -1, "explorer.PlanHome (PlanHome.kt:47)");
            }
            Object[] objArr = new Object[0];
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue = $composer2.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function0() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda0
                    public final Object invoke() {
                        return PlanHomeKt.PlanHome_Iv8Zu3U$lambda$1$lambda$0();
                    }
                };
                $composer2.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            $composer2.endReplaceGroup();
            final MutableState expanded$delegate2 = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, $composer2, 3072, 6);
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue2 = $composer2.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object objMutableFloatStateOf = PrimitiveSnapshotStateKt.mutableFloatStateOf(PlanHome_Iv8Zu3U$lambda$2(expanded$delegate2) ? 1.0f : 0.0f);
                $composer2.updateRememberedValue(objMutableFloatStateOf);
                objRememberedValue2 = objMutableFloatStateOf;
            }
            final MutableFloatState fraction$delegate = (MutableFloatState) objRememberedValue2;
            $composer2.endReplaceGroup();
            ComposerKt.sourceInformationMarkerStart($composer2, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart($composer2, -954203484, "CC(remember):Effects.kt#9igjgp");
            Object objRememberedValue3 = $composer2.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                Object objCreateCompositionCoroutineScope = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, $composer2);
                $composer2.updateRememberedValue(objCreateCompositionCoroutineScope);
                objRememberedValue3 = objCreateCompositionCoroutineScope;
            }
            final CoroutineScope scope = (CoroutineScope) objRememberedValue3;
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue4 = $composer2.rememberedValue();
            if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                Object objMutableStateOf$default = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer2.updateRememberedValue(objMutableStateOf$default);
                objRememberedValue4 = objMutableStateOf$default;
            }
            final MutableState motion$delegate = (MutableState) objRememberedValue4;
            $composer2.endReplaceGroup();
            boolean z = PlanHome_Iv8Zu3U$lambda$5(fraction$delegate) > 0.0f;
            $composer2.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChanged = $composer2.changed(expanded$delegate2) | $composer2.changedInstance(scope);
            Object objRememberedValue5 = $composer2.rememberedValue();
            if (zChanged || objRememberedValue5 == Composer.Companion.getEmpty()) {
                Object obj2 = new Function0() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda11
                    public final Object invoke() {
                        return PlanHomeKt.PlanHome_Iv8Zu3U$lambda$11$lambda$10(scope, motion$delegate, expanded$delegate2, fraction$delegate);
                    }
                };
                $composer2.updateRememberedValue(obj2);
                objRememberedValue5 = obj2;
            }
            $composer2.endReplaceGroup();
            BackHandlerKt.BackHandler(z, (Function0) objRememberedValue5, $composer2, 0, 0);
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue6 = $composer2.rememberedValue();
            if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                Object previewState = new PreviewState();
                $composer2.updateRememberedValue(previewState);
                objRememberedValue6 = previewState;
            }
            final PreviewState previews = (PreviewState) objRememberedValue6;
            $composer2.endReplaceGroup();
            Modifier modifier = BackgroundKt.background-bw27NRU$default(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), ColorKt.lerp-jxsXWHM(paper, pink, PlanHome_Iv8Zu3U$lambda$5(fraction$delegate)), (Shape) null, 2, (Object) null);
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChangedInstance = $composer2.changedInstance(previews);
            Object objRememberedValue7 = $composer2.rememberedValue();
            if (zChangedInstance || objRememberedValue7 == Composer.Companion.getEmpty()) {
                expanded$delegate = expanded$delegate2;
                Object obj3 = (PointerInputEventHandler) new PointerInputEventHandler() { // from class: explorer.PlanHomeKt$PlanHome$2$1

                    /* compiled from: PlanHome.kt */
                    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                    @DebugMetadata(c = "explorer.PlanHomeKt$PlanHome$2$1$1", f = "PlanHome.kt", i = {}, l = {68}, m = "invokeSuspend", n = {}, s = {})
                    /* renamed from: explorer.PlanHomeKt$PlanHome$2$1$1, reason: invalid class name */
                    static final class AnonymousClass1 extends RestrictedSuspendLambda implements Function2<AwaitPointerEventScope, Continuation<? super Unit>, Object> {
                        final /* synthetic */ PreviewState $previews;
                        private /* synthetic */ Object L$0;
                        int label;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        AnonymousClass1(PreviewState previewState, Continuation<? super AnonymousClass1> continuation) {
                            super(2, continuation);
                            this.$previews = previewState;
                        }

                        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$previews, continuation);
                            anonymousClass1.L$0 = obj;
                            return anonymousClass1;
                        }

                        public final Object invoke(AwaitPointerEventScope awaitPointerEventScope, Continuation<? super Unit> continuation) {
                            return create(awaitPointerEventScope, continuation).invokeSuspend(Unit.INSTANCE);
                        }

                        public final Object invokeSuspend(Object $result) {
                            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                            switch (this.label) {
                                case 0:
                                    ResultKt.throwOnFailure($result);
                                    AwaitPointerEventScope $this$awaitEachGesture = (AwaitPointerEventScope) this.L$0;
                                    this.label = 1;
                                    Object objAwaitFirstDown = TapGestureDetectorKt.awaitFirstDown($this$awaitEachGesture, false, PointerEventPass.Initial, (Continuation) this);
                                    if (objAwaitFirstDown != coroutine_suspended) {
                                        $result = objAwaitFirstDown;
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
                            PointerInputChange down = (PointerInputChange) $result;
                            if (!this.$previews.getBounds().contains-k-4lQ0M(down.getPosition-F1C5BW0())) {
                                PreviewState previewState = this.$previews;
                                PreviewTarget target = this.$previews.getTarget();
                                previewState.setPrevious(target != null ? target.getDate() : null);
                                this.$previews.setTarget(null);
                            }
                            return Unit.INSTANCE;
                        }
                    }

                    public final Object invoke(PointerInputScope $this$pointerInput, Continuation<? super Unit> continuation) {
                        Object objAwaitEachGesture = ForEachGestureKt.awaitEachGesture($this$pointerInput, new AnonymousClass1(previews, null), continuation);
                        return objAwaitEachGesture == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objAwaitEachGesture : Unit.INSTANCE;
                    }
                };
                $composer2.updateRememberedValue(obj3);
                objRememberedValue7 = obj3;
            } else {
                expanded$delegate = expanded$delegate2;
            }
            $composer2.endReplaceGroup();
            Modifier modifierPointerInput = SuspendingPointerInputFilterKt.pointerInput(modifier, previews, (PointerInputEventHandler) objRememberedValue7);
            ComposerKt.sourceInformationMarkerStart($composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer2.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer2, modifierPointerInput);
            Function0 constructor = ComposeUiNode.Companion.getConstructor();
            int i = ((((0 << 3) & 112) << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                $composer2.createNode(constructor);
            } else {
                $composer2.useNode();
            }
            Composer composer = Updater.constructor-impl($composer2);
            Updater.set-impl(composer, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i2 = (i >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            int i3 = ((0 >> 6) & 112) | 6;
            BoxScope boxScope = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart($composer2, 1527275003, "C74@2936L11,74@2983L1697,74@2861L1819,110@4816L11,109@4689L164,111@4862L24:PlanHome.kt#vwezlt");
            function42 = function4;
            BoxWithConstraintsKt.BoxWithConstraints(WindowInsetsPaddingKt.windowInsetsPadding(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), WindowInsetsKt.only-bOOhFvg(WindowInsets_androidKt.getSafeDrawing(WindowInsets.Companion, $composer2, 6), WindowInsetsSides.Companion.getVertical-JoeWqyM())), (Alignment) null, false, ComposableLambdaKt.rememberComposableLambda(1861499509, true, new PlanHomeKt$PlanHome$3$1(expanded$delegate, scope, fraction$delegate, function42, motion$delegate, previews), $composer2, 54), $composer2, 3072, 6);
            BoxKt.Box(BackgroundKt.background-bw27NRU$default(WindowInsetsSizeKt.windowInsetsBottomHeight(SizeKt.fillMaxWidth(boxScope.align(Modifier.Companion, Alignment.Companion.getBottomCenter()), (PlanHome_Iv8Zu3U$lambda$5(fraction$delegate) * 0.12f) + 0.88f), WindowInsets_androidKt.getSafeDrawing(WindowInsets.Companion, $composer2, 6)), Color.Companion.getWhite-0d7_KjU(), (Shape) null, 2, (Object) null), $composer2, 0);
            PreviewOverlay(previews, $composer2, 0);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda22
                public final Object invoke(Object obj4, Object obj5) {
                    return PlanHomeKt.PlanHome_Iv8Zu3U$lambda$15(paper, function42, $changed, (Composer) obj4, ((Integer) obj5).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState PlanHome_Iv8Zu3U$lambda$1$lambda$0() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean PlanHome_Iv8Zu3U$lambda$2(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    private static final void PlanHome_Iv8Zu3U$lambda$3(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float PlanHome_Iv8Zu3U$lambda$5(MutableFloatState $fraction$delegate) {
        return ((FloatState) $fraction$delegate).getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Job PlanHome_Iv8Zu3U$lambda$8(MutableState<Job> mutableState) {
        return (Job) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanHome_Iv8Zu3U$settle(CoroutineScope scope, MutableState<Job> mutableState, MutableState<Boolean> mutableState2, MutableFloatState fraction$delegate, boolean open) {
        Job jobPlanHome_Iv8Zu3U$lambda$8 = PlanHome_Iv8Zu3U$lambda$8(mutableState);
        if (jobPlanHome_Iv8Zu3U$lambda$8 != null) {
            Job.DefaultImpls.cancel$default(jobPlanHome_Iv8Zu3U$lambda$8, (CancellationException) null, 1, (Object) null);
        }
        PlanHome_Iv8Zu3U$lambda$3(mutableState2, open);
        mutableState.setValue(BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new PlanHomeKt$PlanHome$settle$1(open, fraction$delegate, null), 3, (Object) null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanHome_Iv8Zu3U$lambda$11$lambda$10(CoroutineScope $scope, MutableState $motion$delegate, MutableState $expanded$delegate, MutableFloatState $fraction$delegate) {
        PlanHome_Iv8Zu3U$settle($scope, $motion$delegate, $expanded$delegate, $fraction$delegate, false);
        return Unit.INSTANCE;
    }

    /* renamed from: MovingTab-rAjV9yQ, reason: not valid java name */
    private static final void m61MovingTabrAjV9yQ(final Function0<Float> function0, final float peek, final Function0<Unit> function02, Composer $composer, final int $changed) {
        Function0 function03;
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(-1828153936);
        ComposerKt.sourceInformation($composer3, "C(MovingTab)P(1,0:c#ui.unit.Dp)118@5042L46,118@5001L128:PlanHome.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changed(peek) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changedInstance(function02) ? 256 : 128;
        }
        if (($dirty & 147) == 146 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1828153936, $dirty, -1, "explorer.MovingTab (PlanHome.kt:116)");
            }
            final float t = ((Number) function0.invoke()).floatValue();
            Modifier modifier = SizeKt.height-3ABfNKs(Modifier.Companion, Dp.constructor-impl(39));
            $composer3.startReplaceGroup(-1633490746);
            ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChanged = (($dirty & 112) == 32) | $composer3.changed(t);
            Object objRememberedValue = $composer3.rememberedValue();
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda42
                    public final Object invoke(Object obj2) {
                        return PlanHomeKt.MovingTab_rAjV9yQ$lambda$17$lambda$16(peek, t, (GraphicsLayerScope) obj2);
                    }
                };
                $composer3.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            $composer3.endReplaceGroup();
            Modifier modifierGraphicsLayer = GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) objRememberedValue);
            ComposerKt.sourceInformationMarkerStart($composer3, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer3.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer3, modifierGraphicsLayer);
            Function0 constructor = ComposeUiNode.Companion.getConstructor();
            int i = ((((0 << 3) & 112) << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                function03 = constructor;
                $composer3.createNode(function03);
            } else {
                function03 = constructor;
                $composer3.useNode();
            }
            Composer composer = Updater.constructor-impl($composer3);
            $composer2 = $composer3;
            Updater.set-impl(composer, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i2 = (i >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScope boxScope = BoxScopeInstance.INSTANCE;
            int i3 = ((0 >> 6) & 112) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, 781667734, "C119@5100L23:PlanHome.kt#vwezlt");
            m64PlanTabrAjV9yQ(t, Dp.constructor-impl(39), function02, $composer2, ($dirty & 896) | 48);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda43
                public final Object invoke(Object obj2, Object obj3) {
                    return PlanHomeKt.MovingTab_rAjV9yQ$lambda$19(function0, peek, function02, $changed, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MovingTab_rAjV9yQ$lambda$17$lambda$16(float $peek, float $t, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setTranslationY($this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl($peek - Dp.constructor-impl(39))) * (1 - $t) * 0.5f);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x04b3  */
    /* JADX WARN: Removed duplicated region for block: B:101:0x04b6  */
    /* JADX WARN: Removed duplicated region for block: B:104:0x04c2  */
    /* JADX WARN: Removed duplicated region for block: B:108:0x04ce A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:112:0x0503  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x05b4  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0352  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0354  */
    /* JADX WARN: Removed duplicated region for block: B:82:0x0368  */
    /* JADX WARN: Removed duplicated region for block: B:85:0x03e0  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x03ec  */
    /* JADX WARN: Removed duplicated region for block: B:89:0x03f2  */
    /* JADX WARN: Removed duplicated region for block: B:92:0x0423  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x0439  */
    /* renamed from: PlanTab-rAjV9yQ, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static final void m64PlanTabrAjV9yQ(float r104, final float r105, final kotlin.jvm.functions.Function0<kotlin.Unit> r106, androidx.compose.runtime.Composer r107, final int r108) {
        /*
            Method dump skipped, instructions count: 1483
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt.m64PlanTabrAjV9yQ(float, float, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanTab_rAjV9yQ$lambda$31$lambda$21$lambda$20(float $progress, SemanticsPropertyReceiver $this$semantics) {
        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
        SemanticsPropertiesKt.setContentDescription($this$semantics, $progress > 0.5f ? "Close workouts" : "Open workouts");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanTab_rAjV9yQ$lambda$31$lambda$30$lambda$23$lambda$22(float $progress, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setAlpha(1 - $progress);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanTab_rAjV9yQ$lambda$31$lambda$30$lambda$29$lambda$25$lambda$24(float $progress, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setRotationZ(180.0f * $progress);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanTab_rAjV9yQ$lambda$31$lambda$30$lambda$29$lambda$28$lambda$27(DrawScope $this$Canvas) {
        DrawScope drawScope = $this$Canvas;
        Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
        int i = 0;
        while (i < 3) {
            int i2 = i;
            float fIntBitsToFloat = Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() & 4294967295L)) * ((i2 * 0.3f) + 0.06f);
            long j = Color.copy-wmQWz5c$default(ink, 1.0f - (i2 * 0.24f), 0.0f, 0.0f, 0.0f, 14, (Object) null);
            long j2 = Offset.constructor-impl((Float.floatToRawIntBits(Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() >> 32)) / 2) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat) & 4294967295L));
            Iterator it = CollectionsKt.listOf(new Float[]{Float.valueOf(0.1f), Float.valueOf(0.9f)}).iterator();
            while (it.hasNext()) {
                int i3 = i;
                long j3 = j2;
                long j4 = j;
                DrawScope.drawLine-NGM6Ib0$default(drawScope, j4, j3, Offset.constructor-impl((Float.floatToRawIntBits(Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() >> 32)) * ((Number) it.next()).floatValue()) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat + (Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() & 4294967295L)) * 0.25f)) & 4294967295L)), drawScope.toPx-0680j_4(Dp.constructor-impl((float) 1.8d)), StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                drawScope = $this$Canvas;
                j2 = j3;
                j = j4;
                i = i3;
                i2 = i2;
            }
            i++;
            drawScope = $this$Canvas;
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:193:0x070a  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x073f  */
    /* JADX WARN: Removed duplicated region for block: B:200:0x077d  */
    /* JADX WARN: Removed duplicated region for block: B:204:0x07ae  */
    /* JADX WARN: Removed duplicated region for block: B:205:0x07c3  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x07e2  */
    /* JADX WARN: Removed duplicated region for block: B:209:0x07e4  */
    /* JADX WARN: Removed duplicated region for block: B:216:0x083a  */
    /* JADX WARN: Removed duplicated region for block: B:219:0x08b3  */
    /* JADX WARN: Removed duplicated region for block: B:220:0x08b5  */
    /* JADX WARN: Removed duplicated region for block: B:223:0x08ec  */
    /* JADX WARN: Removed duplicated region for block: B:224:0x08ee  */
    /* JADX WARN: Removed duplicated region for block: B:227:0x08f8  */
    /* JADX WARN: Removed duplicated region for block: B:230:0x0909  */
    /* JADX WARN: Removed duplicated region for block: B:234:0x0915  */
    /* JADX WARN: Removed duplicated region for block: B:238:0x099d  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x0346  */
    /* renamed from: PlanCalendar-942rkJo, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m62PlanCalendar942rkJo(final explorer.PreviewState r49, final boolean r50, final float r51, final kotlin.jvm.functions.Function0<java.lang.Float> r52, final kotlin.jvm.functions.Function0<kotlin.Unit> r53, androidx.compose.runtime.Composer r54, final int r55) {
        /*
            Method dump skipped, instructions count: 2491
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt.m62PlanCalendar942rkJo(explorer.PreviewState, boolean, float, kotlin.jvm.functions.Function0, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int PlanCalendar_942rkJo$lambda$35$lambda$34() {
        return 2401;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean PlanCalendar_942rkJo$lambda$37(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanCalendar_942rkJo$lambda$38(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LocalDate PlanCalendar_942rkJo$lambda$42(MutableState<LocalDate> mutableState) {
        return (LocalDate) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean PlanCalendar_942rkJo$lambda$51(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanCalendar_942rkJo$lambda$52(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean PlanCalendar_942rkJo$lambda$54(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanCalendar_942rkJo$lambda$55(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LocalDate PlanCalendar_942rkJo$lambda$57(MutableState<LocalDate> mutableState) {
        return (LocalDate) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String PlanCalendar_942rkJo$lambda$60(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanCalendar_942rkJo$reset(SnapshotStateMap<LocalDate, Mark> snapshotStateMap, MutableState<LocalDate> mutableState, MutableState<Boolean> mutableState2, MutableState<String> mutableState3) {
        mutableState.setValue(null);
        snapshotStateMap.clear();
        PlanCalendar_942rkJo$lambda$52(mutableState2, false);
        mutableState3.setValue("");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanCalendar_942rkJo$save(SharedPreferences prefs, SnapshotStateMap<LocalDate, Mark> snapshotStateMap, Map<LocalDate, Mark> map) {
        Map changes = new LinkedHashMap(MapsKt.mapCapacity(map.size()));
        for (Object obj : map.entrySet()) {
            Object key = ((Map.Entry) obj).getKey();
            Map.Entry entry = (Map.Entry) obj;
            LocalDate localDate = (LocalDate) entry.getKey();
            Mark mark = (Mark) entry.getValue();
            LocalDate localDateNow = LocalDate.now();
            Intrinsics.checkNotNullExpressionValue(localDateNow, "now(...)");
            changes.put(key, WorkoutKt.forDay(mark, localDate, localDateNow));
        }
        SharedPreferences.Editor editor = prefs.edit();
        for (Map.Entry entry2 : changes.entrySet()) {
            LocalDate localDate2 = (LocalDate) entry2.getKey();
            Mark mark2 = (Mark) entry2.getValue();
            String string = localDate2.toString();
            String strName = mark2.getKind().name();
            boolean filled = mark2.getFilled();
            String plan = mark2.getPlan();
            if (plan == null) {
                plan = "";
            }
            editor.putString(string, strName + "/" + filled + "/" + plan + "/" + mark2.getNote());
        }
        editor.apply();
        snapshotStateMap.putAll(changes);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Mark PlanCalendar_942rkJo$mark(SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap, SnapshotStateMap<LocalDate, Mark> snapshotStateMap2, SnapshotStateMap<LocalDate, Mark> snapshotStateMap3, MutableState<LocalDate> mutableState, LocalDate day) {
        LocalDate localDatePlanCalendar_942rkJo$lambda$42 = PlanCalendar_942rkJo$lambda$42(mutableState);
        Intrinsics.checkNotNullExpressionValue(localDatePlanCalendar_942rkJo$lambda$42, "PlanCalendar_942rkJo$lambda$42(...)");
        Map map = (Map) snapshotStateMap.get(YearMonth.from(day));
        List listEmptyList = map != null ? (List) map.get(day) : null;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        List list = snapshotStateMap.containsKey(YearMonth.from(day)) ? listEmptyList : null;
        Mark mark = (Mark) snapshotStateMap2.get(day);
        if (mark == null) {
            mark = (Mark) snapshotStateMap3.get(day);
        }
        return WorkoutKt.calendarMark(day, localDatePlanCalendar_942rkJo$lambda$42, list, mark);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanCalendar_942rkJo$choose(SnapshotStateMap<LocalDate, Mark> snapshotStateMap, SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap2, SnapshotStateMap<LocalDate, Mark> snapshotStateMap3, MutableState<LocalDate> mutableState, MutableState<LocalDate> mutableState2, MutableState<Boolean> mutableState3, MutableState<String> mutableState4, LocalDate day) {
        Mark original;
        Mark current = PlanCalendar_942rkJo$mark(snapshotStateMap2, snapshotStateMap, snapshotStateMap3, mutableState, day);
        if (current == null) {
            current = new Mark(ActivityKind.Rest, false, null, null, 12, null);
        }
        LocalDate from = PlanCalendar_942rkJo$lambda$57(mutableState2);
        if (PlanCalendar_942rkJo$lambda$54(mutableState3)) {
            ((Map) snapshotStateMap).put(day, current.cycle().asPlan());
            mutableState4.setValue(day.getDayOfMonth() + " " + StringsKt.take(day.getMonth().name(), 3) + " · " + current.cycle().getKind().getLabel());
            return;
        }
        if (from != null) {
            if (!Intrinsics.areEqual(from, day)) {
                if (!WorkoutKt.sameWeek(from, day) || (original = PlanCalendar_942rkJo$mark(snapshotStateMap2, snapshotStateMap, snapshotStateMap3, mutableState, from)) == null) {
                    return;
                }
                ((Map) snapshotStateMap).put(day, original.asPlan());
                ((Map) snapshotStateMap).put(from, current.asPlan());
                mutableState2.setValue(null);
                return;
            }
            mutableState2.setValue(null);
            return;
        }
        mutableState2.setValue(day);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState PlanCalendar_942rkJo$lambda$66$lambda$65() {
        return SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    private static final String PlanCalendar_942rkJo$lambda$67(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanCalendar_942rkJo$lambda$73$lambda$70$lambda$69(MutableState $editorDate$delegate) {
        $editorDate$delegate.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanCalendar_942rkJo$lambda$73$lambda$72$lambda$71(SnapshotStateMap $draft, LocalDate $day, SharedPreferences $prefs, SnapshotStateMap $saved, MutableState $feedback$delegate, MutableState $editorDate$delegate, Mark updated) {
        Intrinsics.checkNotNullParameter(updated, "updated");
        $draft.remove($day);
        PlanCalendar_942rkJo$save($prefs, $saved, MapsKt.mapOf(TuplesKt.to($day, updated)));
        String plan = updated.getPlan();
        if (plan == null) {
            plan = "";
        }
        $feedback$delegate.setValue(plan);
        $editorDate$delegate.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanCalendar_942rkJo$lambda$75$lambda$74(SnapshotStateMap $draft, MutableState $first$delegate, MutableState $editing$delegate, MutableState $feedback$delegate) {
        PlanCalendar_942rkJo$reset($draft, $first$delegate, $editing$delegate, $feedback$delegate);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:10:0x002c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void PlanCalendar_942rkJo$request(androidx.compose.runtime.snapshots.SnapshotStateMap<java.time.YearMonth, java.lang.Boolean> r12, androidx.compose.runtime.snapshots.SnapshotStateMap<java.time.YearMonth, explorer.MonthIndex> r13, androidx.compose.runtime.snapshots.SnapshotStateMap<java.time.YearMonth, java.lang.String> r14, kotlinx.coroutines.CoroutineScope r15, androidx.compose.runtime.MutableState<java.time.LocalDate> r16, kotlinx.coroutines.sync.Mutex r17, android.content.Context r18, androidx.compose.runtime.snapshots.SnapshotStateMap<java.time.YearMonth, java.util.Map<java.time.LocalDate, java.util.List<explorer.SessionRef>>> r19, java.time.ZoneId r20, java.time.YearMonth r21, boolean r22) {
        /*
            r2 = r21
            java.lang.Object r0 = r12.get(r2)
            r1 = 1
            java.lang.Boolean r3 = java.lang.Boolean.valueOf(r1)
            boolean r0 = kotlin.jvm.internal.Intrinsics.areEqual(r0, r3)
            if (r0 != 0) goto L5a
            if (r22 != 0) goto L30
            java.lang.Object r0 = r13.get(r2)
            explorer.MonthIndex r0 = (explorer.MonthIndex) r0
            r4 = 0
            if (r0 == 0) goto L2c
            java.time.LocalDate r5 = PlanCalendar_942rkJo$lambda$42(r16)
            java.lang.String r6 = "PlanCalendar_942rkJo$lambda$42(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r5, r6)
            boolean r0 = r0.fresh(r2, r5)
            if (r0 != r1) goto L2c
            goto L2d
        L2c:
            r1 = r4
        L2d:
            if (r1 == 0) goto L30
            goto L5a
        L30:
            r0 = r12
            java.util.Map r0 = (java.util.Map) r0
            r0.put(r2, r3)
            r14.remove(r2)
            explorer.PlanHomeKt$PlanCalendar$request$1 r0 = new explorer.PlanHomeKt$PlanCalendar$request$1
            r11 = 0
            r7 = r12
            r1 = r13
            r6 = r14
            r10 = r16
            r4 = r17
            r5 = r18
            r8 = r19
            r9 = r20
            r3 = r22
            r0.<init>(r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11)
            r4 = r0
            kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
            r5 = 3
            r6 = 0
            r2 = 0
            r3 = 0
            r1 = r15
            kotlinx.coroutines.BuildersKt.launch$default(r1, r2, r3, r4, r5, r6)
            return
        L5a:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt.PlanCalendar_942rkJo$request(androidx.compose.runtime.snapshots.SnapshotStateMap, androidx.compose.runtime.snapshots.SnapshotStateMap, androidx.compose.runtime.snapshots.SnapshotStateMap, kotlinx.coroutines.CoroutineScope, androidx.compose.runtime.MutableState, kotlinx.coroutines.sync.Mutex, android.content.Context, androidx.compose.runtime.snapshots.SnapshotStateMap, java.time.ZoneId, java.time.YearMonth, boolean):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanCalendar_942rkJo$lambda$83$lambda$82(float $peek, Function0 $progress, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setTranslationY($this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl($peek - Dp.constructor-impl(39))) * (1 - ((Number) $progress.invoke()).floatValue()));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    private static final long tint(ActivityKind $this$tint) throws NoWhenBranchMatchedException {
        switch (WhenMappings.$EnumSwitchMapping$0[$this$tint.ordinal()]) {
            case 1:
            case 2:
                return pink;
            case 3:
                return yellow;
            case 4:
                return ColorKt.Color(4284861951L);
            case 5:
                return ink;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    private static final GenericShape badge(final boolean star) {
        return new GenericShape(new Function3() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda19
            public final Object invoke(Object obj, Object obj2, Object obj3) {
                return PlanHomeKt.badge$lambda$87(star, (Path) obj, (Size) obj2, (LayoutDirection) obj3);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit badge$lambda$87(boolean $star, Path $this$GenericShape, Size size, LayoutDirection layoutDirection) {
        int i;
        int points;
        List vertices;
        Intrinsics.checkNotNullParameter($this$GenericShape, "$this$GenericShape");
        Intrinsics.checkNotNullParameter(layoutDirection, "<unused var>");
        int points2 = $star ? 10 : 5;
        ArrayList arrayList = new ArrayList(points2);
        int i2 = 0;
        while (true) {
            i = 1;
            if (i2 >= points2) {
                break;
            }
            int i3 = i2;
            double d = ((i3 * 6.283185307179586d) / points2) - 1.5707963267948966d;
            float f = ($star && i3 % 2 == 1) ? 0.31f : 0.53f;
            arrayList.add(Offset.box-impl(Offset.constructor-impl((Float.floatToRawIntBits(Float.intBitsToFloat((int) (size.unbox-impl() >> 32)) * ((((float) Math.cos(d)) * f) + 0.5f)) << 32) | (Float.floatToRawIntBits(Float.intBitsToFloat((int) (size.unbox-impl() & 4294967295L)) * ((((float) Math.sin(d)) * f) + 0.52f)) & 4294967295L))));
            i2++;
        }
        ArrayList vertices2 = arrayList;
        int i4 = 0;
        while (i4 < points2) {
            int i5 = i4;
            long j = ((Offset) vertices2.get(i5)).unbox-impl();
            float f2 = $star ? 0.21f : 0.135f;
            long j2 = Offset.plus-MK-Hz9U(j, Offset.times-tuRUvjQ(Offset.minus-MK-Hz9U(((Offset) vertices2.get(((i5 + points2) - i) % points2)).unbox-impl(), j), f2));
            long j3 = Offset.plus-MK-Hz9U(j, Offset.times-tuRUvjQ(Offset.minus-MK-Hz9U(((Offset) vertices2.get((i5 + 1) % points2)).unbox-impl(), j), f2));
            if (i5 == 0) {
                points = points2;
                vertices = vertices2;
                $this$GenericShape.moveTo(Float.intBitsToFloat((int) (j2 >> 32)), Float.intBitsToFloat((int) (j2 & 4294967295L)));
            } else {
                points = points2;
                vertices = vertices2;
                $this$GenericShape.lineTo(Float.intBitsToFloat((int) (j2 >> 32)), Float.intBitsToFloat((int) (j2 & 4294967295L)));
            }
            $this$GenericShape.quadraticBezierTo(Float.intBitsToFloat((int) (j >> 32)), Float.intBitsToFloat((int) (j & 4294967295L)), Float.intBitsToFloat((int) (j3 >> 32)), Float.intBitsToFloat((int) (j3 & 4294967295L)));
            i4++;
            points2 = points;
            vertices2 = vertices;
            i = 1;
        }
        $this$GenericShape.close();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:223:0x04d3  */
    /* JADX WARN: Removed duplicated region for block: B:224:0x04d5  */
    /* JADX WARN: Removed duplicated region for block: B:227:0x04e2  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x04e4  */
    /* JADX WARN: Removed duplicated region for block: B:231:0x04f8  */
    /* JADX WARN: Removed duplicated region for block: B:235:0x050c  */
    /* JADX WARN: Removed duplicated region for block: B:239:0x054b  */
    /* JADX WARN: Removed duplicated region for block: B:240:0x054d  */
    /* JADX WARN: Removed duplicated region for block: B:243:0x0555  */
    /* JADX WARN: Removed duplicated region for block: B:244:0x0557  */
    /* JADX WARN: Removed duplicated region for block: B:247:0x057b  */
    /* JADX WARN: Removed duplicated region for block: B:251:0x0592  */
    /* JADX WARN: Removed duplicated region for block: B:254:0x05e7  */
    /* JADX WARN: Removed duplicated region for block: B:255:0x05fd  */
    /* JADX WARN: Removed duplicated region for block: B:260:0x0617  */
    /* JADX WARN: Removed duplicated region for block: B:269:0x0658  */
    /* JADX WARN: Removed duplicated region for block: B:272:0x0687  */
    /* JADX WARN: Removed duplicated region for block: B:273:0x0699  */
    /* JADX WARN: Removed duplicated region for block: B:280:0x06dd  */
    /* JADX WARN: Removed duplicated region for block: B:283:0x0715  */
    /* JADX WARN: Removed duplicated region for block: B:284:0x0717  */
    /* JADX WARN: Removed duplicated region for block: B:287:0x0750  */
    /* JADX WARN: Removed duplicated region for block: B:288:0x0752  */
    /* JADX WARN: Removed duplicated region for block: B:291:0x0762  */
    /* JADX WARN: Removed duplicated region for block: B:295:0x0789  */
    /* JADX WARN: Removed duplicated region for block: B:299:0x07ed  */
    /* JADX WARN: Removed duplicated region for block: B:300:0x07ef  */
    /* JADX WARN: Removed duplicated region for block: B:303:0x07f8  */
    /* JADX WARN: Removed duplicated region for block: B:304:0x07fa  */
    /* JADX WARN: Removed duplicated region for block: B:307:0x0806  */
    /* JADX WARN: Removed duplicated region for block: B:308:0x0808  */
    /* JADX WARN: Removed duplicated region for block: B:311:0x0862  */
    /* JADX WARN: Removed duplicated region for block: B:315:0x0883  */
    /* JADX WARN: Removed duplicated region for block: B:319:0x0925  */
    /* JADX WARN: Removed duplicated region for block: B:322:0x0931  */
    /* JADX WARN: Removed duplicated region for block: B:323:0x0935  */
    /* JADX WARN: Removed duplicated region for block: B:326:0x0963  */
    /* JADX WARN: Removed duplicated region for block: B:330:0x0979 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:334:0x09c3 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:337:0x09c8  */
    /* JADX WARN: Removed duplicated region for block: B:340:0x09da  */
    /* JADX WARN: Removed duplicated region for block: B:341:0x0a1c  */
    /* JADX WARN: Removed duplicated region for block: B:346:0x0a5b  */
    /* JADX WARN: Removed duplicated region for block: B:349:0x0ac8  */
    /* JADX WARN: Removed duplicated region for block: B:352:0x0ad4  */
    /* JADX WARN: Removed duplicated region for block: B:353:0x0ada  */
    /* JADX WARN: Removed duplicated region for block: B:356:0x0b0b  */
    /* JADX WARN: Removed duplicated region for block: B:360:0x0b21  */
    /* JADX WARN: Removed duplicated region for block: B:364:0x0b6d  */
    /* JADX WARN: Removed duplicated region for block: B:365:0x0b77  */
    /* JADX WARN: Removed duplicated region for block: B:368:0x0bc2  */
    /* JADX WARN: Removed duplicated region for block: B:372:0x0bce  */
    /* JADX WARN: Removed duplicated region for block: B:375:0x0be7  */
    /* JADX WARN: Removed duplicated region for block: B:376:0x0bf7  */
    /* JADX WARN: Removed duplicated region for block: B:379:0x0c62  */
    /* JADX WARN: Removed duplicated region for block: B:382:0x0c6e  */
    /* JADX WARN: Removed duplicated region for block: B:383:0x0c72  */
    /* JADX WARN: Removed duplicated region for block: B:400:0x0d12  */
    /* JADX WARN: Removed duplicated region for block: B:406:0x0d64  */
    /* JADX WARN: Removed duplicated region for block: B:409:0x0d6e  */
    /* JADX WARN: Removed duplicated region for block: B:415:0x0d89  */
    /* JADX WARN: Removed duplicated region for block: B:431:0x0e4e  */
    /* JADX WARN: Removed duplicated region for block: B:441:0x0eac  */
    /* JADX WARN: Removed duplicated region for block: B:451:0x0f0c  */
    /* JADX WARN: Removed duplicated region for block: B:460:0x0d86 A[SYNTHETIC] */
    /* renamed from: HistoryDay-vyfIt0E, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m60HistoryDayvyfIt0E(final java.time.LocalDate r100, final float r101, final boolean r102, final boolean r103, final boolean r104, final explorer.Mark r105, final java.util.List<explorer.SessionRef> r106, final explorer.PreviewState r107, final boolean r108, final boolean r109, final java.lang.Integer r110, final int r111, final kotlin.jvm.functions.Function1<? super java.lang.Boolean, kotlin.Unit> r112, final kotlin.jvm.functions.Function0<kotlin.Unit> r113, final kotlin.jvm.functions.Function1<? super explorer.Mark, kotlin.Unit> r114, final boolean r115, final kotlin.jvm.functions.Function0<kotlin.Unit> r116, androidx.compose.runtime.Composer r117, final int r118, final int r119) throws kotlin.NoWhenBranchMatchedException {
        /*
            Method dump skipped, instructions count: 3934
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt.m60HistoryDayvyfIt0E(java.time.LocalDate, float, boolean, boolean, boolean, explorer.Mark, java.util.List, explorer.PreviewState, boolean, boolean, java.lang.Integer, int, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function0, kotlin.jvm.functions.Function1, boolean, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int, int):void");
    }

    private static final float HistoryDay_vyfIt0E$lambda$89(State<Float> state) {
        return ((Number) state.getValue()).floatValue();
    }

    private static final float HistoryDay_vyfIt0E$lambda$94(State<Float> state) {
        return ((Number) state.getValue()).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Function0<Unit> HistoryDay_vyfIt0E$lambda$99(State<? extends Function0<Unit>> state) {
        return (Function0) state.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HistoryDay_vyfIt0E$lambda$98$lambda$97(boolean $editing, Function0 $choose, Mark $mark, PreviewState $state, LocalDate $date, List $sessions, MutableState $bounds) {
        if ($editing) {
            $choose.invoke();
        } else {
            if (($mark != null ? $mark.getKind() : null) == ActivityKind.Rest) {
                $state.setTarget(null);
            } else if (!Intrinsics.areEqual($state.getPrevious(), $date) && $mark != null) {
                $state.setTarget(new PreviewTarget($date, $sessions, (Rect) $bounds.getValue(), $mark));
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Function0<Unit> HistoryDay_vyfIt0E$lambda$100(State<? extends Function0<Unit>> state) {
        return (Function0) state.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Function1<Boolean, Unit> HistoryDay_vyfIt0E$lambda$102(State<? extends Function1<? super Boolean, Unit>> state) {
        return (Function1) state.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean HistoryDay_vyfIt0E$lambda$103(State<Boolean> state) {
        return ((Boolean) state.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void HistoryDay_vyfIt0E$react(HapticFeedback haptic, CoroutineScope scope, Animatable<Float, AnimationVector1D> animatable, Animatable<Float, AnimationVector1D> animatable2, State<Boolean> state, State<? extends Function0<Unit>> state2, boolean edit) {
        haptic.performHapticFeedback-CdsT49E(HapticFeedbackType.Companion.getLongPress-5zf0vsI());
        BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new PlanHomeKt$HistoryDay$react$1(edit, animatable, animatable2, state, state2, null), 3, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Function1<Mark, Unit> HistoryDay_vyfIt0E$lambda$104(State<? extends Function1<? super Mark, Unit>> state) {
        return (Function1) state.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HistoryDay_vyfIt0E$lambda$106$lambda$105(MutableState $bounds, LayoutCoordinates it) {
        Intrinsics.checkNotNullParameter(it, "it");
        $bounds.setValue(LayoutCoordinatesKt.boundsInRoot(it));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HistoryDay_vyfIt0E$lambda$108$lambda$107(Animatable $wobble, State $alpha$delegate, State $elevation$delegate, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setAlpha(HistoryDay_vyfIt0E$lambda$89($alpha$delegate));
        $this$graphicsLayer.setRotationZ(((Number) $wobble.getValue()).floatValue() * 7);
        $this$graphicsLayer.setTranslationY($this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(((-6) * HistoryDay_vyfIt0E$lambda$94($elevation$delegate)) - (Math.abs(((Number) $wobble.getValue()).floatValue()) * 2))));
        $this$graphicsLayer.setScaleX((HistoryDay_vyfIt0E$lambda$94($elevation$delegate) * 0.13f) + 1.0f);
        $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:10:0x0031  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final kotlin.Unit HistoryDay_vyfIt0E$lambda$114$lambda$113(final java.time.LocalDate r14, final explorer.Mark r15, boolean r16, boolean r17, final androidx.compose.runtime.State r18, final androidx.compose.ui.hapticfeedback.HapticFeedback r19, final kotlinx.coroutines.CoroutineScope r20, final androidx.compose.animation.core.Animatable r21, final androidx.compose.animation.core.Animatable r22, final androidx.compose.runtime.State r23, final androidx.compose.runtime.State r24, final androidx.compose.runtime.State r25, androidx.compose.ui.semantics.SemanticsPropertyReceiver r26) {
        /*
            r0 = r26
            java.lang.String r1 = "$this$semantics"
            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r0, r1)
            if (r15 == 0) goto L31
            r1 = r15
            r2 = 0
            explorer.ActivityKind r3 = r1.getKind()
            java.lang.String r3 = r3.getLabel()
            boolean r4 = r1.getFilled()
            if (r4 == 0) goto L1c
            java.lang.String r4 = " complete"
            goto L1e
        L1c:
            java.lang.String r4 = " incomplete"
        L1e:
            java.lang.StringBuilder r5 = new java.lang.StringBuilder
            r5.<init>()
            java.lang.StringBuilder r3 = r5.append(r3)
            java.lang.StringBuilder r3 = r3.append(r4)
            java.lang.String r1 = r3.toString()
            if (r1 != 0) goto L33
        L31:
            java.lang.String r1 = "Not read"
        L33:
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            r2.<init>()
            java.lang.StringBuilder r2 = r2.append(r14)
            java.lang.String r3 = " "
            java.lang.StringBuilder r2 = r2.append(r3)
            java.lang.StringBuilder r1 = r2.append(r1)
            java.lang.String r1 = r1.toString()
            androidx.compose.ui.semantics.SemanticsPropertiesKt.setContentDescription(r0, r1)
            r1 = 1
            r2 = 0
            if (r15 == 0) goto L5c
            explorer.PlanHomeKt$$ExternalSyntheticLambda20 r3 = new explorer.PlanHomeKt$$ExternalSyntheticLambda20
            r13 = r18
            r3.<init>()
            androidx.compose.ui.semantics.SemanticsPropertiesKt.onClick$default(r0, r2, r3, r1, r2)
            goto L5e
        L5c:
            r13 = r18
        L5e:
            if (r15 == 0) goto L7a
            if (r16 != 0) goto L7a
            explorer.PlanHomeKt$$ExternalSyntheticLambda21 r3 = new explorer.PlanHomeKt$$ExternalSyntheticLambda21
            r4 = r14
            r5 = r15
            r6 = r19
            r7 = r20
            r8 = r21
            r9 = r22
            r10 = r23
            r11 = r24
            r12 = r25
            r3.<init>()
            androidx.compose.ui.semantics.SemanticsPropertiesKt.onLongClick$default(r0, r2, r3, r1, r2)
        L7a:
            if (r16 == 0) goto L94
            if (r17 == 0) goto L94
            explorer.PlanHomeKt$$ExternalSyntheticLambda23 r3 = new explorer.PlanHomeKt$$ExternalSyntheticLambda23
            r4 = r19
            r5 = r20
            r6 = r21
            r7 = r22
            r8 = r23
            r9 = r24
            r3.<init>()
            java.lang.String r1 = "Edit workout details"
            androidx.compose.ui.semantics.SemanticsPropertiesKt.onLongClick(r0, r1, r3)
        L94:
            kotlin.Unit r1 = kotlin.Unit.INSTANCE
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt.HistoryDay_vyfIt0E$lambda$114$lambda$113(java.time.LocalDate, explorer.Mark, boolean, boolean, androidx.compose.runtime.State, androidx.compose.ui.hapticfeedback.HapticFeedback, kotlinx.coroutines.CoroutineScope, androidx.compose.animation.core.Animatable, androidx.compose.animation.core.Animatable, androidx.compose.runtime.State, androidx.compose.runtime.State, androidx.compose.runtime.State, androidx.compose.ui.semantics.SemanticsPropertyReceiver):kotlin.Unit");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean HistoryDay_vyfIt0E$lambda$114$lambda$113$lambda$110(State $click$delegate) {
        HistoryDay_vyfIt0E$lambda$99($click$delegate).invoke();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean HistoryDay_vyfIt0E$lambda$114$lambda$113$lambda$111(LocalDate $date, Mark $mark, HapticFeedback $haptic, CoroutineScope $scope, Animatable $lock, Animatable $wobble, State $canEdit$delegate, State $showEditor$delegate, State $onCommit$delegate) {
        if ($date.compareTo((ChronoLocalDate) LocalDate.now()) > 0) {
            HistoryDay_vyfIt0E$react($haptic, $scope, $lock, $wobble, $canEdit$delegate, $showEditor$delegate, false);
            return true;
        }
        HistoryDay_vyfIt0E$lambda$104($onCommit$delegate).invoke($mark.toggle());
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean HistoryDay_vyfIt0E$lambda$114$lambda$113$lambda$112(HapticFeedback $haptic, CoroutineScope $scope, Animatable $lock, Animatable $wobble, State $canEdit$delegate, State $showEditor$delegate) {
        HistoryDay_vyfIt0E$react($haptic, $scope, $lock, $wobble, $canEdit$delegate, $showEditor$delegate, true);
        return true;
    }

    private static final void HistoryDay_vyfIt0E$lambda$129$lambda$123$number(LocalDate $date, float $side, ActivityKind kind, long color, Composer $composer, int $changed) {
        $composer.startReplaceGroup(1474331576);
        ComposerKt.sourceInformation($composer, "C(number)P(0:c#ui.graphics.Color)481@23565L170:PlanHome.kt#vwezlt");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1474331576, $changed, -1, "explorer.HistoryDay.<anonymous>.<anonymous>.number (PlanHome.kt:480)");
        }
        TextKt.Text--4IGK_g(String.valueOf($date.getDayOfMonth()), (Modifier) null, color, TextUnitKt.getSp(RangesKt.coerceIn((kind == ActivityKind.PB ? 0.31f : 0.39f) * $side, 11.0f, 20.0f)), (FontStyle) null, (FontWeight) null, condensed, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, (($changed << 6) & 896) | 1572864, 0, 130994);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        $composer.endReplaceGroup();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HistoryDay_vyfIt0E$lambda$129$lambda$123$lambda$119$lambda$118(Animatable $level, ContentDrawScope $this$drawWithContent) {
        Intrinsics.checkNotNullParameter($this$drawWithContent, "$this$drawWithContent");
        float f = ((Number) $level.getValue()).floatValue();
        if (f <= 0.0f) {
            return Unit.INSTANCE;
        }
        if (f >= 1.0f) {
            $this$drawWithContent.drawContent();
            return Unit.INSTANCE;
        }
        float w = Float.intBitsToFloat((int) ($this$drawWithContent.getSize-NH-jbRc() >> 32));
        float y = Float.intBitsToFloat((int) ($this$drawWithContent.getSize-NH-jbRc() & 4294967295L)) * (1 - f);
        float wave = 0.18f * w * ((float) Math.sin(f * 3.141592653589793d * 8));
        Path path = AndroidPath_androidKt.Path();
        path.moveTo(0.0f, y);
        path.cubicTo(w * 0.32f, y - wave, w * 0.68f, y + wave, w, y);
        path.lineTo(w, Float.intBitsToFloat((int) ($this$drawWithContent.getSize-NH-jbRc() & 4294967295L)));
        path.lineTo(0.0f, Float.intBitsToFloat((int) ($this$drawWithContent.getSize-NH-jbRc() & 4294967295L)));
        path.close();
        int i = ClipOp.Companion.getIntersect-rtfAjoo();
        DrawContext drawContext = ((DrawScope) $this$drawWithContent).getDrawContext();
        long j = drawContext.getSize-NH-jbRc();
        drawContext.getCanvas().save();
        try {
            drawContext.getTransform().clipPath-mtrdD-E(path, i);
            $this$drawWithContent.drawContent();
            drawContext.getCanvas().restore();
            drawContext.setSize-uvyYCjk(j);
            return Unit.INSTANCE;
        } catch (Throwable th) {
            drawContext.getCanvas().restore();
            drawContext.setSize-uvyYCjk(j);
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HistoryDay_vyfIt0E$lambda$129$lambda$125$lambda$124(Animatable $lock, DrawScope $this$Canvas) {
        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
        float t = ((Number) $lock.getValue()).floatValue();
        float jump = 1.0f - ((float) Math.pow(1.0f - t, 4));
        float radius = Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() >> 32)) * 0.29f * (jump + (((float) Math.sin(t * 6.283185307179586d)) * 0.28f));
        float fIntBitsToFloat = Float.intBitsToFloat((int) ($this$Canvas.getCenter-F1C5BW0() >> 32));
        float fIntBitsToFloat2 = Float.intBitsToFloat((int) ($this$Canvas.getCenter-F1C5BW0() & 4294967295L)) - ((Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() & 4294967295L)) * 0.95f) * jump);
        long p = Offset.constructor-impl((Float.floatToRawIntBits(fIntBitsToFloat) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat2) & 4294967295L));
        float opacity = RangesKt.coerceIn((1.0f - t) * 4.0f, 0.0f, 1.0f);
        long white = Color.copy-wmQWz5c$default(Color.Companion.getWhite-0d7_KjU(), opacity, 0.0f, 0.0f, 0.0f, 14, (Object) null);
        DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, Color.copy-wmQWz5c$default(violet, opacity, 0.0f, 0.0f, 0.0f, 14, (Object) null), radius, p, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
        DrawScope.drawArc-yD3GUKo$default($this$Canvas, white, 180.0f, 180.0f, false, Offset.minus-MK-Hz9U(p, Offset.constructor-impl((Float.floatToRawIntBits(radius * 0.3f) << 32) | (Float.floatToRawIntBits(0.55f * radius) & 4294967295L))), Size.constructor-impl((Float.floatToRawIntBits(radius * 0.6f) << 32) | (Float.floatToRawIntBits(0.86f * radius) & 4294967295L)), 0.0f, new Stroke(radius * 0.14f, 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 832, (Object) null);
        float f = radius * 0.14f;
        DrawScope.drawRoundRect-u-Aw5IA$default($this$Canvas, white, Offset.minus-MK-Hz9U(p, Offset.constructor-impl((Float.floatToRawIntBits(radius * 0.48f) << 32) | (Float.floatToRawIntBits(0.12f * radius) & 4294967295L))), Size.constructor-impl((Float.floatToRawIntBits(0.96f * radius) << 32) | (Float.floatToRawIntBits(0.68f * radius) & 4294967295L)), CornerRadius.constructor-impl((Float.floatToRawIntBits(f) << 32) | (Float.floatToRawIntBits(f) & 4294967295L)), (DrawStyle) null, 0.0f, (ColorFilter) null, 0, 240, (Object) null);
        DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, Color.copy-wmQWz5c$default(violet, opacity, 0.0f, 0.0f, 0.0f, 14, (Object) null), radius * 0.11f, Offset.plus-MK-Hz9U(p, Offset.constructor-impl((Float.floatToRawIntBits(0.0f) << 32) | (Float.floatToRawIntBits(0.18f * radius) & 4294967295L))), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HistoryDay_vyfIt0E$lambda$129$lambda$128$lambda$127(Animatable $burst, DrawScope $this$Canvas) {
        Path star;
        DrawScope drawScope = $this$Canvas;
        Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
        float t = ((Number) $burst.getValue()).floatValue();
        int i = -1;
        while (true) {
            int i2 = 2;
            if (i >= 2) {
                return Unit.INSTANCE;
            }
            long p = Offset.plus-MK-Hz9U(drawScope.getCenter-F1C5BW0(), Offset.constructor-impl((Float.floatToRawIntBits(((i * Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() >> 32))) * t) * 0.82f) << 32) | (Float.floatToRawIntBits((-Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() & 4294967295L))) * t * (1.15f - (Math.abs(i) * 0.38f))) & 4294967295L)));
            Path star2 = AndroidPath_androidKt.Path();
            int i3 = 0;
            while (i3 < 10) {
                int i4 = i3;
                double d = (((i4 * 3.141592653589793d) / 5) - 1.5707963267948966d) + (i2 * t);
                Path star3 = star2;
                float fIntBitsToFloat = Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() >> 32)) * (i4 % 2 == 0 ? 0.22f : 0.1f) * (1 - (0.52f * t));
                float t2 = t;
                float fIntBitsToFloat2 = Float.intBitsToFloat((int) (p >> 32)) + (((float) Math.cos(d)) * fIntBitsToFloat);
                float fIntBitsToFloat3 = Float.intBitsToFloat((int) (p & 4294967295L)) + (((float) Math.sin(d)) * fIntBitsToFloat);
                if (i4 == 0) {
                    star = star3;
                    star.moveTo(fIntBitsToFloat2, fIntBitsToFloat3);
                } else {
                    star = star3;
                    star.lineTo(fIntBitsToFloat2, fIntBitsToFloat3);
                }
                i3++;
                drawScope = $this$Canvas;
                star2 = star;
                t = t2;
                i2 = 2;
            }
            float t3 = t;
            Path star4 = star2;
            star4.close();
            drawScope = $this$Canvas;
            DrawScope.drawPath-LG529CI$default(drawScope, star4, Color.copy-wmQWz5c$default(i == 0 ? violet : pink, Math.min(1.0f, (1 - t3) * 3), 0.0f, 0.0f, 0.0f, 14, (Object) null), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 60, (Object) null);
            i++;
            t = t3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void FooterControls(final BoxScope $this$FooterControls, final boolean editing, final boolean direct, final boolean details, final boolean compact, final String hint, final Function1<? super Boolean, Unit> function1, Function0<Unit> function0, Composer $composer, final int $changed) {
        int $dirty;
        float f;
        Animatable slide;
        FooterMode mode;
        Animatable actionDrop;
        final Animatable slide2;
        Animatable hintDrop;
        int i;
        float diameter;
        Animatable editDrop;
        float diameter2;
        String str;
        String str2;
        float t;
        final Animatable editDrop2;
        int i2;
        int i3;
        String str3;
        String str4;
        Function0 function02;
        Function0 function03;
        boolean z;
        boolean z2;
        Object obj;
        Function0 function04;
        Object obj2;
        final Function0<Unit> function05 = function0;
        Composer $composer2 = $composer.startRestartGroup(930399793);
        ComposerKt.sourceInformation($composer2, "C(FooterControls)P(4,3,2,1,6)550@27071L27,551@27118L27,552@27160L27,553@27205L27,554@27253L33,558@27498L1208,558@27477L1229,621@30109L62,623@30237L230,630@30606L64,631@30768L66,620@30049L1290:PlanHome.kt#vwezlt");
        int $dirty2 = $changed;
        if (($changed & 6) == 0) {
            $dirty2 |= $composer2.changed($this$FooterControls) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty2 |= $composer2.changed(editing) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty2 |= $composer2.changed(direct) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty2 |= $composer2.changed(details) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty2 |= $composer2.changed(compact) ? 16384 : 8192;
        }
        if ((196608 & $changed) == 0) {
            $dirty2 |= $composer2.changed(hint) ? 131072 : 65536;
        }
        if ((1572864 & $changed) == 0) {
            $dirty2 |= $composer2.changedInstance(function1) ? 1048576 : 524288;
        }
        if ((12582912 & $changed) == 0) {
            $dirty2 |= $composer2.changedInstance(function05) ? 8388608 : 4194304;
        }
        if ((4793491 & $dirty2) == 4793490 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(930399793, $dirty2, -1, "explorer.FooterControls (PlanHome.kt:543)");
            }
            FooterMode mode2 = details ? FooterMode.Details : !editing ? FooterMode.Idle : direct ? FooterMode.Edit : FooterMode.Swap;
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue = $composer2.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                Object objAnimatable$default = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer2.updateRememberedValue(objAnimatable$default);
                objRememberedValue = objAnimatable$default;
            }
            Animatable editDrop3 = (Animatable) objRememberedValue;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue2 = $composer2.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                $dirty = $dirty2;
                Object objAnimatable$default2 = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer2.updateRememberedValue(objAnimatable$default2);
                objRememberedValue2 = objAnimatable$default2;
            } else {
                $dirty = $dirty2;
            }
            Animatable actionDrop2 = (Animatable) objRememberedValue2;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue3 = $composer2.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                Object objAnimatable$default3 = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer2.updateRememberedValue(objAnimatable$default3);
                objRememberedValue3 = objAnimatable$default3;
            }
            Animatable slide3 = (Animatable) objRememberedValue3;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue4 = $composer2.rememberedValue();
            if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                Object objAnimatable$default4 = AnimatableKt.Animatable$default(1.0f, 0.0f, 2, (Object) null);
                $composer2.updateRememberedValue(objAnimatable$default4);
                objRememberedValue4 = objAnimatable$default4;
            }
            final Animatable hintDrop2 = (Animatable) objRememberedValue4;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue5 = $composer2.rememberedValue();
            if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                f = 1.0f;
                Object objMutableStateOf$default = SnapshotStateKt.mutableStateOf$default(hint, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer2.updateRememberedValue(objMutableStateOf$default);
                objRememberedValue5 = objMutableStateOf$default;
            } else {
                f = 1.0f;
            }
            final MutableState lastHint$delegate = (MutableState) objRememberedValue5;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(761022201);
            ComposerKt.sourceInformation($composer2, "555@27314L17,555@27303L28");
            if (editing) {
                $composer2.startReplaceGroup(-1633490746);
                ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
                boolean z3 = ($dirty & 458752) == 131072;
                Object objRememberedValue6 = $composer2.rememberedValue();
                if (z3 || objRememberedValue6 == Composer.Companion.getEmpty()) {
                    Object obj3 = new Function0() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda1
                        public final Object invoke() {
                            return PlanHomeKt.FooterControls$lambda$139$lambda$138(hint, lastHint$delegate);
                        }
                    };
                    $composer2.updateRememberedValue(obj3);
                    objRememberedValue6 = obj3;
                }
                $composer2.endReplaceGroup();
                EffectsKt.SideEffect((Function0) objRememberedValue6, $composer2, 0);
            }
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChanged = $composer2.changed(mode2.ordinal()) | $composer2.changedInstance(actionDrop2) | $composer2.changedInstance(editDrop3) | $composer2.changedInstance(slide3) | $composer2.changedInstance(hintDrop2);
            Object objRememberedValue7 = $composer2.rememberedValue();
            if (zChanged || objRememberedValue7 == Composer.Companion.getEmpty()) {
                slide = slide3;
                Object planHomeKt$FooterControls$2$1 = new PlanHomeKt$FooterControls$2$1(mode2, editDrop3, slide, hintDrop2, actionDrop2, null);
                mode = mode2;
                actionDrop = editDrop3;
                slide2 = actionDrop2;
                Object obj4 = (Function2) planHomeKt$FooterControls$2$1;
                $composer2.updateRememberedValue(obj4);
                objRememberedValue7 = obj4;
            } else {
                slide = slide3;
                slide2 = actionDrop2;
                actionDrop = editDrop3;
                mode = mode2;
            }
            $composer2.endReplaceGroup();
            EffectsKt.LaunchedEffect(mode, (Function2) objRememberedValue7, $composer2, 0);
            $composer2.startReplaceGroup(761068237);
            ComposerKt.sourceInformation($composer2, "593@28848L206,592@28743L598");
            if (((Number) hintDrop2.getValue()).floatValue() < f) {
                i = 48;
                Modifier modifier = PaddingKt.padding-VpY3zN4$default(SizeKt.fillMaxWidth$default($this$FooterControls.align(Modifier.Companion, Alignment.Companion.getCenter()), 0.0f, 1, (Object) null), Dp.constructor-impl(64), 0.0f, 2, (Object) null);
                $composer2.startReplaceGroup(5004770);
                ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
                boolean zChangedInstance = $composer2.changedInstance(hintDrop2);
                Object objRememberedValue8 = $composer2.rememberedValue();
                if (zChangedInstance || objRememberedValue8 == Composer.Companion.getEmpty()) {
                    Object obj5 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda4
                        public final Object invoke(Object obj6) {
                            return PlanHomeKt.FooterControls$lambda$142$lambda$141(hintDrop2, (GraphicsLayerScope) obj6);
                        }
                    };
                    $composer2.updateRememberedValue(obj5);
                    objRememberedValue8 = obj5;
                }
                $composer2.endReplaceGroup();
                Modifier modifierGraphicsLayer = GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) objRememberedValue8);
                Alignment center = Alignment.Companion.getCenter();
                ComposerKt.sourceInformationMarkerStart($composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(center, false);
                hintDrop = hintDrop2;
                ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
                CompositionLocalMap currentCompositionLocalMap = $composer2.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer2, modifierGraphicsLayer);
                Function0 constructor = ComposeUiNode.Companion.getConstructor();
                int i4 = ((((48 << 3) & 112) << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer2.startReusableNode();
                if ($composer2.getInserting()) {
                    function04 = constructor;
                    $composer2.createNode(function04);
                } else {
                    function04 = constructor;
                    $composer2.useNode();
                }
                Composer composer = Updater.constructor-impl($composer2);
                Updater.set-impl(composer, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                    composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
                int i5 = (i4 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScope boxScope = BoxScopeInstance.INSTANCE;
                int i6 = ((48 >> 6) & 112) | 6;
                ComposerKt.sourceInformationMarkerStart($composer2, 92606999, "C599@29159L36,599@29104L227:PlanHome.kt#vwezlt");
                String strFooterControls$lambda$136 = editing ? hint : FooterControls$lambda$136(lastHint$delegate);
                Modifier modifier2 = Modifier.Companion;
                $composer2.startReplaceGroup(1849434622);
                ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
                Object objRememberedValue9 = $composer2.rememberedValue();
                if (objRememberedValue9 == Composer.Companion.getEmpty()) {
                    obj2 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda5
                        public final Object invoke(Object obj6) {
                            return PlanHomeKt.FooterControls$lambda$145$lambda$144$lambda$143((SemanticsPropertyReceiver) obj6);
                        }
                    };
                    $composer2.updateRememberedValue(obj2);
                } else {
                    obj2 = objRememberedValue9;
                }
                $composer2.endReplaceGroup();
                TextKt.Text--4IGK_g(strFooterControls$lambda$136, SemanticsModifierKt.semantics$default(modifier2, false, (Function1) obj2, 1, (Object) null), violet, TextUnitKt.getSp(13), (FontStyle) null, FontWeight.Companion.getMedium(), (FontFamily) null, 0L, (TextDecoration) null, TextAlign.box-impl(TextAlign.Companion.getCenter-e0LSkKk()), TextUnitKt.getSp(16), 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer2, 200064, 6, 129488);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                $composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
            } else {
                hintDrop = hintDrop2;
                i = 48;
            }
            $composer2.endReplaceGroup();
            float diameter3 = compact ? Dp.constructor-impl(42) : Dp.constructor-impl(46);
            float t2 = RangesKt.coerceIn(((Number) slide.getValue()).floatValue(), 0.0f, f);
            float f2 = Dp.constructor-impl(Dp.constructor-impl(76) + Dp.constructor-impl(Dp.constructor-impl(diameter3 - Dp.constructor-impl(76)) * t2));
            boolean idle = mode == FooterMode.Idle && ((Number) hintDrop.getValue()).floatValue() > 0.98f && ((Number) slide.getValue()).floatValue() < 0.1f;
            $composer2.startReplaceGroup(761095058);
            ComposerKt.sourceInformation($composer2, "609@29644L168,609@29590L377");
            if (((Number) slide2.getValue()).floatValue() < 1.0f) {
                Modifier modifierAlign = $this$FooterControls.align(Modifier.Companion, Alignment.Companion.getCenterEnd());
                $composer2.startReplaceGroup(5004770);
                ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
                boolean zChangedInstance2 = $composer2.changedInstance(slide2);
                Object objRememberedValue10 = $composer2.rememberedValue();
                if (zChangedInstance2 || objRememberedValue10 == Composer.Companion.getEmpty()) {
                    objRememberedValue10 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda6
                        public final Object invoke(Object obj6) {
                            return PlanHomeKt.FooterControls$lambda$147$lambda$146(slide2, (GraphicsLayerScope) obj6);
                        }
                    };
                    $composer2.updateRememberedValue(objRememberedValue10);
                }
                $composer2.endReplaceGroup();
                Modifier modifierGraphicsLayer2 = GraphicsLayerModifierKt.graphicsLayer(modifierAlign, (Function1) objRememberedValue10);
                ComposerKt.sourceInformationMarkerStart($composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy2 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
                ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
                t = t2;
                CompositionLocalMap currentCompositionLocalMap2 = $composer2.getCurrentCompositionLocalMap();
                editDrop = actionDrop;
                diameter = diameter3;
                Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier($composer2, modifierGraphicsLayer2);
                Function0 constructor2 = ComposeUiNode.Companion.getConstructor();
                int i7 = ((((0 << 3) & 112) << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer2.startReusableNode();
                if ($composer2.getInserting()) {
                    function03 = constructor2;
                    $composer2.createNode(function03);
                } else {
                    function03 = constructor2;
                    $composer2.useNode();
                }
                Composer composer2 = Updater.constructor-impl($composer2);
                Updater.set-impl(composer2, measurePolicyMaybeCachedBoxMeasurePolicy2, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer2, currentCompositionLocalMap2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                }
                Updater.set-impl(composer2, modifierMaterializeModifier2, ComposeUiNode.Companion.getSetModifier());
                int i8 = (i7 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScope boxScope2 = BoxScopeInstance.INSTANCE;
                int i9 = ((0 >> 6) & 112) | 6;
                ComposerKt.sourceInformationMarkerStart($composer2, -122225192, "C615@29935L14,614@29828L129:PlanHome.kt#vwezlt");
                boolean z4 = mode == FooterMode.Swap;
                if (idle || mode == FooterMode.Swap || details) {
                    z = false;
                    z2 = true;
                } else {
                    z = false;
                    z2 = false;
                }
                $composer2.startReplaceGroup(5004770);
                ComposerKt.sourceInformation($composer2, "CC(remember):PlanHome.kt#9igjgp");
                boolean z5 = ($dirty & 3670016) == 1048576;
                Object objRememberedValue11 = $composer2.rememberedValue();
                if (z5 || objRememberedValue11 == Composer.Companion.getEmpty()) {
                    obj = new Function0() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda7
                        public final Object invoke() {
                            return PlanHomeKt.FooterControls$lambda$150$lambda$149$lambda$148(function1);
                        }
                    };
                    $composer2.updateRememberedValue(obj);
                } else {
                    obj = objRememberedValue11;
                }
                $composer2.endReplaceGroup();
                str = "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh";
                str2 = "CC(remember):PlanHome.kt#9igjgp";
                editDrop2 = slide;
                i2 = i;
                str3 = "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp";
                str4 = "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo";
                diameter2 = f2;
                i3 = 5004770;
                PlanAction(z4, details, compact, z2, (Function0) obj, function0, $composer2, (($dirty >> 6) & 896) | (($dirty >> 6) & 112) | (($dirty >> 6) & 458752));
                function05 = function0;
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                $composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
            } else {
                diameter = diameter3;
                editDrop = actionDrop;
                diameter2 = f2;
                str = "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh";
                str2 = "CC(remember):PlanHome.kt#9igjgp";
                t = t2;
                editDrop2 = slide;
                i2 = i;
                i3 = 5004770;
                function05 = function0;
                str3 = "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp";
                str4 = "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo";
            }
            $composer2.endReplaceGroup();
            if (((Number) editDrop.getValue()).floatValue() < 1.0f) {
                final boolean tick = mode == FooterMode.Edit;
                Modifier modifierAlign2 = $this$FooterControls.align(Modifier.Companion, Alignment.Companion.getCenterEnd());
                $composer2.startReplaceGroup(i3);
                String str5 = str2;
                ComposerKt.sourceInformation($composer2, str5);
                boolean zChangedInstance3 = $composer2.changedInstance(editDrop2);
                Object objRememberedValue12 = $composer2.rememberedValue();
                if (zChangedInstance3 || objRememberedValue12 == Composer.Companion.getEmpty()) {
                    Object obj6 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda8
                        public final Object invoke(Object obj7) {
                            return PlanHomeKt.FooterControls$lambda$152$lambda$151(editDrop2, (Density) obj7);
                        }
                    };
                    $composer2.updateRememberedValue(obj6);
                    objRememberedValue12 = obj6;
                }
                $composer2.endReplaceGroup();
                Modifier modifier3 = SizeKt.size-VpY3zN4(OffsetKt.offset(modifierAlign2, (Function1) objRememberedValue12), diameter2, diameter);
                $composer2.startReplaceGroup(-1633490746);
                ComposerKt.sourceInformation($composer2, str5);
                final Animatable editDrop4 = editDrop;
                final float t3 = t;
                boolean zChangedInstance4 = $composer2.changedInstance(editDrop4) | $composer2.changed(t3);
                Object objRememberedValue13 = $composer2.rememberedValue();
                if (zChangedInstance4 || objRememberedValue13 == Composer.Companion.getEmpty()) {
                    objRememberedValue13 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda9
                        public final Object invoke(Object obj7) {
                            return PlanHomeKt.FooterControls$lambda$154$lambda$153(editDrop4, t3, (GraphicsLayerScope) obj7);
                        }
                    };
                    $composer2.updateRememberedValue(objRememberedValue13);
                }
                $composer2.endReplaceGroup();
                Modifier modifier4 = BorderKt.border-xT4_qwU(BackgroundKt.background-bw27NRU$default(ClipKt.clip(GraphicsLayerModifierKt.graphicsLayer(modifier3, (Function1) objRememberedValue13), RoundedCornerShapeKt.getCircleShape()), ColorKt.lerp-jxsXWHM(Color.Companion.getWhite-0d7_KjU(), violet, t3), (Shape) null, 2, (Object) null), Dp.constructor-impl(1), violet, RoundedCornerShapeKt.getCircleShape());
                $composer2.startReplaceGroup(5004770);
                ComposerKt.sourceInformation($composer2, str5);
                boolean zChanged2 = $composer2.changed(tick);
                Object objRememberedValue14 = $composer2.rememberedValue();
                if (zChanged2 || objRememberedValue14 == Composer.Companion.getEmpty()) {
                    Object obj7 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda10
                        public final Object invoke(Object obj8) {
                            return PlanHomeKt.FooterControls$lambda$156$lambda$155(tick, (SemanticsPropertyReceiver) obj8);
                        }
                    };
                    $composer2.updateRememberedValue(obj7);
                    objRememberedValue14 = obj7;
                }
                $composer2.endReplaceGroup();
                Modifier modifierSemantics$default = SemanticsModifierKt.semantics$default(modifier4, false, (Function1) objRememberedValue14, 1, (Object) null);
                boolean z6 = (idle && ((Number) editDrop4.getValue()).floatValue() < 0.1f) || (tick && t3 > 0.9f);
                Role role = Role.box-impl(Role.Companion.getButton-o7Vup1c());
                $composer2.startReplaceGroup(-1746271574);
                ComposerKt.sourceInformation($composer2, str5);
                boolean zChanged3 = $composer2.changed(tick) | (($dirty & 29360128) == 8388608) | (($dirty & 3670016) == 1048576);
                Object objRememberedValue15 = $composer2.rememberedValue();
                if (zChanged3 || objRememberedValue15 == Composer.Companion.getEmpty()) {
                    Object obj8 = new Function0() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda12
                        public final Object invoke() {
                            return PlanHomeKt.FooterControls$lambda$158$lambda$157(tick, function05, function1);
                        }
                    };
                    $composer2.updateRememberedValue(obj8);
                    objRememberedValue15 = obj8;
                }
                $composer2.endReplaceGroup();
                Modifier modifier5 = ClickableKt.clickable-XHw0xAI$default(modifierSemantics$default, z6, (String) null, role, (Function0) objRememberedValue15, 2, (Object) null);
                Alignment center2 = Alignment.Companion.getCenter();
                int i10 = i2;
                ComposerKt.sourceInformationMarkerStart($composer2, 733328855, str4);
                MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy3 = BoxKt.maybeCachedBoxMeasurePolicy(center2, false);
                int i11 = (i10 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, str);
                int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
                CompositionLocalMap currentCompositionLocalMap3 = $composer2.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier($composer2, modifier5);
                Function0 constructor3 = ComposeUiNode.Companion.getConstructor();
                int i12 = ((i11 << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer2, -692256719, str3);
                if (!($composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer2.startReusableNode();
                if ($composer2.getInserting()) {
                    function02 = constructor3;
                    $composer2.createNode(function02);
                } else {
                    function02 = constructor3;
                    $composer2.useNode();
                }
                Composer composer3 = Updater.constructor-impl($composer2);
                Updater.set-impl(composer3, measurePolicyMaybeCachedBoxMeasurePolicy3, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer3, currentCompositionLocalMap3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
                }
                Updater.set-impl(composer3, modifierMaterializeModifier3, ComposeUiNode.Companion.getSetModifier());
                int i13 = (i12 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScope boxScope3 = BoxScopeInstance.INSTANCE;
                int i14 = ((i10 >> 6) & 112) | 6;
                ComposerKt.sourceInformationMarkerStart($composer2, -337044549, "C:PlanHome.kt#vwezlt");
                if (t3 < 0.5f) {
                    $composer2.startReplaceGroup(-337045759);
                    ComposerKt.sourceInformation($composer2, "634@30894L86");
                    TextKt.Text--4IGK_g("EDIT", (Modifier) null, Color.copy-wmQWz5c$default(violet, 1.0f - (2 * t3), 0.0f, 0.0f, 0.0f, 14, (Object) null), TextUnitKt.getSp(13), (FontStyle) null, FontWeight.Companion.getBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer2, 199686, 0, 131026);
                    $composer2.endReplaceGroup();
                } else {
                    $composer2.startReplaceGroup(958962454);
                    ComposerKt.sourceInformation($composer2, "635@31040L15,635@31057L272,635@30998L331");
                    Modifier modifier6 = SizeKt.size-3ABfNKs(Modifier.Companion, Dp.constructor-impl(27));
                    $composer2.startReplaceGroup(5004770);
                    ComposerKt.sourceInformation($composer2, str5);
                    boolean zChanged4 = $composer2.changed(t3);
                    Object objRememberedValue16 = $composer2.rememberedValue();
                    if (zChanged4 || objRememberedValue16 == Composer.Companion.getEmpty()) {
                        objRememberedValue16 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda13
                            public final Object invoke(Object obj9) {
                                return PlanHomeKt.FooterControls$lambda$163$lambda$160$lambda$159(t3, (GraphicsLayerScope) obj9);
                            }
                        };
                        $composer2.updateRememberedValue(objRememberedValue16);
                    }
                    $composer2.endReplaceGroup();
                    Modifier modifierGraphicsLayer3 = GraphicsLayerModifierKt.graphicsLayer(modifier6, (Function1) objRememberedValue16);
                    $composer2.startReplaceGroup(1849434622);
                    ComposerKt.sourceInformation($composer2, str5);
                    Object objRememberedValue17 = $composer2.rememberedValue();
                    if (objRememberedValue17 == Composer.Companion.getEmpty()) {
                        Object obj9 = new Function1() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda2
                            public final Object invoke(Object obj10) {
                                return PlanHomeKt.FooterControls$lambda$163$lambda$162$lambda$161((DrawScope) obj10);
                            }
                        };
                        $composer2.updateRememberedValue(obj9);
                        objRememberedValue17 = obj9;
                    }
                    $composer2.endReplaceGroup();
                    CanvasKt.Canvas(modifierGraphicsLayer3, (Function1) objRememberedValue17, $composer2, i2);
                    $composer2.endReplaceGroup();
                }
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                $composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda3
                public final Object invoke(Object obj10, Object obj11) {
                    return PlanHomeKt.FooterControls$lambda$164($this$FooterControls, editing, direct, details, compact, hint, function1, function05, $changed, (Composer) obj10, ((Integer) obj11).intValue());
                }
            });
        }
    }

    private static final String FooterControls$lambda$136(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$139$lambda$138(String $hint, MutableState $lastHint$delegate) {
        $lastHint$delegate.setValue($hint);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$142$lambda$141(Animatable $hintDrop, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setTranslationY(((Number) $hintDrop.getValue()).floatValue() * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(90)));
        $this$graphicsLayer.setAlpha(RangesKt.coerceIn(1.0f - ((Number) $hintDrop.getValue()).floatValue(), 0.0f, 1.0f));
        $this$graphicsLayer.setScaleX(1.0f - (((Number) $hintDrop.getValue()).floatValue() * 0.25f));
        $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$145$lambda$144$lambda$143(SemanticsPropertyReceiver $this$semantics) {
        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
        SemanticsPropertiesKt.setLiveRegion-hR3wRGc($this$semantics, LiveRegionMode.Companion.getPolite-0phEisY());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$147$lambda$146(Animatable $actionDrop, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setTranslationY(((Number) $actionDrop.getValue()).floatValue() * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(108)));
        $this$graphicsLayer.setRotationZ(((Number) $actionDrop.getValue()).floatValue() * 8.0f);
        $this$graphicsLayer.setAlpha(RangesKt.coerceIn((1 - ((Number) $actionDrop.getValue()).floatValue()) * 3, 0.0f, 1.0f));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$150$lambda$149$lambda$148(Function1 $begin) {
        $begin.invoke(false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final IntOffset FooterControls$lambda$152$lambda$151(Animatable $slide, Density $this$offset) {
        Intrinsics.checkNotNullParameter($this$offset, "$this$offset");
        return IntOffset.box-impl(IntOffset.constructor-impl((MathKt.roundToInt((((Number) $slide.getValue()).floatValue() - 1.0f) * $this$offset.toPx-0680j_4(Dp.constructor-impl(136))) << 32) | (0 & 4294967295L)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$154$lambda$153(Animatable $editDrop, float $t, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setTranslationY($this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl((((Number) $editDrop.getValue()).floatValue() * 108.0f) - (((float) Math.sin($t * 3.141592653589793d)) * 19.0f))));
        $this$graphicsLayer.setRotationZ((((Number) $editDrop.getValue()).floatValue() * (-10.0f)) - (((float) Math.sin($t * 3.141592653589793d)) * 9.0f));
        $this$graphicsLayer.setAlpha(RangesKt.coerceIn((1 - ((Number) $editDrop.getValue()).floatValue()) * 3, 0.0f, 1.0f));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$156$lambda$155(boolean $tick, SemanticsPropertyReceiver $this$semantics) {
        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
        SemanticsPropertiesKt.setContentDescription($this$semantics, $tick ? "Save workout edits" : "Edit");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$158$lambda$157(boolean $tick, Function0 $finish, Function1 $begin) {
        if ($tick) {
            $finish.invoke();
        } else {
            $begin.invoke(true);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$163$lambda$160$lambda$159(float $t, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setAlpha((2 * $t) - 1);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit FooterControls$lambda$163$lambda$162$lambda$161(DrawScope $this$Canvas) {
        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
        float w = Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() >> 32));
        long elbow = Offset.constructor-impl((Float.floatToRawIntBits(0.4f * w) << 32) | (Float.floatToRawIntBits(0.74f * w) & 4294967295L));
        DrawScope.drawLine-NGM6Ib0$default($this$Canvas, Color.Companion.getWhite-0d7_KjU(), Offset.constructor-impl((Float.floatToRawIntBits(0.11f * w) << 32) | (Float.floatToRawIntBits(0.46f * w) & 4294967295L)), elbow, w * 0.15f, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
        DrawScope.drawLine-NGM6Ib0$default($this$Canvas, Color.Companion.getWhite-0d7_KjU(), elbow, Offset.constructor-impl((Float.floatToRawIntBits(0.9f * w) << 32) | (Float.floatToRawIntBits(0.24f * w) & 4294967295L)), w * 0.15f, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:140:0x040f  */
    /* JADX WARN: Removed duplicated region for block: B:145:0x0467  */
    /* JADX WARN: Removed duplicated region for block: B:148:0x04cf  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static final void PlanAction(final boolean r62, final boolean r63, final boolean r64, final boolean r65, final kotlin.jvm.functions.Function0<kotlin.Unit> r66, final kotlin.jvm.functions.Function0<kotlin.Unit> r67, androidx.compose.runtime.Composer r68, final int r69) {
        /*
            Method dump skipped, instructions count: 1261
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt.PlanAction(boolean, boolean, boolean, boolean, kotlin.jvm.functions.Function0, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    private static final float PlanAction$lambda$167(MutableFloatState $elevation$delegate) {
        return ((FloatState) $elevation$delegate).getFloatValue();
    }

    private static final boolean PlanAction$lambda$170(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PlanAction$lambda$171(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final float PlanAction$lambda$172(State<Dp> state) {
        return ((Dp) state.getValue()).unbox-impl();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanAction$lambda$174$lambda$173(Animatable $squash, MutableFloatState $elevation$delegate, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setTranslationY(-$this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(PlanAction$lambda$167($elevation$delegate))));
        float f = 1;
        $this$graphicsLayer.setScaleX(((Number) $squash.getValue()).floatValue() + f);
        $this$graphicsLayer.setScaleY(f - ((Number) $squash.getValue()).floatValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanAction$lambda$176$lambda$175(boolean $circle, Function0 $begin, CoroutineScope $scope, MutableState $busy$delegate, Animatable $squash, Function0 $finish, MutableFloatState $elevation$delegate) {
        if ($circle) {
            PlanAction$lambda$171($busy$delegate, true);
            BuildersKt.launch$default($scope, (CoroutineContext) null, (CoroutineStart) null, new PlanHomeKt$PlanAction$2$1$1($squash, $finish, $elevation$delegate, $busy$delegate, null), 3, (Object) null);
        } else {
            $begin.invoke();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanAction$lambda$178$lambda$177(boolean $circle, SemanticsPropertyReceiver $this$semantics) {
        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
        SemanticsPropertiesKt.setContentDescription($this$semantics, $circle ? "Save changes" : "Reschedule");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PlanAction$lambda$181$lambda$180$lambda$179(DrawScope $this$Canvas) {
        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
        float w = Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() >> 32));
        long elbow = Offset.constructor-impl((Float.floatToRawIntBits(0.4f * w) << 32) | (Float.floatToRawIntBits(0.74f * w) & 4294967295L));
        DrawScope.drawLine-NGM6Ib0$default($this$Canvas, Color.Companion.getWhite-0d7_KjU(), Offset.constructor-impl((Float.floatToRawIntBits(0.11f * w) << 32) | (Float.floatToRawIntBits(0.46f * w) & 4294967295L)), elbow, w * 0.15f, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
        DrawScope.drawLine-NGM6Ib0$default($this$Canvas, Color.Companion.getWhite-0d7_KjU(), elbow, Offset.constructor-impl((Float.floatToRawIntBits(0.9f * w) << 32) | (Float.floatToRawIntBits(0.24f * w) & 4294967295L)), w * 0.15f, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v12, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r7v14 */
    public static final void PreviewOverlay(final PreviewState state, Composer $composer, final int $changed) {
        MutableState displayed$delegate;
        Animatable pop;
        PreviewTarget target;
        MutableState displayed$delegate2;
        PlanHomeKt$PreviewOverlay$2$1 planHomeKt$PreviewOverlay$2$1;
        Animatable pop2;
        MutableState full$delegate;
        ?? r7;
        final PreviewState previewState;
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(1454713424);
        ComposerKt.sourceInformation($composer3, "C(PreviewOverlay)705@34347L7,706@34395L49,707@34459L57,708@34533L43,709@34589L27,710@34647L21,710@34621L47,711@34696L582,711@34673L605,731@35544L3733,731@35501L3776:PlanHome.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(state) ? 4 : 2;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 3) != 2 || !$composer3.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1454713424, $dirty2, -1, "explorer.PreviewOverlay (PlanHome.kt:703)");
            }
            PreviewTarget target2 = state.getTarget();
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart($composer3, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer3.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            Context app = ((Context) objConsume).getApplicationContext();
            $composer3.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue = $composer3.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                Object objMutableStateOf$default = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(objMutableStateOf$default);
                objRememberedValue = objMutableStateOf$default;
            }
            MutableState displayed$delegate3 = (MutableState) objRememberedValue;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue2 = $composer3.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object objMutableStateMapOf = SnapshotStateKt.mutableStateMapOf();
                $composer3.updateRememberedValue(objMutableStateMapOf);
                objRememberedValue2 = objMutableStateMapOf;
            }
            SnapshotStateMap reads = (SnapshotStateMap) objRememberedValue2;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue3 = $composer3.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                Object objMutableStateOf$default2 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(objMutableStateOf$default2);
                objRememberedValue3 = objMutableStateOf$default2;
            }
            final MutableState full$delegate2 = (MutableState) objRememberedValue3;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue4 = $composer3.rememberedValue();
            if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                displayed$delegate = displayed$delegate3;
                Object objAnimatable$default = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer3.updateRememberedValue(objAnimatable$default);
                objRememberedValue4 = objAnimatable$default;
            } else {
                displayed$delegate = displayed$delegate3;
            }
            Animatable pop3 = (Animatable) objRememberedValue4;
            $composer3.endReplaceGroup();
            boolean z = target2 != null;
            $composer3.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChangedInstance = $composer3.changedInstance(state);
            Object objRememberedValue5 = $composer3.rememberedValue();
            if (zChangedInstance || objRememberedValue5 == Composer.Companion.getEmpty()) {
                Object obj = new Function0() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda38
                    public final Object invoke() {
                        return PlanHomeKt.PreviewOverlay$lambda$192$lambda$191(state);
                    }
                };
                $composer3.updateRememberedValue(obj);
                objRememberedValue5 = obj;
            }
            $composer3.endReplaceGroup();
            BackHandlerKt.BackHandler(z, (Function0) objRememberedValue5, $composer3, 0, 0);
            $composer3.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChangedInstance2 = $composer3.changedInstance(pop3) | $composer3.changedInstance(state) | $composer3.changedInstance(target2) | $composer3.changedInstance(app);
            Object objRememberedValue6 = $composer3.rememberedValue();
            if (zChangedInstance2 || objRememberedValue6 == Composer.Companion.getEmpty()) {
                pop = pop3;
                MutableState displayed$delegate4 = displayed$delegate;
                target = target2;
                displayed$delegate2 = displayed$delegate4;
                planHomeKt$PreviewOverlay$2$1 = new PlanHomeKt$PreviewOverlay$2$1(pop, state, reads, target, displayed$delegate4, app, null);
                $composer3.updateRememberedValue(planHomeKt$PreviewOverlay$2$1);
            } else {
                pop = pop3;
                planHomeKt$PreviewOverlay$2$1 = objRememberedValue6;
                target = target2;
                displayed$delegate2 = displayed$delegate;
            }
            $composer3.endReplaceGroup();
            EffectsKt.LaunchedEffect(target, (Function2) planHomeKt$PreviewOverlay$2$1, $composer3, 0);
            OpenDay openDayPreviewOverlay$lambda$188 = PreviewOverlay$lambda$188(full$delegate2);
            $composer3.startReplaceGroup(2115263230);
            ComposerKt.sourceInformation($composer3, "*728@35444L13,728@35310L147");
            if (openDayPreviewOverlay$lambda$188 == null) {
                pop2 = pop;
                full$delegate = full$delegate2;
                r7 = 1;
            } else {
                LocalDate date = openDayPreviewOverlay$lambda$188.getTarget().getDate();
                List<SessionRef> sessions = openDayPreviewOverlay$lambda$188.getTarget().getSessions();
                Map<SessionRef, CalendarRead> reads2 = openDayPreviewOverlay$lambda$188.getReads();
                int index = openDayPreviewOverlay$lambda$188.getIndex();
                Rect rect = openDayPreviewOverlay$lambda$188.getRect();
                Rect tile = openDayPreviewOverlay$lambda$188.getTarget().getTile();
                String plan = openDayPreviewOverlay$lambda$188.getTarget().getMark().getPlan();
                String note = openDayPreviewOverlay$lambda$188.getTarget().getMark().getNote();
                $composer3.startReplaceGroup(5004770);
                ComposerKt.sourceInformation($composer3, "CC(remember):PlanHome.kt#9igjgp");
                Object objRememberedValue7 = $composer3.rememberedValue();
                pop2 = pop;
                if (objRememberedValue7 == Composer.Companion.getEmpty()) {
                    objRememberedValue7 = new Function0() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda39
                        public final Object invoke() {
                            return PlanHomeKt.PreviewOverlay$lambda$196$lambda$195$lambda$194(full$delegate2);
                        }
                    };
                    $composer3.updateRememberedValue(objRememberedValue7);
                }
                $composer3.endReplaceGroup();
                full$delegate = full$delegate2;
                r7 = 1;
                RecordedRunKt.RunScreen(date, sessions, reads2, index, rect, tile, plan, note, (Function0) objRememberedValue7, $composer3, 100663296);
                $composer3 = $composer3;
                Unit unit = Unit.INSTANCE;
            }
            $composer3.endReplaceGroup();
            PreviewTarget item = PreviewOverlay$lambda$184(displayed$delegate2);
            if (item == null) {
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer3.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda40
                        public final Object invoke(Object obj2, Object obj3) {
                            return PlanHomeKt.PreviewOverlay$lambda$197(state, $changed, (Composer) obj2, ((Integer) obj3).intValue());
                        }
                    });
                    return;
                }
                return;
            }
            previewState = state;
            Composer $composer4 = $composer3;
            BoxWithConstraintsKt.BoxWithConstraints(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, (int) r7, (Object) null), (Alignment) null, false, ComposableLambdaKt.rememberComposableLambda(-1358961734, (boolean) r7, new AnonymousClass4(item, state, pop2, reads, target, full$delegate), $composer3, 54), $composer4, 3078, 6);
            $composer2 = $composer4;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer3.skipToGroupEnd();
            previewState = state;
            $composer2 = $composer3;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup2 = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup2 != null) {
            scopeUpdateScopeEndRestartGroup2.updateScope(new Function2() { // from class: explorer.PlanHomeKt$$ExternalSyntheticLambda41
                public final Object invoke(Object obj2, Object obj3) {
                    return PlanHomeKt.PreviewOverlay$lambda$198(previewState, $changed, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PreviewTarget PreviewOverlay$lambda$184(MutableState<PreviewTarget> mutableState) {
        return (PreviewTarget) ((State) mutableState).getValue();
    }

    private static final OpenDay PreviewOverlay$lambda$188(MutableState<OpenDay> mutableState) {
        return (OpenDay) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PreviewOverlay$lambda$189(MutableState<OpenDay> mutableState, OpenDay openDay) {
        mutableState.setValue(openDay);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PreviewOverlay$lambda$192$lambda$191(PreviewState $state) {
        $state.setTarget(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PreviewOverlay$lambda$196$lambda$195$lambda$194(MutableState $full$delegate) {
        $full$delegate.setValue(null);
        return Unit.INSTANCE;
    }

    /* compiled from: PlanHome.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.PlanHomeKt$PreviewOverlay$4, reason: invalid class name */
    static final class AnonymousClass4 implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
        final /* synthetic */ MutableState<OpenDay> $full$delegate;
        final /* synthetic */ PreviewTarget $item;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $pop;
        final /* synthetic */ SnapshotStateMap<SessionRef, CalendarRead> $reads;
        final /* synthetic */ PreviewState $state;
        final /* synthetic */ PreviewTarget $target;

        AnonymousClass4(PreviewTarget previewTarget, PreviewState previewState, Animatable<Float, AnimationVector1D> animatable, SnapshotStateMap<SessionRef, CalendarRead> snapshotStateMap, PreviewTarget previewTarget2, MutableState<OpenDay> mutableState) {
            this.$item = previewTarget;
            this.$state = previewState;
            this.$pop = animatable;
            this.$reads = snapshotStateMap;
            this.$target = previewTarget2;
            this.$full$delegate = mutableState;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        private static final long invoke$lambda$2(MutableState<IntSize> mutableState) {
            return ((IntSize) ((State) mutableState).getValue()).unbox-impl();
        }

        private static final void invoke$lambda$3(MutableState<IntSize> mutableState, long j) {
            mutableState.setValue(IntSize.box-impl(j));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$5$lambda$4(MutableState $measured$delegate, IntSize it) {
            invoke$lambda$3($measured$delegate, it.unbox-impl());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final IntOffset invoke$lambda$7$lambda$6(float $x, Rect $anchor, MutableState $measured$delegate, Density $this$offset) {
            Intrinsics.checkNotNullParameter($this$offset, "$this$offset");
            return IntOffset.box-impl(IntOffset.constructor-impl((MathKt.roundToInt($x) << 32) | (RangesKt.coerceAtLeast(MathKt.roundToInt(($anchor.getTop() - ((int) (invoke$lambda$2($measured$delegate) & 4294967295L))) - $this$offset.toPx-0680j_4(Dp.constructor-impl(3))), $this$offset.roundToPx-0680j_4(Dp.constructor-impl(32))) & 4294967295L)));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$9$lambda$8(PreviewState $state, LayoutCoordinates it) {
            Intrinsics.checkNotNullParameter(it, "it");
            $state.setBounds(LayoutCoordinatesKt.boundsInRoot(it));
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$11$lambda$10(Animatable $pop, float $tip, GraphicsLayerScope $this$graphicsLayer) {
            Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
            float t = ((Number) $pop.getValue()).floatValue();
            $this$graphicsLayer.setTransformOrigin-__ExYCQ(TransformOriginKt.TransformOrigin(RangesKt.coerceIn($tip / RangesKt.coerceAtLeast(Float.intBitsToFloat((int) ($this$graphicsLayer.getSize-NH-jbRc() >> 32)), 1.0f), 0.0f, 1.0f), 1.0f));
            $this$graphicsLayer.setScaleX(RangesKt.coerceAtLeast(t, 0.01f));
            $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
            $this$graphicsLayer.setRotationZ(((t - 1.0f) * 9.0f) + (((Number) $pop.getVelocity()).floatValue() * 0.55f));
            $this$graphicsLayer.setAlpha(RangesKt.coerceIn(2 * t, 0.0f, 1.0f));
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$32$lambda$26$lambda$14$lambda$13(PreviewState $state) {
            $state.setTarget(null);
            return Unit.INSTANCE;
        }

        private static final Rect invoke$lambda$32$lambda$26$lambda$25$lambda$16(MutableState<Rect> mutableState) {
            return (Rect) ((State) mutableState).getValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$32$lambda$26$lambda$25$lambda$19$lambda$18(MutableState $rect$delegate, LayoutCoordinates it) {
            Intrinsics.checkNotNullParameter(it, "it");
            $rect$delegate.setValue(LayoutCoordinatesKt.boundsInRoot(it));
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$32$lambda$26$lambda$25$lambda$21$lambda$20(PreviewTarget $item, int $index, SnapshotStateMap $reads, PreviewState $state, MutableState $rect$delegate, MutableState $full$delegate) {
            PlanHomeKt.PreviewOverlay$lambda$189($full$delegate, new OpenDay($item, $index, invoke$lambda$32$lambda$26$lambda$25$lambda$16($rect$delegate), $reads.toMap()));
            $state.setTarget(null);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final IntOffset invoke$lambda$32$lambda$28$lambda$27(float $tip, Density $this$offset) {
            Intrinsics.checkNotNullParameter($this$offset, "$this$offset");
            return IntOffset.box-impl(IntOffset.constructor-impl((MathKt.roundToInt($tip - $this$offset.toPx-0680j_4(Dp.constructor-impl(9))) << 32) | ((-1) & 4294967295L)));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$32$lambda$31$lambda$30(long $background, DrawScope $this$Canvas) {
            Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
            Path Path = AndroidPath_androidKt.Path();
            Path.moveTo(0.0f, 0.0f);
            Path.lineTo(Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() >> 32)), 0.0f);
            Path.lineTo(Float.intBitsToFloat((int) ($this$Canvas.getCenter-F1C5BW0() >> 32)), Float.intBitsToFloat((int) (4294967295L & $this$Canvas.getSize-NH-jbRc())));
            Path.close();
            DrawScope.drawPath-LG529CI$default($this$Canvas, Path, $background, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 60, (Object) null);
            return Unit.INSTANCE;
        }

        public final void invoke(BoxWithConstraintsScope $this$BoxWithConstraints, Composer $composer, int $changed) {
            Function0 function0;
            Function0 function02;
            float tip;
            Iterator it;
            final PreviewTarget previewTarget;
            final PreviewState previewState;
            Function0 function03;
            Composer composer;
            Function0 function04;
            String note;
            Run run;
            Intrinsics.checkNotNullParameter($this$BoxWithConstraints, "$this$BoxWithConstraints");
            ComposerKt.sourceInformation($composer, "C732@35583L7,735@35709L41,740@36094L15,741@36130L116,742@36281L34,743@36343L323,739@36023L3248:PlanHome.kt#vwezlt");
            int $dirty = $changed;
            if (($changed & 6) == 0) {
                $dirty |= $composer.changed($this$BoxWithConstraints) ? 4 : 2;
            }
            if (($dirty & 19) == 18 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1358961734, $dirty, -1, "explorer.PreviewOverlay.<anonymous> (PlanHome.kt:732)");
            }
            CompositionLocal localDensity = CompositionLocalsKt.getLocalDensity();
            ComposerKt.sourceInformationMarkerStart($composer, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer.consume(localDensity);
            ComposerKt.sourceInformationMarkerEnd($composer);
            float margin = ((Density) objConsume).toPx-0680j_4(Dp.constructor-impl(10));
            float screen = Constraints.getMaxWidth-impl($this$BoxWithConstraints.getConstraints-msEJaDk());
            final Rect anchor = this.$item.getTile();
            $composer.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue = $composer.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                Object objMutableStateOf$default = SnapshotStateKt.mutableStateOf$default(IntSize.box-impl(IntSize.Companion.getZero-YbymL2g()), (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer.updateRememberedValue(objMutableStateOf$default);
                objRememberedValue = objMutableStateOf$default;
            }
            final MutableState measured$delegate = (MutableState) objRememberedValue;
            $composer.endReplaceGroup();
            final float x = RangesKt.coerceIn(Float.intBitsToFloat((int) (anchor.getCenter-F1C5BW0() >> 32)) - (((int) (invoke$lambda$2(measured$delegate) >> 32)) / 2.0f), margin, Math.max(margin, (screen - margin) - ((int) (invoke$lambda$2(measured$delegate) >> 32))));
            final float tip2 = RangesKt.coerceIn(Float.intBitsToFloat((int) (anchor.getCenter-F1C5BW0() >> 32)) - x, 12.0f, Math.max(12.0f, ((int) (invoke$lambda$2(measured$delegate) >> 32)) - 12.0f));
            long background = this.$item.getSessions().isEmpty() ? PlanHomeKt.ink : ColorKt.Color(4292607842L);
            Modifier modifier = SizeKt.widthIn-VpY3zN4$default(Modifier.Companion, 0.0f, Dp.constructor-impl($this$BoxWithConstraints.getMaxWidth-D9Ej5fM() - Dp.constructor-impl(20)), 1, (Object) null);
            $composer.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
            Object objRememberedValue2 = $composer.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object obj = new Function1() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda0
                    public final Object invoke(Object obj2) {
                        return PlanHomeKt.AnonymousClass4.invoke$lambda$5$lambda$4(measured$delegate, (IntSize) obj2);
                    }
                };
                $composer.updateRememberedValue(obj);
                objRememberedValue2 = obj;
            }
            $composer.endReplaceGroup();
            Modifier modifierOnSizeChanged = OnRemeasuredModifierKt.onSizeChanged(modifier, (Function1) objRememberedValue2);
            $composer.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChanged = $composer.changed(x) | $composer.changed(anchor);
            Object objRememberedValue3 = $composer.rememberedValue();
            if (zChanged || objRememberedValue3 == Composer.Companion.getEmpty()) {
                Object obj2 = new Function1() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1
                    public final Object invoke(Object obj3) {
                        return PlanHomeKt.AnonymousClass4.invoke$lambda$7$lambda$6(x, anchor, measured$delegate, (Density) obj3);
                    }
                };
                $composer.updateRememberedValue(obj2);
                objRememberedValue3 = obj2;
            }
            $composer.endReplaceGroup();
            Modifier modifierOffset = OffsetKt.offset(modifierOnSizeChanged, (Function1) objRememberedValue3);
            $composer.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChangedInstance = $composer.changedInstance(this.$state);
            final PreviewState previewState2 = this.$state;
            Object objRememberedValue4 = $composer.rememberedValue();
            if (zChangedInstance || objRememberedValue4 == Composer.Companion.getEmpty()) {
                Object obj3 = new Function1() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda2
                    public final Object invoke(Object obj4) {
                        return PlanHomeKt.AnonymousClass4.invoke$lambda$9$lambda$8(previewState2, (LayoutCoordinates) obj4);
                    }
                };
                $composer.updateRememberedValue(obj3);
                objRememberedValue4 = obj3;
            }
            $composer.endReplaceGroup();
            Modifier modifierOnGloballyPositioned = OnGloballyPositionedModifierKt.onGloballyPositioned(modifierOffset, (Function1) objRememberedValue4);
            $composer.startReplaceGroup(-1633490746);
            ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChangedInstance2 = $composer.changedInstance(this.$pop) | $composer.changed(tip2);
            final Animatable<Float, AnimationVector1D> animatable = this.$pop;
            Object objRememberedValue5 = $composer.rememberedValue();
            if (zChangedInstance2 || objRememberedValue5 == Composer.Companion.getEmpty()) {
                Object obj4 = new Function1() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda3
                    public final Object invoke(Object obj5) {
                        return PlanHomeKt.AnonymousClass4.invoke$lambda$11$lambda$10(animatable, tip2, (GraphicsLayerScope) obj5);
                    }
                };
                $composer.updateRememberedValue(obj4);
                objRememberedValue5 = obj4;
            }
            $composer.endReplaceGroup();
            Modifier modifierGraphicsLayer = GraphicsLayerModifierKt.graphicsLayer(modifierOnGloballyPositioned, (Function1) objRememberedValue5);
            PreviewTarget previewTarget2 = this.$item;
            final PreviewState previewState3 = this.$state;
            SnapshotStateMap<SessionRef, CalendarRead> snapshotStateMap = this.$reads;
            PreviewTarget previewTarget3 = this.$target;
            final MutableState<OpenDay> mutableState = this.$full$delegate;
            String str = "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo";
            ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), $composer, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer, modifierGraphicsLayer);
            Function0 constructor = ComposeUiNode.Companion.getConstructor();
            int i = ((((0 << 3) & 112) << 6) & 896) | 6;
            int i2 = 6;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                function0 = constructor;
                $composer.createNode(function0);
            } else {
                function0 = constructor;
                $composer.useNode();
            }
            Composer composer2 = Updater.constructor-impl($composer);
            Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i3 = (i >> 6) & 14;
            String str2 = "C89@4556L9:Column.kt#2w3rfo";
            ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i4 = ((0 >> 6) & 112) | 6;
            Composer composer3 = $composer;
            ComposerKt.sourceInformationMarkerStart(composer3, 186771468, "C751@36766L21,751@36682L2322,780@39066L48,780@39116L145,780@39017L244:PlanHome.kt#vwezlt");
            Modifier modifierVerticalScroll$default = ScrollKt.verticalScroll$default(SizeKt.heightIn-VpY3zN4$default(Modifier.Companion, 0.0f, Dp.constructor-impl($this$BoxWithConstraints.getMaxHeight-D9Ej5fM() * 0.42f), 1, (Object) null), ScrollKt.rememberScrollState(0, composer3, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null);
            Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(4));
            ComposerKt.sourceInformationMarkerStart(composer3, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy2 = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer3, ((48 >> 3) & 14) | ((48 >> 3) & 112));
            ComposerKt.sourceInformationMarkerStart(composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer3, 0);
            CompositionLocalMap currentCompositionLocalMap2 = composer3.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer3, modifierVerticalScroll$default);
            Function0 constructor2 = ComposeUiNode.Companion.getConstructor();
            int i5 = ((((48 << 3) & 112) << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart(composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer3.startReusableNode();
            if (composer3.getInserting()) {
                function02 = constructor2;
                composer3.createNode(function02);
            } else {
                function02 = constructor2;
                composer3.useNode();
            }
            Composer composer4 = Updater.constructor-impl(composer3);
            Updater.set-impl(composer4, measurePolicyColumnMeasurePolicy2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer4, currentCompositionLocalMap2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer4.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.set-impl(composer4, modifierMaterializeModifier2, ComposeUiNode.Companion.getSetModifier());
            int i6 = (i5 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart(composer3, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
            int i7 = ((48 >> 6) & 112) | 6;
            ComposerKt.sourceInformationMarkerStart(composer3, -1048526801, "C:PlanHome.kt#vwezlt");
            composer3.startReplaceGroup(1351648128);
            ComposerKt.sourceInformation(composer3, "754@37139L21,753@36900L342");
            if (previewTarget2.getSessions().isEmpty()) {
                String plan = previewTarget2.getMark().getPlan();
                if (plan == null) {
                    plan = previewTarget2.getMark().getKind().getLabel();
                }
                String str3 = previewTarget2.getMark().getFilled() ? "Complete" : "Planned";
                String note2 = previewTarget2.getMark().getNote();
                String str4 = plan + " · " + str3 + ((Object) (StringsKt.isBlank(note2) ? "" : "\n" + note2));
                tip = tip2;
                Modifier modifier2 = BackgroundKt.background-bw27NRU(Modifier.Companion, PlanHomeKt.ink, RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(16)));
                composer3.startReplaceGroup(5004770);
                ComposerKt.sourceInformation(composer3, "CC(remember):PlanHome.kt#9igjgp");
                boolean zChangedInstance3 = composer3.changedInstance(previewState3);
                Object objRememberedValue6 = composer3.rememberedValue();
                if (zChangedInstance3 || objRememberedValue6 == Composer.Companion.getEmpty()) {
                    Object obj5 = new Function0() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda4
                        public final Object invoke() {
                            return PlanHomeKt.AnonymousClass4.invoke$lambda$32$lambda$26$lambda$14$lambda$13(previewState3);
                        }
                    };
                    composer3.updateRememberedValue(obj5);
                    objRememberedValue6 = obj5;
                }
                composer3.endReplaceGroup();
                TextKt.Text--4IGK_g(str4, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier2, false, (String) null, (Role) null, (Function0) objRememberedValue6, 7, (Object) null), Dp.constructor-impl(14)), Color.Companion.getWhite-0d7_KjU(), 0L, (FontStyle) null, FontWeight.Companion.getBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 196992, 0, 131032);
            } else {
                tip = tip2;
            }
            composer3.endReplaceGroup();
            composer3.startReplaceGroup(1351662307);
            ComposerKt.sourceInformation(composer3, "*759@37444L43,760@37565L26,762@37730L145,760@37508L1464");
            Iterable sessions = previewTarget2.getSessions();
            int i8 = 0;
            int i9 = 0;
            Iterator it2 = sessions.iterator();
            while (it2.hasNext()) {
                Object next = it2.next();
                int i10 = i9 + 1;
                if (i9 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                Iterable iterable = sessions;
                SessionRef sessionRef = (SessionRef) next;
                CalendarRead calendarRead = (CalendarRead) snapshotStateMap.get(sessionRef);
                int i11 = i8;
                final SnapshotStateMap<SessionRef, CalendarRead> snapshotStateMap2 = snapshotStateMap;
                long j = Intrinsics.areEqual(sessionRef.getType(), "OTHER") ? PlanHomeKt.yellow : PlanHomeKt.pink;
                composer3.startReplaceGroup(5004770);
                ComposerKt.sourceInformation(composer3, "CC(remember):PlanHome.kt#9igjgp");
                boolean zChanged2 = composer3.changed(sessionRef);
                Object objRememberedValue7 = composer3.rememberedValue();
                if (zChanged2 || objRememberedValue7 == Composer.Companion.getEmpty()) {
                    it = it2;
                    objRememberedValue7 = SnapshotStateKt.mutableStateOf$default(Rect.Companion.getZero(), (SnapshotMutationPolicy) null, 2, (Object) null);
                    composer3.updateRememberedValue(objRememberedValue7);
                } else {
                    it = it2;
                }
                final MutableState mutableState2 = (MutableState) objRememberedValue7;
                composer3.endReplaceGroup();
                Composer composer5 = composer3;
                Modifier modifier3 = SizeKt.widthIn-VpY3zN4$default(Modifier.Companion, Dp.constructor-impl(225), 0.0f, 2, (Object) null);
                composer3.startReplaceGroup(5004770);
                ComposerKt.sourceInformation(composer3, "CC(remember):PlanHome.kt#9igjgp");
                boolean zChanged3 = composer3.changed(mutableState2);
                Object objRememberedValue8 = composer3.rememberedValue();
                if (zChanged3 || objRememberedValue8 == Composer.Companion.getEmpty()) {
                    Object obj6 = new Function1() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda5
                        public final Object invoke(Object obj7) {
                            return PlanHomeKt.AnonymousClass4.invoke$lambda$32$lambda$26$lambda$25$lambda$19$lambda$18(mutableState2, (LayoutCoordinates) obj7);
                        }
                    };
                    composer3.updateRememberedValue(obj6);
                    objRememberedValue8 = obj6;
                }
                composer3.endReplaceGroup();
                Modifier modifier4 = BackgroundKt.background-bw27NRU$default(ClipKt.clip(OnGloballyPositionedModifierKt.onGloballyPositioned(modifier3, (Function1) objRememberedValue8), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(16))), background, (Shape) null, 2, (Object) null);
                long background2 = background;
                boolean z = previewTarget3 == previewTarget2;
                composer3.startReplaceGroup(-1224400529);
                ComposerKt.sourceInformation(composer3, "CC(remember):PlanHome.kt#9igjgp");
                boolean zChangedInstance4 = composer3.changedInstance(previewTarget2) | composer3.changed(i9) | composer3.changed(mutableState2) | composer3.changedInstance(previewState3);
                Object objRememberedValue9 = composer3.rememberedValue();
                if (zChangedInstance4 || objRememberedValue9 == Composer.Companion.getEmpty()) {
                    previewTarget = previewTarget2;
                    previewState = previewState3;
                    final int i12 = i9;
                    Object obj7 = new Function0() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda6
                        public final Object invoke() {
                            return PlanHomeKt.AnonymousClass4.invoke$lambda$32$lambda$26$lambda$25$lambda$21$lambda$20(previewTarget, i12, snapshotStateMap2, previewState, mutableState2, mutableState);
                        }
                    };
                    composer3.updateRememberedValue(obj7);
                    objRememberedValue9 = obj7;
                } else {
                    previewTarget = previewTarget2;
                    previewState = previewState3;
                }
                composer3.endReplaceGroup();
                Modifier modifier5 = PaddingKt.padding-VpY3zN4(AnimationModifierKt.animateContentSize$default(ClickableKt.clickable-XHw0xAI$default(modifier4, z, (String) null, (Role) null, (Function0) objRememberedValue9, 6, (Object) null), AnimationSpecKt.spring$default(0.76f, 450.0f, (Object) null, 4, (Object) null), (Function2) null, 2, (Object) null), Dp.constructor-impl(16), Dp.constructor-impl(10));
                ComposerKt.sourceInformationMarkerStart(composer3, -483455358, str);
                MeasurePolicy measurePolicyColumnMeasurePolicy3 = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), composer3, ((0 >> 3) & 14) | ((0 >> 3) & 112));
                ComposerKt.sourceInformationMarkerStart(composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composer3, 0);
                CompositionLocalMap currentCompositionLocalMap3 = composer3.getCurrentCompositionLocalMap();
                String str5 = str;
                Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composer3, modifier5);
                Function0 constructor3 = ComposeUiNode.Companion.getConstructor();
                int i13 = ((((0 << 3) & 112) << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart(composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer3.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer3.startReusableNode();
                if (composer3.getInserting()) {
                    function03 = constructor3;
                    composer3.createNode(function03);
                } else {
                    function03 = constructor3;
                    composer3.useNode();
                }
                Composer composer6 = Updater.constructor-impl(composer3);
                Updater.set-impl(composer6, measurePolicyColumnMeasurePolicy3, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer6, currentCompositionLocalMap3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer6.getInserting() || !Intrinsics.areEqual(composer6.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                    composer6.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                    composer6.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
                }
                Updater.set-impl(composer6, modifierMaterializeModifier3, ComposeUiNode.Companion.getSetModifier());
                int i14 = (i13 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart(composer3, -384672921, str2);
                ColumnScope columnScope3 = ColumnScopeInstance.INSTANCE;
                int i15 = ((0 >> 6) & 112) | 6;
                String str6 = str2;
                Composer composer7 = composer3;
                ComposerKt.sourceInformationMarkerStart(composer7, -1120559171, "C771@38417L411,776@38853L97:PlanHome.kt#vwezlt");
                String plan2 = previewTarget.getMark().getPlan();
                composer7.startReplaceGroup(102400200);
                ComposerKt.sourceInformation(composer7, "*767@38040L89,769@38337L29");
                if (plan2 == null) {
                    composer = composer3;
                } else {
                    String upperCase = plan2.toUpperCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                    TextKt.Text--4IGK_g("PLAN   ·   " + upperCase, (Modifier) null, PlanHomeKt.ink, TextUnitKt.getSp(12), (FontStyle) null, FontWeight.Companion.getBlack(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer7, 200064, 0, 131026);
                    composer7 = composer7;
                    composer7.startReplaceGroup(102405076);
                    ComposerKt.sourceInformation(composer7, "768@38190L118");
                    if (!StringsKt.isBlank(previewTarget.getMark().getNote())) {
                        TextKt.Text--4IGK_g(previewTarget.getMark().getNote(), (Modifier) null, PlanHomeKt.ink, TextUnitKt.getSp(13), (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, TextOverflow.Companion.getEllipsis-gIe3tQ8(), false, 2, 0, (Function1) null, (TextStyle) null, composer7, 3456, 3120, 120818);
                    }
                    composer7.endReplaceGroup();
                    composer = composer3;
                    SpacerKt.Spacer(SizeKt.height-3ABfNKs(Modifier.Companion, Dp.constructor-impl(4)), composer7, i2);
                    Unit unit = Unit.INSTANCE;
                    Unit unit2 = Unit.INSTANCE;
                }
                composer7.endReplaceGroup();
                Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                ComposerKt.sourceInformationMarkerStart(composer7, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
                Modifier modifier6 = Modifier.Companion;
                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composer7, ((384 >> 3) & 14) | ((384 >> 3) & 112));
                ComposerKt.sourceInformationMarkerStart(composer7, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash4 = ComposablesKt.getCurrentCompositeKeyHash(composer7, 0);
                CompositionLocalMap currentCompositionLocalMap4 = composer7.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier4 = ComposedModifierKt.materializeModifier(composer7, modifier6);
                Function0 constructor4 = ComposeUiNode.Companion.getConstructor();
                int i16 = ((((384 << 3) & 112) << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart(composer7, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer7.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer7.startReusableNode();
                if (composer7.getInserting()) {
                    function04 = constructor4;
                    composer7.createNode(function04);
                } else {
                    function04 = constructor4;
                    composer7.useNode();
                }
                Composer composer8 = composer7;
                Composer composer9 = Updater.constructor-impl(composer8);
                Updater.set-impl(composer9, measurePolicyRowMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer9, currentCompositionLocalMap4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer9.getInserting() || !Intrinsics.areEqual(composer9.rememberedValue(), Integer.valueOf(currentCompositeKeyHash4))) {
                    composer9.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash4));
                    composer9.apply(Integer.valueOf(currentCompositeKeyHash4), setCompositeKeyHash4);
                }
                Updater.set-impl(composer9, modifierMaterializeModifier4, ComposeUiNode.Companion.getSetModifier());
                int i17 = (i16 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart(composer8, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                RowScope rowScope = RowScopeInstance.INSTANCE;
                i2 = 6;
                int i18 = ((384 >> 6) & 112) | 6;
                ComposerKt.sourceInformationMarkerStart(composer8, -1611196840, "C772@38497L55,774@38702L100:PlanHome.kt#vwezlt");
                BoxKt.Box(BackgroundKt.background-bw27NRU(SizeKt.size-3ABfNKs(Modifier.Companion, Dp.constructor-impl(10)), j, RoundedCornerShapeKt.getCircleShape()), composer8, 0);
                String string = sessionRef.getStart().atZone(ZoneId.systemDefault()).toLocalTime().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                String strTake = StringsKt.take(string, 5);
                String upperCase2 = sessionRef.getTitle().toUpperCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(upperCase2, "toUpperCase(...)");
                TextKt.Text--4IGK_g("  " + upperCase2 + "   ·   " + strTake + "   ↗", (Modifier) null, PlanHomeKt.ink, TextUnitKt.getSp(16), (FontStyle) null, (FontWeight) null, PlanHomeKt.condensed, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer8, 1576320, 0, 130994);
                ComposerKt.sourceInformationMarkerEnd(composer8);
                ComposerKt.sourceInformationMarkerEnd(composer8);
                composer8.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer8);
                ComposerKt.sourceInformationMarkerEnd(composer8);
                ComposerKt.sourceInformationMarkerEnd(composer8);
                if (calendarRead == null || (run = calendarRead.getRun()) == null || (note = RecordedRunKt.popupStats(run)) == null) {
                    note = calendarRead != null ? calendarRead.getNote() : null;
                    if (note == null) {
                        note = "Reading Samsung Health…";
                    }
                }
                TextKt.Text--4IGK_g(note, (Modifier) null, PlanHomeKt.ink, TextUnitKt.getSp(13), (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer8, 3456, 0, 131058);
                ComposerKt.sourceInformationMarkerEnd(composer8);
                ComposerKt.sourceInformationMarkerEnd(composer);
                composer3.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer3);
                ComposerKt.sourceInformationMarkerEnd(composer3);
                ComposerKt.sourceInformationMarkerEnd(composer3);
                background = background2;
                str = str5;
                previewTarget2 = previewTarget;
                snapshotStateMap = snapshotStateMap2;
                previewState3 = previewState;
                i9 = i10;
                sessions = iterable;
                i8 = i11;
                it2 = it;
                composer3 = composer5;
                str2 = str6;
            }
            Composer composer10 = composer3;
            final long background3 = background;
            composer3.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd(composer3);
            ComposerKt.sourceInformationMarkerEnd(composer3);
            composer10.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer10);
            ComposerKt.sourceInformationMarkerEnd(composer10);
            ComposerKt.sourceInformationMarkerEnd(composer10);
            Modifier modifier7 = SizeKt.height-3ABfNKs(SizeKt.width-3ABfNKs(Modifier.Companion, Dp.constructor-impl(18)), Dp.constructor-impl(9));
            composer3.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composer3, "CC(remember):PlanHome.kt#9igjgp");
            final float tip3 = tip;
            boolean zChanged4 = composer3.changed(tip3);
            Composer composer11 = composer3;
            Object objRememberedValue10 = composer11.rememberedValue();
            if (zChanged4 || objRememberedValue10 == Composer.Companion.getEmpty()) {
                Object obj8 = new Function1() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda7
                    public final Object invoke(Object obj9) {
                        return PlanHomeKt.AnonymousClass4.invoke$lambda$32$lambda$28$lambda$27(tip3, (Density) obj9);
                    }
                };
                composer11.updateRememberedValue(obj8);
                objRememberedValue10 = obj8;
            }
            composer3.endReplaceGroup();
            Modifier modifierOffset2 = OffsetKt.offset(modifier7, (Function1) objRememberedValue10);
            composer3.startReplaceGroup(5004770);
            ComposerKt.sourceInformation(composer3, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChanged5 = composer3.changed(background3);
            Composer composer12 = composer3;
            Object objRememberedValue11 = composer12.rememberedValue();
            if (zChanged5 || objRememberedValue11 == Composer.Companion.getEmpty()) {
                Object obj9 = new Function1() { // from class: explorer.PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda8
                    public final Object invoke(Object obj10) {
                        return PlanHomeKt.AnonymousClass4.invoke$lambda$32$lambda$31$lambda$30(background3, (DrawScope) obj10);
                    }
                };
                composer12.updateRememberedValue(obj9);
                objRememberedValue11 = obj9;
            }
            composer3.endReplaceGroup();
            CanvasKt.Canvas(modifierOffset2, (Function1) objRememberedValue11, composer3, 0);
            ComposerKt.sourceInformationMarkerEnd(composer3);
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    }
}
