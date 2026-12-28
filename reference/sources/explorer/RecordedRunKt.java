package explorer;

import android.content.Context;
import android.view.Window;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimatableKt;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.foundation.BackgroundKt;
import androidx.compose.foundation.CanvasKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyItemScope;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.pager.PagerState;
import androidx.compose.foundation.pager.PagerStateKt;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.geometry.RectKt;
import androidx.compose.ui.graphics.AndroidPath_androidKt;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.PathEffect;
import androidx.compose.ui.graphics.StrokeCap;
import androidx.compose.ui.graphics.StrokeJoin;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.drawscope.DrawStyle;
import androidx.compose.ui.graphics.drawscope.Stroke;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.Font;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontFamilyKt;
import androidx.compose.ui.text.font.FontKt;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.TextUnitKt;
import androidx.compose.ui.window.AndroidDialog_androidKt;
import androidx.compose.ui.window.DialogProperties;
import androidx.compose.ui.window.SecureFlagPolicy;
import dev.running.explorer.R;
import explorer.RecordedRunKt;
import java.io.File;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;

/* compiled from: RecordedRun.kt */
@Metadata(d1 = {"\u0000 \u0001\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\u001a\u001d\u0010\t\u001a\u00020\n*\u0004\u0018\u00010\u000b2\b\b\u0002\u0010\f\u001a\u00020\rH\u0002¢\u0006\u0002\u0010\u000e\u001a\u0014\u0010\u000f\u001a\n \u0010*\u0004\u0018\u00010\n0\n*\u00020\u0011H\u0002\u001a\f\u0010\u0012\u001a\u00020\n*\u00020\u0013H\u0002\u001a\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001f\u001a&\u0010 \u001a\u00020!2\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%H\u0086@¢\u0006\u0002\u0010&\u001a\n\u0010'\u001a\u00020\n*\u00020\u0015\u001a1\u0010(\u001a\u00020)2\u0018\u0010*\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0,0+2\u0006\u0010-\u001a\u00020\u0001H\u0003¢\u0006\u0004\b.\u0010/\u001a\u0012\u00100\u001a\b\u0012\u0004\u0012\u0002010+*\u00020\u0015H\u0002\u001a\u001d\u00102\u001a\u00020)2\u0006\u00103\u001a\u0002012\u0006\u00104\u001a\u00020\u0015H\u0003¢\u0006\u0002\u00105\u001a=\u00106\u001a\u00020)2\u0006\u00107\u001a\u00020\n2\u0006\u00108\u001a\u00020\u00012\u001c\u00109\u001a\u0018\u0012\u0004\u0012\u00020;\u0012\u0004\u0012\u00020)0:¢\u0006\u0002\b<¢\u0006\u0002\b=H\u0003¢\u0006\u0004\b>\u0010?\u001ao\u0010@\u001a\u00020)2\u0006\u0010A\u001a\u00020#2\f\u0010B\u001a\b\u0012\u0004\u0012\u00020%0+2\u0012\u0010C\u001a\u000e\u0012\u0004\u0012\u00020%\u0012\u0004\u0012\u00020!0D2\u0006\u0010E\u001a\u00020\r2\u0006\u0010F\u001a\u00020G2\u0006\u0010H\u001a\u00020G2\b\u0010I\u001a\u0004\u0018\u00010\n2\u0006\u0010J\u001a\u00020\n2\f\u0010K\u001a\b\u0012\u0004\u0012\u00020)0LH\u0007¢\u0006\u0002\u0010M\u001a1\u0010N\u001a\u00020)2\u0006\u00104\u001a\u00020\u00152\b\u0010O\u001a\u0004\u0018\u00010\n2\b\u0010I\u001a\u0004\u0018\u00010\n2\u0006\u0010J\u001a\u00020\nH\u0003¢\u0006\u0002\u0010P\"\u0010\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0003\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0004\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0005\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0006\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000\"\u0018\u0010\u0014\u001a\u00020\n*\u00020\u00158BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0016\u0010\u0017\"\u0018\u0010\u0018\u001a\u00020\n*\u00020\u00158BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u0017\"\u0018\u0010\u001a\u001a\u00020\n*\u00020\u00158BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u0017¨\u0006Q²\u0006\n\u0010R\u001a\u00020SX\u008a\u008e\u0002²\u0006\u0012\u00100\u001a\n\u0012\u0004\u0012\u000201\u0018\u00010+X\u008a\u0084\u0002"}, d2 = {"coal", "Landroidx/compose/ui/graphics/Color;", "J", "citrus", "berry", "sky", "grape", "headline", "Landroidx/compose/ui/text/font/FontFamily;", "fmt", "", "", "n", "", "(Ljava/lang/Double;I)Ljava/lang/String;", "clock", "kotlin.jvm.PlatformType", "Ljava/time/Instant;", "watch", "Ljava/time/Duration;", "distanceLabel", "Lexplorer/Run;", "getDistanceLabel", "(Lexplorer/Run;)Ljava/lang/String;", "paceText", "getPaceText", "kind", "getKind", "androidWorkoutCache", "Lexplorer/WorkoutCache;", "app", "Landroid/content/Context;", "readCalendarActivity", "Lexplorer/CalendarRead;", "date", "Ljava/time/LocalDate;", "ref", "Lexplorer/SessionRef;", "(Landroid/content/Context;Ljava/time/LocalDate;Lexplorer/SessionRef;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "popupStats", "Metrics", "", "data", "", "Lkotlin/Pair;", "color", "Metrics-RPmYEkk", "(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V", "traces", "Lexplorer/Trace;", "Plot", "trace", "run", "(Lexplorer/Trace;Lexplorer/Run;Landroidx/compose/runtime/Composer;I)V", "Section", "title", "accent", "content", "Lkotlin/Function1;", "Landroidx/compose/foundation/layout/ColumnScope;", "Landroidx/compose/runtime/Composable;", "Lkotlin/ExtensionFunctionType;", "Section-iJQMabo", "(Ljava/lang/String;JLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)V", "RunScreen", "day", "refs", "initial", "", "index", "source", "Landroidx/compose/ui/geometry/Rect;", "tile", "plan", "note", "close", "Lkotlin/Function0;", "(Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;ILandroidx/compose/ui/geometry/Rect;Landroidx/compose/ui/geometry/Rect;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "RecordedPage", "routeNote", "(Lexplorer/Run;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V", "app_debug", "closing", ""}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class RecordedRunKt {
    private static final long coal = ColorKt.Color(4279834654L);
    private static final long citrus = ColorKt.Color(4292607842L);
    private static final long berry = ColorKt.Color(4294917284L);
    private static final long sky = ColorKt.Color(4286109695L);
    private static final long grape = ColorKt.Color(4291074815L);
    private static final FontFamily headline = FontFamilyKt.FontFamily(new Font[]{FontKt.Font-YpTlLL0$default(R.font.anton, (FontWeight) null, 0, 0, 14, (Object) null)});

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Metrics_RPmYEkk$lambda$6(List list, long j, int i, Composer composer, int i2) {
        m80MetricsRPmYEkk(list, j, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Plot$lambda$24(Trace trace, Run run, int i, Composer composer, int i2) {
        Plot(trace, run, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RecordedPage$lambda$44(Run run, String str, String str2, String str3, int i, Composer composer, int i2) {
        RecordedPage(run, str, str2, str3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RunScreen$lambda$38(LocalDate localDate, List list, Map map, int i, Rect rect, Rect rect2, String str, String str2, Function0 function0, int i2, Composer composer, int i3) {
        RunScreen(localDate, list, map, i, rect, rect2, str, str2, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i2 | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Section_iJQMabo$lambda$26(String str, long j, Function3 function3, int i, Composer composer, int i2) {
        m81SectioniJQMabo(str, j, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String fmt(Double $this$fmt, int n) {
        if ($this$fmt != null) {
            Double d = (Math.abs($this$fmt.doubleValue()) > Double.MAX_VALUE ? 1 : (Math.abs($this$fmt.doubleValue()) == Double.MAX_VALUE ? 0 : -1)) <= 0 ? $this$fmt : null;
            if (d != null) {
                double dDoubleValue = d.doubleValue();
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                String str = String.format(Locale.US, "%." + n + "f", Arrays.copyOf(new Object[]{Double.valueOf(dDoubleValue)}, 1));
                Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                if (str != null) {
                    return str;
                }
            }
        }
        return "—";
    }

    static /* synthetic */ String fmt$default(Double d, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 0;
        }
        return fmt(d, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String clock(Instant $this$clock) {
        return $this$clock.atZone(ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("HH:mm"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String watch(Duration $this$watch) {
        String str;
        long s = $this$watch.getSeconds();
        if (s >= 3600) {
            str = (s / 3600) + ":";
        } else {
            str = "";
        }
        long j = 60;
        String str2 = String.format(Locale.US, "%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf((s / j) % j), Long.valueOf(s % j)}, 2));
        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
        return str + str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String getDistanceLabel(Run $this$distanceLabel) {
        Double meters = $this$distanceLabel.getMeters();
        return fmt(meters != null ? Double.valueOf(meters.doubleValue() / 1000) : null, 2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String getPaceText(Run $this$paceText) {
        String strPaceLabel = ModelKt.paceLabel($this$paceText.getMeanSpeed());
        return strPaceLabel == null ? "—" : strPaceLabel;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue
    java.lang.NullPointerException: Cannot invoke "java.util.List.iterator()" because the return value of "jadx.core.dex.visitors.regions.SwitchOverStringVisitor$SwitchData.getNewCases()" is null
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:109)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:66)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:77)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:82)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterative(DepthRegionTraversal.java:31)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visit(SwitchOverStringVisitor.java:60)
     */
    public static final String getKind(Run $this$kind) {
        String type = $this$kind.getType();
        switch (type.hashCode()) {
            case -1586487546:
                if (type.equals("TREADMILL")) {
                    return "TREADMILL";
                }
                break;
            case -83499381:
                if (type.equals("TRACK_RUNNING")) {
                    return "TRACK RUN";
                }
                break;
            case 75532016:
                if (type.equals("OTHER")) {
                    return "STRENGTH TRAINING";
                }
                break;
        }
        return ModelKt.isRun($this$kind.getType(), false) ? "RUN" : StringsKt.replace$default($this$kind.getType(), '_', ' ', false, 4, (Object) null);
    }

    public static final WorkoutCache androidWorkoutCache(Context app) {
        Intrinsics.checkNotNullParameter(app, "app");
        File file = new File(app.getNoBackupFilesDir(), "workout-cache-v1");
        ZoneId zoneIdSystemDefault = ZoneId.systemDefault();
        Intrinsics.checkNotNullExpressionValue(zoneIdSystemDefault, "systemDefault(...)");
        return new WorkoutCache(file, zoneIdSystemDefault);
    }

    /* compiled from: RecordedRun.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lexplorer/CalendarRead;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.RecordedRunKt$readCalendarActivity$2", f = "RecordedRun.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.RecordedRunKt$readCalendarActivity$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super CalendarRead>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ LocalDate $date;
        final /* synthetic */ SessionRef $ref;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(SessionRef sessionRef, LocalDate localDate, Context context, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$ref = sessionRef;
            this.$date = localDate;
            this.$app = context;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$ref, this.$date, this.$app, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super CalendarRead> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Exception {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    try {
                        if (!Intrinsics.areEqual(this.$ref.getStart().atZone(ZoneId.systemDefault()).toLocalDate(), this.$date)) {
                            throw new IllegalArgumentException("Failed requirement.".toString());
                        }
                        return RecordedRunKt.androidWorkoutCache(this.$app).detail(this.$ref);
                    } catch (Exception e) {
                        if (e instanceof CancellationException) {
                            throw e;
                        }
                        return new CalendarRead(null, "Saved workout unavailable. Refresh this month.", null, 5, null);
                    }
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public static final Object readCalendarActivity(Context app, LocalDate date, SessionRef ref, Continuation<? super CalendarRead> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(ref, date, app, null), continuation);
    }

    /* JADX WARN: Removed duplicated region for block: B:9:0x008d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.String popupStats(explorer.Run r10) {
        /*
            java.lang.String r0 = "<this>"
            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r10, r0)
            java.lang.String r0 = r10.getType()
            r1 = 0
            boolean r0 = explorer.ModelKt.isRun(r0, r1)
            java.lang.String r2 = "   •   "
            if (r0 == 0) goto L48
            java.lang.String r0 = getDistanceLabel(r10)
            java.time.Duration r1 = r10.getDuration()
            java.lang.String r1 = watch(r1)
            java.lang.String r3 = getPaceText(r10)
            java.lang.StringBuilder r4 = new java.lang.StringBuilder
            r4.<init>()
            java.lang.StringBuilder r0 = r4.append(r0)
            java.lang.String r4 = " km   •   "
            java.lang.StringBuilder r0 = r0.append(r4)
            java.lang.StringBuilder r0 = r0.append(r1)
            java.lang.StringBuilder r0 = r0.append(r2)
            java.lang.StringBuilder r0 = r0.append(r3)
            java.lang.String r1 = " /km"
            java.lang.StringBuilder r0 = r0.append(r1)
            java.lang.String r0 = r0.toString()
            goto Lae
        L48:
            java.time.Duration r0 = r10.getDuration()
            java.lang.String r0 = watch(r0)
            double r3 = r10.getKcal()
            java.lang.Double r3 = java.lang.Double.valueOf(r3)
            r4 = 1
            r5 = 0
            java.lang.String r3 = fmt$default(r3, r1, r4, r5)
            java.lang.Double r6 = r10.getMeanHr()
            if (r6 == 0) goto L8d
            java.lang.Number r6 = (java.lang.Number) r6
            double r6 = r6.doubleValue()
            r8 = 0
            java.lang.Double r9 = java.lang.Double.valueOf(r6)
            java.lang.String r1 = fmt$default(r9, r1, r4, r5)
            java.lang.StringBuilder r4 = new java.lang.StringBuilder
            r4.<init>()
            java.lang.StringBuilder r4 = r4.append(r2)
            java.lang.StringBuilder r1 = r4.append(r1)
            java.lang.String r4 = " bpm"
            java.lang.StringBuilder r1 = r1.append(r4)
            java.lang.String r1 = r1.toString()
            if (r1 != 0) goto L8f
        L8d:
            java.lang.String r1 = ""
        L8f:
            java.lang.StringBuilder r4 = new java.lang.StringBuilder
            r4.<init>()
            java.lang.StringBuilder r0 = r4.append(r0)
            java.lang.StringBuilder r0 = r0.append(r2)
            java.lang.StringBuilder r0 = r0.append(r3)
            java.lang.String r2 = " kcal"
            java.lang.StringBuilder r0 = r0.append(r2)
            java.lang.StringBuilder r0 = r0.append(r1)
            java.lang.String r0 = r0.toString()
        Lae:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.RecordedRunKt.popupStats(explorer.Run):java.lang.String");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: Metrics-RPmYEkk, reason: not valid java name */
    public static final void m80MetricsRPmYEkk(final List<Pair<String, String>> list, long color, Composer $composer, final int $changed) {
        Composer $composer2;
        Function0 function0;
        MeasurePolicy measurePolicy;
        Composer $composer3;
        final long j = color;
        Composer $composer4 = $composer.startRestartGroup(865277864);
        ComposerKt.sourceInformation($composer4, "C(Metrics)P(1,0:c#ui.graphics.Color)73@2857L331:RecordedRun.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer4.changedInstance(list) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer4.changed(j) ? 32 : 16;
        }
        if (($dirty & 19) != 18 || !$composer4.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(865277864, $dirty, -1, "explorer.Metrics (RecordedRun.kt:72)");
            }
            Modifier modifier = PaddingKt.padding-qDBjuR0$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0.0f, Dp.constructor-impl(9), 0.0f, 0.0f, 13, (Object) null);
            ComposerKt.sourceInformationMarkerStart($composer4, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Arrangement.Horizontal start = Arrangement.INSTANCE.getStart();
            Alignment.Vertical top = Alignment.Companion.getTop();
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(start, top, $composer4, ((6 >> 3) & 14) | ((6 >> 3) & 112));
            Modifier modifier2 = modifier;
            String str = "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh";
            ComposerKt.sourceInformationMarkerStart($composer4, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer4, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer4.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer4, modifier2);
            Function0 constructor = ComposeUiNode.Companion.getConstructor();
            int i = ((((6 << 3) & 112) << 6) & 896) | 6;
            String str2 = "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp";
            ComposerKt.sourceInformationMarkerStart($composer4, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer4.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer4.startReusableNode();
            if ($composer4.getInserting()) {
                $composer4.createNode(constructor);
            } else {
                $composer4.useNode();
            }
            Composer composer = Updater.constructor-impl($composer4);
            Updater.set-impl(composer, measurePolicyRowMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i2 = (i >> 6) & 14;
            Composer composer2 = $composer4;
            ComposerKt.sourceInformationMarkerStart(composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            int i3 = ((6 >> 6) & 112) | 6;
            RowScope rowScope = RowScopeInstance.INSTANCE;
            Composer composer3 = composer2;
            ComposerKt.sourceInformationMarkerStart(composer3, -807408653, "C:RecordedRun.kt#vwezlt");
            composer3.startReplaceGroup(528144043);
            ComposerKt.sourceInformation(composer3, "*75@2957L215");
            Iterator it = list.iterator();
            while (it.hasNext()) {
                Pair pair = (Pair) it.next();
                String str3 = (String) pair.component1();
                String str4 = (String) pair.component2();
                Modifier modifierWeight$default = RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null);
                Composer composer4 = composer2;
                ComposerKt.sourceInformationMarkerStart(composer3, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                Arrangement.Horizontal horizontal = start;
                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), composer3, ((0 >> 3) & 14) | ((0 >> 3) & 112));
                ComposerKt.sourceInformationMarkerStart(composer3, -1323940314, str);
                int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer3, 0);
                MeasurePolicy measurePolicy2 = measurePolicyRowMeasurePolicy;
                CompositionLocalMap currentCompositionLocalMap2 = composer3.getCurrentCompositionLocalMap();
                String str5 = str;
                Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer3, modifierWeight$default);
                Function0 constructor2 = ComposeUiNode.Companion.getConstructor();
                int i4 = ((((0 << 3) & 112) << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart(composer3, -692256719, str2);
                if (!(composer3.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer3.startReusableNode();
                if (composer3.getInserting()) {
                    function0 = constructor2;
                    composer3.createNode(function0);
                } else {
                    function0 = constructor2;
                    composer3.useNode();
                }
                Composer composer5 = Updater.constructor-impl(composer3);
                String str6 = str2;
                Updater.set-impl(composer5, measurePolicyColumnMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer5, currentCompositionLocalMap2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer5.getInserting()) {
                    measurePolicy = measurePolicyColumnMeasurePolicy;
                    $composer3 = $composer4;
                } else {
                    measurePolicy = measurePolicyColumnMeasurePolicy;
                    $composer3 = $composer4;
                    if (!Intrinsics.areEqual(composer5.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                    }
                    Updater.set-impl(composer5, modifierMaterializeModifier2, ComposeUiNode.Companion.getSetModifier());
                    int i5 = (i4 >> 6) & 14;
                    Composer composer6 = composer3;
                    ComposerKt.sourceInformationMarkerStart(composer6, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                    ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                    int i6 = ((0 >> 6) & 112) | 6;
                    ComposerKt.sourceInformationMarkerStart(composer6, -1979558489, "C76@3003L58,77@3078L80:RecordedRun.kt#vwezlt");
                    Composer composer7 = composer3;
                    TextKt.Text--4IGK_g(str4, (Modifier) null, color, TextUnitKt.getSp(21), (FontStyle) null, (FontWeight) null, headline, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer6, (($dirty << 3) & 896) | 1575936, 0, 130994);
                    TextKt.Text--4IGK_g(str3, (Modifier) null, Color.copy-wmQWz5c$default(color, 0.8f, 0.0f, 0.0f, 0.0f, 14, (Object) null), TextUnitKt.getSp(10), (FontStyle) null, FontWeight.Companion.getBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer6, 199680, 0, 131026);
                    ComposerKt.sourceInformationMarkerEnd(composer6);
                    ComposerKt.sourceInformationMarkerEnd(composer6);
                    composer7.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composer7);
                    ComposerKt.sourceInformationMarkerEnd(composer7);
                    ComposerKt.sourceInformationMarkerEnd(composer7);
                    $composer4 = $composer3;
                    $dirty = $dirty;
                    start = horizontal;
                    top = top;
                    measurePolicyRowMeasurePolicy = measurePolicy2;
                    modifier2 = modifier2;
                    currentCompositionLocalMap = currentCompositionLocalMap;
                    modifierMaterializeModifier = modifierMaterializeModifier;
                    constructor = constructor;
                    composer2 = composer4;
                    composer3 = composer7;
                    str2 = str6;
                    str = str5;
                }
                composer5.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer5.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                Updater.set-impl(composer5, modifierMaterializeModifier2, ComposeUiNode.Companion.getSetModifier());
                int i52 = (i4 >> 6) & 14;
                Composer composer62 = composer3;
                ComposerKt.sourceInformationMarkerStart(composer62, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                int i62 = ((0 >> 6) & 112) | 6;
                ComposerKt.sourceInformationMarkerStart(composer62, -1979558489, "C76@3003L58,77@3078L80:RecordedRun.kt#vwezlt");
                Composer composer72 = composer3;
                TextKt.Text--4IGK_g(str4, (Modifier) null, color, TextUnitKt.getSp(21), (FontStyle) null, (FontWeight) null, headline, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer62, (($dirty << 3) & 896) | 1575936, 0, 130994);
                TextKt.Text--4IGK_g(str3, (Modifier) null, Color.copy-wmQWz5c$default(color, 0.8f, 0.0f, 0.0f, 0.0f, 14, (Object) null), TextUnitKt.getSp(10), (FontStyle) null, FontWeight.Companion.getBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer62, 199680, 0, 131026);
                ComposerKt.sourceInformationMarkerEnd(composer62);
                ComposerKt.sourceInformationMarkerEnd(composer62);
                composer72.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer72);
                ComposerKt.sourceInformationMarkerEnd(composer72);
                ComposerKt.sourceInformationMarkerEnd(composer72);
                $composer4 = $composer3;
                $dirty = $dirty;
                start = horizontal;
                top = top;
                measurePolicyRowMeasurePolicy = measurePolicy2;
                modifier2 = modifier2;
                currentCompositionLocalMap = currentCompositionLocalMap;
                modifierMaterializeModifier = modifierMaterializeModifier;
                constructor = constructor;
                composer2 = composer4;
                composer3 = composer72;
                str2 = str6;
                str = str5;
            }
            Composer composer8 = composer2;
            $composer2 = $composer4;
            Composer composer9 = composer3;
            j = color;
            composer9.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd(composer9);
            ComposerKt.sourceInformationMarkerEnd(composer8);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer4.skipToGroupEnd();
            $composer2 = $composer4;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.RecordedRunKt$$ExternalSyntheticLambda7
                public final Object invoke(Object obj, Object obj2) {
                    return RecordedRunKt.Metrics_RPmYEkk$lambda$6(list, j, $changed, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:16:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x015a  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x024f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.util.List<explorer.Trace> traces(explorer.Run r30) {
        /*
            Method dump skipped, instructions count: 692
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.RecordedRunKt.traces(explorer.Run):java.util.List");
    }

    private static final Pair<Long, Double> traces$point(Run $this_traces, Instant t, Double v) {
        if (v == null) {
            return null;
        }
        Double d = ((Math.abs(v.doubleValue()) > Double.MAX_VALUE ? 1 : (Math.abs(v.doubleValue()) == Double.MAX_VALUE ? 0 : -1)) <= 0) && t.compareTo($this_traces.getStart()) >= 0 && t.compareTo($this_traces.getEnd()) <= 0 ? v : null;
        if (d != null) {
            return TuplesKt.to(Long.valueOf(Duration.between($this_traces.getStart(), t).toMillis()), Double.valueOf(d.doubleValue()));
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Plot(Trace trace, final Run run, Composer $composer, final int $changed) {
        String str;
        double low;
        final Trace trace2;
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(262185963);
        ComposerKt.sourceInformation($composer3, "C(Plot)P(1)101@4242L49,102@4305L49,105@4538L1253,105@4505L1286:RecordedRun.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(trace) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(run) ? 32 : 16;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 19) == 18 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            trace2 = trace;
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(262185963, $dirty2, -1, "explorer.Plot (RecordedRun.kt:100)");
            }
            $composer3.startReplaceGroup(5004770);
            String str2 = "CC(remember):RecordedRun.kt#9igjgp";
            ComposerKt.sourceInformation($composer3, "CC(remember):RecordedRun.kt#9igjgp");
            boolean zChanged = $composer3.changed(trace);
            Object objRememberedValue = $composer3.rememberedValue();
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                Iterator<T> it = trace.getPoints().iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                double dDoubleValue = ((Number) ((Pair) it.next()).getSecond()).doubleValue();
                while (it.hasNext()) {
                    dDoubleValue = Math.min(dDoubleValue, ((Number) ((Pair) it.next()).getSecond()).doubleValue());
                    str2 = str2;
                }
                str = str2;
                Object objValueOf = Double.valueOf(dDoubleValue);
                $composer3.updateRememberedValue(objValueOf);
                objRememberedValue = objValueOf;
            } else {
                str = "CC(remember):RecordedRun.kt#9igjgp";
            }
            double low2 = ((Number) objRememberedValue).doubleValue();
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer3, str);
            boolean zChanged2 = $composer3.changed(trace);
            Object objRememberedValue2 = $composer3.rememberedValue();
            if (zChanged2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Iterator<T> it2 = trace.getPoints().iterator();
                if (!it2.hasNext()) {
                    throw new NoSuchElementException();
                }
                double dDoubleValue2 = ((Number) ((Pair) it2.next()).getSecond()).doubleValue();
                while (it2.hasNext()) {
                    dDoubleValue2 = Math.max(dDoubleValue2, ((Number) ((Pair) it2.next()).getSecond()).doubleValue());
                    zChanged2 = zChanged2;
                    low2 = low2;
                }
                low = low2;
                Object objValueOf2 = Double.valueOf(dDoubleValue2);
                $composer3.updateRememberedValue(objValueOf2);
                objRememberedValue2 = objValueOf2;
            } else {
                low = low2;
            }
            double high = ((Number) objRememberedValue2).doubleValue();
            $composer3.endReplaceGroup();
            long span = RangesKt.coerceAtLeast(Duration.between(run.getStart(), run.getEnd()).toMillis(), 1L);
            trace2 = trace;
            $composer2 = $composer3;
            m81SectioniJQMabo(trace.getLabel(), trace.m105getColor0d7_KjU(), ComposableLambdaKt.rememberComposableLambda(-726642813, true, new AnonymousClass1(low, high, trace, span, run), $composer3, 54), $composer2, 384);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.RecordedRunKt$$ExternalSyntheticLambda2
                public final Object invoke(Object obj, Object obj2) {
                    return RecordedRunKt.Plot$lambda$24(trace2, run, $changed, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* compiled from: RecordedRun.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.RecordedRunKt$Plot$1, reason: invalid class name */
    static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
        final /* synthetic */ double $high;
        final /* synthetic */ double $low;
        final /* synthetic */ Run $run;
        final /* synthetic */ long $span;
        final /* synthetic */ Trace $trace;

        AnonymousClass1(double d, double d2, Trace trace, long j, Run run) {
            this.$low = d;
            this.$high = d2;
            this.$trace = trace;
            this.$span = j;
            this.$run = run;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((ColumnScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$2$lambda$1(Trace $trace, long $span, double $high, double $low, DrawScope $this$Canvas) {
            long time;
            DrawScope drawScope = $this$Canvas;
            Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
            for (int i = 0; i < 4; i++) {
                float fIntBitsToFloat = (Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() & 4294967295L)) * i) / 3;
                DrawScope.drawLine-NGM6Ib0$default(drawScope, Color.copy-wmQWz5c$default(Color.Companion.getWhite-0d7_KjU(), 0.13f, 0.0f, 0.0f, 0.0f, 14, (Object) null), Offset.constructor-impl((Float.floatToRawIntBits(0.0f) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat) & 4294967295L)), Offset.constructor-impl((Float.floatToRawIntBits(Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() >> 32))) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat) & 4294967295L)), 0.0f, 0, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 504, (Object) null);
            }
            Path line = AndroidPath_androidKt.Path();
            long last = -10000;
            for (Pair<Long, Double> pair : $trace.getPoints()) {
                long time2 = ((Number) pair.component1()).longValue();
                double value = ((Number) pair.component2()).doubleValue();
                float x = (Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() >> 32)) * time2) / $span;
                double ratio = ($high > $low ? 1 : ($high == $low ? 0 : -1)) == 0 ? 0.5d : (value - $low) / ($high - $low);
                float y = ((float) ($trace.getPace() ? ratio : 1 - ratio)) * Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() & 4294967295L));
                if (time2 - last > 5000) {
                    line.moveTo(x, y);
                    time = time2;
                    drawScope = $this$Canvas;
                    DrawScope.drawCircle-VaOC9Bg$default(drawScope, $trace.m105getColor0d7_KjU(), drawScope.toPx-0680j_4(Dp.constructor-impl((float) 1.6d)), Offset.constructor-impl((Float.floatToRawIntBits(x) << 32) | (Float.floatToRawIntBits(y) & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                } else {
                    time = time2;
                    line.lineTo(x, y);
                }
                last = time;
            }
            DrawScope.drawPath-LG529CI$default(drawScope, line, $trace.m105getColor0d7_KjU(), 0.0f, new Stroke(drawScope.toPx-0680j_4(Dp.constructor-impl((float) 1.65d)), 0.0f, StrokeCap.Companion.getRound-KaPHkGw(), StrokeJoin.Companion.getRound-LxFBmk8(), (PathEffect) null, 18, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 52, (Object) null);
            return Unit.INSTANCE;
        }

        public final void invoke(ColumnScope $this$Section, Composer $composer, int $changed) {
            Function0 function0;
            Intrinsics.checkNotNullParameter($this$Section, "$this$Section");
            ComposerKt.sourceInformation($composer, "C106@4548L85,107@4713L820,107@4642L891,126@5542L243:RecordedRun.kt#vwezlt");
            if (($changed & 17) == 16 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-726642813, $changed, -1, "explorer.Plot.<anonymous> (RecordedRun.kt:106)");
            }
            TextKt.Text--4IGK_g(RecordedRunKt.Plot$label(this.$trace, this.$low) + " – " + RecordedRunKt.Plot$label(this.$trace, this.$high) + " " + this.$trace.getUnit(), (Modifier) null, Color.Companion.getWhite-0d7_KjU(), TextUnitKt.getSp(15), (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 3456, 0, 131058);
            Modifier modifier = PaddingKt.padding-VpY3zN4$default(SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(134)), 0.0f, Dp.constructor-impl(10), 1, (Object) null);
            $composer.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation($composer, "CC(remember):RecordedRun.kt#9igjgp");
            boolean zChangedInstance = $composer.changedInstance(this.$trace) | $composer.changed(this.$span) | $composer.changed(this.$high) | $composer.changed(this.$low);
            final Trace trace = this.$trace;
            final long j = this.$span;
            final double d = this.$high;
            final double d2 = this.$low;
            Object objRememberedValue = $composer.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = new Function1() { // from class: explorer.RecordedRunKt$Plot$1$$ExternalSyntheticLambda0
                    public final Object invoke(Object obj) {
                        return RecordedRunKt.AnonymousClass1.invoke$lambda$2$lambda$1(trace, j, d, d2, (DrawScope) obj);
                    }
                };
                $composer.updateRememberedValue(objRememberedValue);
            }
            $composer.endReplaceGroup();
            CanvasKt.Canvas(modifier, (Function1) objRememberedValue, $composer, 6);
            Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            Arrangement.Horizontal spaceBetween = Arrangement.INSTANCE.getSpaceBetween();
            Run run = this.$run;
            Trace trace2 = this.$trace;
            ComposerKt.sourceInformationMarkerStart($composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(spaceBetween, Alignment.Companion.getTop(), $composer, ((54 >> 3) & 14) | ((54 >> 3) & 112));
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer, modifierFillMaxWidth$default);
            Function0 constructor = ComposeUiNode.Companion.getConstructor();
            int i = ((((54 << 3) & 112) << 6) & 896) | 6;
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
            Composer composer = Updater.constructor-impl($composer);
            Updater.set-impl(composer, measurePolicyRowMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i2 = (i >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i3 = ((54 >> 6) & 112) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, 703458381, "C:RecordedRun.kt#vwezlt");
            $composer.startReplaceGroup(299786870);
            ComposerKt.sourceInformation($composer, "*128@5731L44");
            for (String str : CollectionsKt.listOf(new String[]{RecordedRunKt.clock(run.getStart()), trace2.getPoints().size() + " samples", RecordedRunKt.clock(run.getEnd())})) {
                Intrinsics.checkNotNull(str);
                TextKt.Text--4IGK_g(str, (Modifier) null, Color.Companion.getLightGray-0d7_KjU(), TextUnitKt.getSp(11), (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 3456, 0, 131058);
            }
            $composer.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd($composer);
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

    /* JADX INFO: Access modifiers changed from: private */
    public static final String Plot$label(Trace $trace, double v) {
        return $trace.getPace() ? ModelKt.paceMinutes(v) : fmt(Double.valueOf(v), 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: Section-iJQMabo, reason: not valid java name */
    public static final void m81SectioniJQMabo(final String title, final long accent, final Function3<? super ColumnScope, ? super Composer, ? super Integer, Unit> function3, Composer $composer, final int $changed) {
        String str;
        Composer $composer2 = $composer.startRestartGroup(-1663789319);
        ComposerKt.sourceInformation($composer2, "C(Section)P(2,0:c#ui.graphics.Color)135@5901L196:RecordedRun.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            str = title;
            $dirty |= $composer2.changed(str) ? 4 : 2;
        } else {
            str = title;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(accent) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer2.changedInstance(function3) ? 256 : 128;
        }
        if (($dirty & 147) != 146 || !$composer2.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1663789319, $dirty, -1, "explorer.Section (RecordedRun.kt:134)");
            }
            Modifier modifier = PaddingKt.padding-3ABfNKs(BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ColorKt.Color(4280887342L), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(22))), Dp.constructor-impl(18));
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), $composer2, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer2.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer2, modifier);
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
            int $dirty2 = $dirty;
            Updater.set-impl(composer, measurePolicyColumnMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i2 = (i >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart($composer2, 322289395, "C136@6014L59,137@6082L9:RecordedRun.kt#vwezlt");
            TextKt.Text--4IGK_g(str, (Modifier) null, accent, TextUnitKt.getSp(20), (FontStyle) null, (FontWeight) null, headline, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer2, ($dirty2 & 14) | 1575936 | (($dirty2 << 3) & 896), 0, 130994);
            function3.invoke(columnScope, $composer2, Integer.valueOf(((((0 >> 6) & 112) | 6) & 14) | (($dirty2 >> 3) & 112)));
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer2.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.RecordedRunKt$$ExternalSyntheticLambda3
                public final Object invoke(Object obj, Object obj2) {
                    return RecordedRunKt.Section_iJQMabo$lambda$26(title, accent, function3, $changed, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    public static final void RunScreen(final LocalDate day, final List<SessionRef> list, final Map<SessionRef, CalendarRead> map, final int index, final Rect source, final Rect tile, final String plan, final String note, final Function0<Unit> function0, Composer $composer, final int $changed) {
        int i;
        String str;
        Animatable anim;
        Composer $composer2;
        Intrinsics.checkNotNullParameter(day, "day");
        Intrinsics.checkNotNullParameter(list, "refs");
        Intrinsics.checkNotNullParameter(map, "initial");
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(tile, "tile");
        Intrinsics.checkNotNullParameter(note, "note");
        Intrinsics.checkNotNullParameter(function0, "close");
        Composer $composer3 = $composer.startRestartGroup(1988516303);
        ComposerKt.sourceInformation($composer3, "C(RunScreen)P(1,6,3,2,7,8,5,4)143@6327L13,143@6289L51,144@6355L24,145@6405L7,146@6446L83,147@6543L27,148@6590L34,149@6653L172,149@6629L196,155@6854L14,155@6958L2838,155@6830L2966:RecordedRun.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(day) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(list) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changedInstance(map) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            i = index;
            $dirty |= $composer3.changed(i) ? 2048 : 1024;
        } else {
            i = index;
        }
        if (($changed & 24576) == 0) {
            $dirty |= $composer3.changed(source) ? 16384 : 8192;
        }
        if ((196608 & $changed) == 0) {
            $dirty |= $composer3.changed(tile) ? 131072 : 65536;
        }
        if ((1572864 & $changed) == 0) {
            str = plan;
            $dirty |= $composer3.changed(str) ? 1048576 : 524288;
        } else {
            str = plan;
        }
        if ((12582912 & $changed) == 0) {
            $dirty |= $composer3.changed(note) ? 8388608 : 4194304;
        }
        if ((100663296 & $changed) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 67108864 : 33554432;
        }
        if ((38347923 & $dirty) == 38347922 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1988516303, $dirty, -1, "explorer.RunScreen (RecordedRun.kt:142)");
            }
            $composer3.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer3, "CC(remember):RecordedRun.kt#9igjgp");
            boolean zChangedInstance = $composer3.changedInstance(list);
            Object objRememberedValue = $composer3.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = new Function0() { // from class: explorer.RecordedRunKt$$ExternalSyntheticLambda4
                    public final Object invoke() {
                        return Integer.valueOf(list.size());
                    }
                };
                $composer3.updateRememberedValue(objRememberedValue);
            }
            $composer3.endReplaceGroup();
            PagerState pager = PagerStateKt.rememberPagerState(i, 0.0f, (Function0) objRememberedValue, $composer3, ($dirty >> 9) & 14, 2);
            ComposerKt.sourceInformationMarkerStart($composer3, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
            int $dirty2 = $dirty;
            ComposerKt.sourceInformationMarkerStart($composer3, -954203484, "CC(remember):Effects.kt#9igjgp");
            Object objRememberedValue2 = $composer3.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, $composer3);
                $composer3.updateRememberedValue(objRememberedValue2);
            }
            CoroutineScope scope = (CoroutineScope) objRememberedValue2;
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart($composer3, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer3.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            Context app = ((Context) objConsume).getApplicationContext();
            $composer3.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer3, "CC(remember):RecordedRun.kt#9igjgp");
            Object objRememberedValue3 = $composer3.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                SnapshotStateMap snapshotStateMapMutableStateMapOf = SnapshotStateKt.mutableStateMapOf();
                snapshotStateMapMutableStateMapOf.putAll(map);
                $composer3.updateRememberedValue(snapshotStateMapMutableStateMapOf);
                objRememberedValue3 = snapshotStateMapMutableStateMapOf;
            }
            SnapshotStateMap reads = (SnapshotStateMap) objRememberedValue3;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer3, "CC(remember):RecordedRun.kt#9igjgp");
            Object objRememberedValue4 = $composer3.rememberedValue();
            if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                Object objAnimatable$default = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer3.updateRememberedValue(objAnimatable$default);
                objRememberedValue4 = objAnimatable$default;
            }
            Animatable anim2 = (Animatable) objRememberedValue4;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer3, "CC(remember):RecordedRun.kt#9igjgp");
            Object objRememberedValue5 = $composer3.rememberedValue();
            if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                objRememberedValue5 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(objRememberedValue5);
            }
            final MutableState closing$delegate = (MutableState) objRememberedValue5;
            $composer3.endReplaceGroup();
            Boolean boolValueOf = Boolean.valueOf(RunScreen$lambda$33(closing$delegate));
            $composer3.startReplaceGroup(-1746271574);
            ComposerKt.sourceInformation($composer3, "CC(remember):RecordedRun.kt#9igjgp");
            boolean zChangedInstance2 = $composer3.changedInstance(anim2) | (($dirty2 & 234881024) == 67108864);
            C00201.C00021 c00021RememberedValue = $composer3.rememberedValue();
            if (zChangedInstance2 || c00021RememberedValue == Composer.Companion.getEmpty()) {
                c00021RememberedValue = new C00201.C00021(anim2, function0, closing$delegate, null);
                $composer3.updateRememberedValue(c00021RememberedValue);
            }
            $composer3.endReplaceGroup();
            EffectsKt.LaunchedEffect(boolValueOf, (Function2) c00021RememberedValue, $composer3, 0);
            $composer3.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer3, "CC(remember):RecordedRun.kt#9igjgp");
            Object objRememberedValue6 = $composer3.rememberedValue();
            if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                anim = anim2;
                Object obj = new Function0() { // from class: explorer.RecordedRunKt$$ExternalSyntheticLambda5
                    public final Object invoke() {
                        return RecordedRunKt.RunScreen$lambda$37$lambda$36(closing$delegate);
                    }
                };
                $composer3.updateRememberedValue(obj);
                objRememberedValue6 = obj;
            } else {
                anim = anim2;
            }
            $composer3.endReplaceGroup();
            $composer2 = $composer3;
            AndroidDialog_androidKt.Dialog((Function0) objRememberedValue6, new DialogProperties(false, false, (SecureFlagPolicy) null, false, false, 7, (DefaultConstructorMarker) null), ComposableLambdaKt.rememberComposableLambda(-939899304, true, new AnonymousClass3(anim, source, tile, closing$delegate, pager, list, scope, app, day, reads, str, note), $composer2, 54), $composer2, 438, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.RecordedRunKt$$ExternalSyntheticLambda6
                public final Object invoke(Object obj2, Object obj3) {
                    return RecordedRunKt.RunScreen$lambda$38(day, list, map, index, source, tile, plan, note, function0, $changed, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    /* compiled from: RecordsBridge.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.RecordedRunKt$RunScreen$1, reason: invalid class name and case insensitive filesystem */
    /* loaded from: /tmp/classes6.dex */
    static final class C00201 extends Lambda implements Function2<Composer, Integer, Unit> {
        final /* synthetic */ int $$changed;
        final /* synthetic */ Function0<Unit> $close;
        final /* synthetic */ LocalDate $day;
        final /* synthetic */ int $index;
        final /* synthetic */ Map<SessionRef, CalendarRead> $initial;
        final /* synthetic */ String $note;
        final /* synthetic */ String $plan;
        final /* synthetic */ List<SessionRef> $refs;
        final /* synthetic */ Rect $source;
        final /* synthetic */ Rect $tile;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00201(LocalDate localDate, List<SessionRef> list, Map<SessionRef, CalendarRead> map, int i, Rect rect, Rect rect2, String str, String str2, Function0<Unit> function0, int i2) {
            super(2);
            this.$day = localDate;
            this.$refs = list;
            this.$initial = map;
            this.$index = i;
            this.$source = rect;
            this.$tile = rect2;
            this.$plan = str;
            this.$note = str2;
            this.$close = function0;
            this.$$changed = i2;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((Composer) obj, ((Number) obj2).intValue());
            return Unit.INSTANCE;
        }

        public final void invoke(Composer composer, int i) {
            RecordedRunKt.RunScreen(this.$day, this.$refs, this.$initial, this.$index, this.$source, this.$tile, this.$plan, this.$note, this.$close, composer, RecomposeScopeImplKt.updateChangedFlags(this.$$changed | 1));
        }

        /* compiled from: RecordedRun.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.RecordedRunKt$RunScreen$1$1", f = "RecordedRun.kt", i = {}, l = {152, 154}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.RecordedRunKt$RunScreen$1$1, reason: invalid class name and collision with other inner class name */
        /* loaded from: /tmp/classes4.dex */
        static final class C00021 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Animatable<Float, AnimationVector1D> $anim;
            final /* synthetic */ Function0<Unit> $close;
            final /* synthetic */ MutableState<Boolean> $closing$delegate;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C00021(Animatable<Float, AnimationVector1D> animatable, Function0<Unit> function0, MutableState<Boolean> mutableState, Continuation<? super C00021> continuation) {
                super(2, continuation);
                this.$anim = animatable;
                this.$close = function0;
                this.$closing$delegate = mutableState;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C00021(this.$anim, this.$close, this.$closing$delegate, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            public final Object invokeSuspend(Object $result) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                switch (this.label) {
                    case 0:
                        ResultKt.throwOnFailure($result);
                        if (RecordedRunKt.RunScreen$lambda$33(this.$closing$delegate)) {
                            this.label = 1;
                            if (Animatable.animateTo$default(this.$anim, Boxing.boxFloat(0.0f), AnimationSpecKt.spring$default(0.82f, 335.0f, (Object) null, 4, (Object) null), Boxing.boxFloat(-1.6f), (Function1) null, (Continuation) this, 8, (Object) null) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            this.$close.invoke();
                            Unit unit = Unit.INSTANCE;
                            return Unit.INSTANCE;
                        }
                        this.label = 2;
                        if (Animatable.animateTo$default(this.$anim, Boxing.boxFloat(1.0f), AnimationSpecKt.spring$default(0.64f, 230.0f, (Object) null, 4, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        return Unit.INSTANCE;
                    case 1:
                        ResultKt.throwOnFailure($result);
                        this.$close.invoke();
                        Unit unit2 = Unit.INSTANCE;
                        return Unit.INSTANCE;
                    case 2:
                        ResultKt.throwOnFailure($result);
                        return Unit.INSTANCE;
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RunScreen$lambda$33(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RunScreen$lambda$34(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* compiled from: RecordedRun.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.RecordedRunKt$RunScreen$3, reason: invalid class name */
    static final class AnonymousClass3 implements Function2<Composer, Integer, Unit> {
        final /* synthetic */ Animatable<Float, AnimationVector1D> $anim;
        final /* synthetic */ Context $app;
        final /* synthetic */ MutableState<Boolean> $closing$delegate;
        final /* synthetic */ LocalDate $day;
        final /* synthetic */ String $note;
        final /* synthetic */ PagerState $pager;
        final /* synthetic */ String $plan;
        final /* synthetic */ SnapshotStateMap<SessionRef, CalendarRead> $reads;
        final /* synthetic */ List<SessionRef> $refs;
        final /* synthetic */ CoroutineScope $scope;
        final /* synthetic */ Rect $source;
        final /* synthetic */ Rect $tile;

        AnonymousClass3(Animatable<Float, AnimationVector1D> animatable, Rect rect, Rect rect2, MutableState<Boolean> mutableState, PagerState pagerState, List<SessionRef> list, CoroutineScope coroutineScope, Context context, LocalDate localDate, SnapshotStateMap<SessionRef, CalendarRead> snapshotStateMap, String str, String str2) {
            this.$anim = animatable;
            this.$source = rect;
            this.$tile = rect2;
            this.$closing$delegate = mutableState;
            this.$pager = pagerState;
            this.$refs = list;
            this.$scope = coroutineScope;
            this.$app = context;
            this.$day = localDate;
            this.$reads = snapshotStateMap;
            this.$plan = str;
            this.$note = str2;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
            invoke((Composer) p1, ((Number) p2).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$1$lambda$0(Window $window) {
            if ($window != null) {
                $window.setDimAmount(0.0f);
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$3$lambda$2(Animatable $anim, DrawScope $this$Canvas) {
            Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
            DrawScope.drawRect-n-J9OG0$default($this$Canvas, Color.copy-wmQWz5c$default(Color.Companion.getBlack-0d7_KjU(), 0.36f * RangesKt.coerceIn(((Number) $anim.getValue()).floatValue(), 0.0f, 1.0f), 0.0f, 0.0f, 0.0f, 14, (Object) null), 0L, 0L, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 126, (Object) null);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$5$lambda$4(Animatable $anim, Rect $source, Rect $tile, MutableState $closing$delegate, GraphicsLayerScope $this$graphicsLayer) {
            Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
            float t = ((Number) $anim.getValue()).floatValue();
            float rest = 1 - t;
            Rect target = RecordedRunKt.RunScreen$lambda$33($closing$delegate) ? RectKt.lerp($source, $tile, RangesKt.coerceIn(rest, 0.0f, 1.0f)) : $source;
            $this$graphicsLayer.setAlpha(RangesKt.coerceIn(3 * t, 0.0f, 1.0f));
            float f = 2;
            $this$graphicsLayer.setTranslationX((Float.intBitsToFloat((int) (target.getCenter-F1C5BW0() >> 32)) - (Float.intBitsToFloat((int) ($this$graphicsLayer.getSize-NH-jbRc() >> 32)) / f)) * rest);
            $this$graphicsLayer.setTranslationY((Float.intBitsToFloat((int) (target.getCenter-F1C5BW0() & 4294967295L)) - (Float.intBitsToFloat((int) ($this$graphicsLayer.getSize-NH-jbRc() & 4294967295L)) / f)) * rest);
            Rect rect = target;
            $this$graphicsLayer.setScaleX(((rest * (rect.getRight() - rect.getLeft())) / Float.intBitsToFloat((int) ($this$graphicsLayer.getSize-NH-jbRc() >> 32))) + t);
            Rect rect2 = target;
            $this$graphicsLayer.setScaleY(((rest * (rect2.getBottom() - rect2.getTop())) / Float.intBitsToFloat((int) ($this$graphicsLayer.getSize-NH-jbRc() & 4294967295L))) + t);
            $this$graphicsLayer.setRotationZ((((float) Math.sin(t * 3.141592653589793d)) * (RecordedRunKt.RunScreen$lambda$33($closing$delegate) ? -2.0f : 3.0f)) + (((Number) $anim.getVelocity()).floatValue() * 0.17f));
            $this$graphicsLayer.setShape(RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(RangesKt.coerceAtLeast(rest, 0.0f) * 32)));
            $this$graphicsLayer.setClip(true);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$14$lambda$13$lambda$12$lambda$9$lambda$8$lambda$7$lambda$6(CoroutineScope $scope, PagerState $pager, int $i) {
            BuildersKt.launch$default($scope, (CoroutineContext) null, (CoroutineStart) null, new RecordedRunKt$RunScreen$3$4$1$1$1$1$1$1$1($pager, $i, null), 3, (Object) null);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$14$lambda$13$lambda$12$lambda$11$lambda$10(MutableState $closing$delegate) {
            RecordedRunKt.RunScreen$lambda$34($closing$delegate, true);
            return Unit.INSTANCE;
        }

        /* JADX WARN: Removed duplicated region for block: B:130:0x0755  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final void invoke(androidx.compose.runtime.Composer r144, int r145) {
            /*
                Method dump skipped, instructions count: 2291
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.RecordedRunKt.AnonymousClass3.invoke(androidx.compose.runtime.Composer, int):void");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RunScreen$lambda$37$lambda$36(MutableState $closing$delegate) {
        RunScreen$lambda$34($closing$delegate, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:71:0x01c8  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void RecordedPage(final explorer.Run r27, final java.lang.String r28, final java.lang.String r29, final java.lang.String r30, androidx.compose.runtime.Composer r31, final int r32) {
        /*
            Method dump skipped, instructions count: 483
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.RecordedRunKt.RecordedPage(explorer.Run, java.lang.String, java.lang.String, java.lang.String, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<Trace> RecordedPage$lambda$40(State<? extends List<Trace>> state) {
        return (List) state.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RecordedPage$lambda$43$lambda$42(final String $plan, final boolean $running, final String $note, final String $date, final Run $run, final String $routeNote, final State $traces$delegate, LazyListScope $this$LazyColumn) {
        Intrinsics.checkNotNullParameter($this$LazyColumn, "$this$LazyColumn");
        if ($plan != null) {
            LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(-656602179, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$1
                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                    invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                    return Unit.INSTANCE;
                }

                /* JADX WARN: Removed duplicated region for block: B:43:0x0365  */
                /* JADX WARN: Removed duplicated region for block: B:44:0x03c9  */
                /* JADX WARN: Removed duplicated region for block: B:47:0x0412  */
                /* JADX WARN: Removed duplicated region for block: B:50:? A[RETURN, SYNTHETIC] */
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct add '--show-bad-code' argument
                */
                public final void invoke(androidx.compose.foundation.lazy.LazyItemScope r99, androidx.compose.runtime.Composer r100, int r101) {
                    /*
                        Method dump skipped, instructions count: 1046
                        To view this dump add '--comments-level debug' option
                    */
                    throw new UnsupportedOperationException("Method not decompiled: explorer.RecordedRunKt$RecordedPage$1$1$1.invoke(androidx.compose.foundation.lazy.LazyItemScope, androidx.compose.runtime.Composer, int):void");
                }
            }), 3, (Object) null);
        }
        LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(683584546, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$2
            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
                Intrinsics.checkNotNullParameter($this$item, "$this$item");
                ComposerKt.sourceInformation($composer, "C221@11205L63:RecordedRun.kt#vwezlt");
                if (($changed & 17) == 16 && $composer.getSkipping()) {
                    $composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(683584546, $changed, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:221)");
                }
                long j = Color.Companion.getWhite-0d7_KjU();
                FontFamily fontFamily = RecordedRunKt.headline;
                TextKt.Text--4IGK_g($date, (Modifier) null, j, TextUnitKt.getSp(21), (FontStyle) null, (FontWeight) null, fontFamily, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 1576320, 0, 130994);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }), 3, (Object) null);
        LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(-631406951, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$3
            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
                Function0 function0;
                String string;
                Intrinsics.checkNotNullParameter($this$item, "$this$item");
                ComposerKt.sourceInformation($composer, "C223@11322L862:RecordedRun.kt#vwezlt");
                if (($changed & 17) == 16 && $composer.getSkipping()) {
                    $composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-631406951, $changed, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:223)");
                }
                Modifier modifier = PaddingKt.padding-3ABfNKs(BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), RecordedRunKt.citrus, RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(23))), Dp.constructor-impl(19));
                Run run = $run;
                boolean z = $running;
                ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), $composer, ((0 >> 3) & 14) | ((0 >> 3) & 112));
                ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                CompositionLocalMap currentCompositionLocalMap = $composer.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer, modifier);
                Function0 constructor = ComposeUiNode.Companion.getConstructor();
                int i = ((((0 << 3) & 112) << 6) & 896) | 6;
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
                Composer composer = Updater.constructor-impl($composer);
                Updater.set-impl(composer, measurePolicyColumnMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                    composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
                int i2 = (i >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                int i3 = ((0 >> 6) & 112) | 6;
                ComposerKt.sourceInformationMarkerStart($composer, -1760043830, "C224@11444L124:RecordedRun.kt#vwezlt");
                TextKt.Text--4IGK_g("SAMSUNG HEALTH   •   " + RecordedRunKt.clock(run.getStart()) + " – " + RecordedRunKt.clock(run.getEnd()), (Modifier) null, RecordedRunKt.coal, TextUnitKt.getSp(12), (FontStyle) null, FontWeight.Companion.getBlack(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 200064, 0, 131026);
                if (z) {
                    $composer.startReplaceGroup(-1759615225);
                    ComposerKt.sourceInformation($composer, "229@11920L77,230@12026L102");
                    TextKt.Text--4IGK_g(RecordedRunKt.getDistanceLabel(run) + " KM", (Modifier) null, RecordedRunKt.coal, TextUnitKt.getSp(56), (FontStyle) null, (FontWeight) null, RecordedRunKt.headline, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 1576320, 0, 130994);
                    RecordedRunKt.m80MetricsRPmYEkk(CollectionsKt.listOf(new Pair[]{TuplesKt.to("TIME", RecordedRunKt.watch(run.getDuration())), TuplesKt.to("MIN/KM", RecordedRunKt.getPaceText(run)), TuplesKt.to("KCAL", RecordedRunKt.fmt$default(Double.valueOf(run.getKcal()), 0, 1, null))}), RecordedRunKt.coal, $composer, 48);
                    $composer.endReplaceGroup();
                } else {
                    $composer.startReplaceGroup(-1759892799);
                    ComposerKt.sourceInformation($composer, "226@11644L60,227@11737L117");
                    TextKt.Text--4IGK_g(RecordedRunKt.getKind(run), (Modifier) null, RecordedRunKt.coal, TextUnitKt.getSp(32), (FontStyle) null, (FontWeight) null, RecordedRunKt.headline, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 1576320, 0, 130994);
                    Pair[] pairArr = new Pair[3];
                    pairArr[0] = TuplesKt.to("TIME", RecordedRunKt.watch(run.getDuration()));
                    pairArr[1] = TuplesKt.to("KCAL", RecordedRunKt.fmt$default(Double.valueOf(run.getKcal()), 0, 1, null));
                    Integer count = run.getCount();
                    if (count == null || (string = count.toString()) == null) {
                        string = "—";
                    }
                    pairArr[2] = TuplesKt.to("COUNT", string);
                    RecordedRunKt.m80MetricsRPmYEkk(CollectionsKt.listOf(pairArr), RecordedRunKt.coal, $composer, 48);
                    $composer.endReplaceGroup();
                }
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                $composer.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }), 3, (Object) null);
        LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(-1525341862, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$4
            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
                Intrinsics.checkNotNullParameter($this$item, "$this$item");
                ComposerKt.sourceInformation($composer, "C235@12282L341,235@12258L365:RecordedRun.kt#vwezlt");
                if (($changed & 17) == 16 && $composer.getSkipping()) {
                    $composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1525341862, $changed, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:235)");
                }
                long j = RecordedRunKt.berry;
                final Run run = $run;
                final boolean z = $running;
                RecordedRunKt.m81SectioniJQMabo("RHYTHM", j, ComposableLambdaKt.rememberComposableLambda(-623691070, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$4.1
                    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                        invoke((ColumnScope) p1, (Composer) p2, ((Number) p3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(ColumnScope $this$Section, Composer $composer2, int $changed2) {
                        Intrinsics.checkNotNullParameter($this$Section, "$this$Section");
                        ComposerKt.sourceInformation($composer2, "C236@12312L116,237@12469L128:RecordedRun.kt#vwezlt");
                        if (($changed2 & 17) == 16 && $composer2.getSkipping()) {
                            $composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-623691070, $changed2, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:236)");
                        }
                        RecordedRunKt.m80MetricsRPmYEkk(CollectionsKt.listOf(new Pair[]{TuplesKt.to("AVG BPM", RecordedRunKt.fmt$default(run.getMeanHr(), 0, 1, null)), TuplesKt.to("MIN BPM", RecordedRunKt.fmt$default(run.getMinHr(), 0, 1, null)), TuplesKt.to("MAX BPM", RecordedRunKt.fmt$default(run.getMaxHr(), 0, 1, null))}), Color.Companion.getWhite-0d7_KjU(), $composer2, 48);
                        if (z) {
                            RecordedRunKt.m80MetricsRPmYEkk(CollectionsKt.listOf(new Pair[]{TuplesKt.to("AVG SPM", RecordedRunKt.fmt$default(run.getMeanCadence(), 0, 1, null)), TuplesKt.to("MAX SPM", RecordedRunKt.fmt$default(run.getMaxCadence(), 0, 1, null)), TuplesKt.to("VO₂ MAX", RecordedRunKt.fmt(run.getVo2Max(), 1))}), Color.Companion.getWhite-0d7_KjU(), $composer2, 48);
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, $composer, 54), $composer, 438);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }), 3, (Object) null);
        if ($running) {
            LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(-60660876, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$5
                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                    invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
                    Intrinsics.checkNotNullParameter($this$item, "$this$item");
                    ComposerKt.sourceInformation($composer, "C241@12737L467,241@12709L495:RecordedRun.kt#vwezlt");
                    if (($changed & 17) == 16 && $composer.getSkipping()) {
                        $composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-60660876, $changed, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:241)");
                    }
                    long j = RecordedRunKt.sky;
                    final Run run = $run;
                    RecordedRunKt.m81SectioniJQMabo("SPEED & TIME", j, ComposableLambdaKt.rememberComposableLambda(1862130396, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$5.1
                        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                            invoke((ColumnScope) p1, (Composer) p2, ((Number) p3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(ColumnScope $this$Section, Composer $composer2, int $changed2) {
                            Intrinsics.checkNotNullParameter($this$Section, "$this$Section");
                            ComposerKt.sourceInformation($composer2, "C242@12767L169,244@13041L137:RecordedRun.kt#vwezlt");
                            if (($changed2 & 17) == 16 && $composer2.getSkipping()) {
                                $composer2.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1862130396, $changed2, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:242)");
                            }
                            Pair[] pairArr = new Pair[3];
                            Double meanSpeed = run.getMeanSpeed();
                            pairArr[0] = TuplesKt.to("AVG KM/H", RecordedRunKt.fmt(meanSpeed != null ? Double.valueOf(meanSpeed.doubleValue() * 3.6d) : null, 1));
                            Double maxSpeed = run.getMaxSpeed();
                            pairArr[1] = TuplesKt.to("MAX KM/H", RecordedRunKt.fmt(maxSpeed != null ? Double.valueOf(maxSpeed.doubleValue() * 3.6d) : null, 1));
                            String strPaceLabel = ModelKt.paceLabel(run.getMaxSpeed());
                            if (strPaceLabel == null) {
                                strPaceLabel = "—";
                            }
                            pairArr[2] = TuplesKt.to("BEST MIN/KM", strPaceLabel);
                            RecordedRunKt.m80MetricsRPmYEkk(CollectionsKt.listOf(pairArr), Color.Companion.getWhite-0d7_KjU(), $composer2, 48);
                            Duration elapsed = Duration.between(run.getStart(), run.getEnd());
                            Intrinsics.checkNotNull(elapsed);
                            Duration durationMinus = elapsed.minus(run.getDuration());
                            Intrinsics.checkNotNullExpressionValue(durationMinus, "minus(...)");
                            RecordedRunKt.m80MetricsRPmYEkk(CollectionsKt.listOf(new Pair[]{TuplesKt.to("ELAPSED", RecordedRunKt.watch(elapsed)), TuplesKt.to("ACTIVE", RecordedRunKt.watch(run.getDuration())), TuplesKt.to("DIFFERENCE", RecordedRunKt.watch(durationMinus))}), Color.Companion.getWhite-0d7_KjU(), $composer2, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, $composer, 54), $composer, 438);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }), 3, (Object) null);
        }
        if ($running) {
            LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(-954595787, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$6
                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                    invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
                    Intrinsics.checkNotNullParameter($this$item, "$this$item");
                    ComposerKt.sourceInformation($composer, "C248@13321L365,248@13290L396:RecordedRun.kt#vwezlt");
                    if (($changed & 17) == 16 && $composer.getSkipping()) {
                        $composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-954595787, $changed, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:248)");
                    }
                    long j = RecordedRunKt.grape;
                    final Run run = $run;
                    final String str = $routeNote;
                    RecordedRunKt.m81SectioniJQMabo("ROUTE & CLIMB", j, ComposableLambdaKt.rememberComposableLambda(968195485, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$6.1
                        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                            invoke((ColumnScope) p1, (Composer) p2, ((Number) p3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(ColumnScope $this$Section, Composer $composer2, int $changed2) {
                            Intrinsics.checkNotNullParameter($this$Section, "$this$Section");
                            ComposerKt.sourceInformation($composer2, "C249@13351L125:RecordedRun.kt#vwezlt");
                            if (($changed2 & 17) == 16 && $composer2.getSkipping()) {
                                $composer2.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(968195485, $changed2, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:249)");
                            }
                            boolean z = true;
                            RecordedRunKt.m80MetricsRPmYEkk(CollectionsKt.listOf(new Pair[]{TuplesKt.to("GAIN · M", RecordedRunKt.fmt(run.getGain(), 1)), TuplesKt.to("LOSS · M", RecordedRunKt.fmt(run.getLoss(), 1)), TuplesKt.to("HIGH · M", RecordedRunKt.fmt(run.getMaxAltitude(), 1))}), Color.Companion.getWhite-0d7_KjU(), $composer2, 48);
                            List<Fix> route = run.getRoute();
                            if (route != null && !route.isEmpty()) {
                                z = false;
                            }
                            if (z) {
                                $composer2.startReplaceGroup(-1572033283);
                                ComposerKt.sourceInformation($composer2, "251@13596L64");
                                String str2 = str;
                                if (str2 == null) {
                                    str2 = "No GPS route recorded";
                                }
                                TextKt.Text--4IGK_g(str2, (Modifier) null, Color.Companion.getLightGray-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer2, 384, 0, 131066);
                                $composer2.endReplaceGroup();
                            } else {
                                $composer2.startReplaceGroup(-1572035241);
                                ComposerKt.sourceInformation($composer2, "250@13536L26");
                                List<Fix> route2 = run.getRoute();
                                if (route2 == null) {
                                    route2 = CollectionsKt.emptyList();
                                }
                                ChartsKt.Route(route2, $composer2, 0);
                                $composer2.endReplaceGroup();
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, $composer, 54), $composer, 438);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }), 3, (Object) null);
        }
        final List listRecordedPage$lambda$40 = RecordedPage$lambda$40($traces$delegate);
        if (listRecordedPage$lambda$40 == null) {
            listRecordedPage$lambda$40 = CollectionsKt.emptyList();
        }
        $this$LazyColumn.items(listRecordedPage$lambda$40.size(), (Function1) null, new Function1<Integer, Object>() { // from class: explorer.RecordedRunKt$RecordedPage$lambda$43$lambda$42$$inlined$itemsIndexed$default$2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                return invoke(((Number) p1).intValue());
            }

            public final Object invoke(int index) {
                listRecordedPage$lambda$40.get(index);
                return null;
            }
        }, ComposableLambdaKt.composableLambdaInstance(-1091073711, true, new Function4<LazyItemScope, Integer, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$lambda$43$lambda$42$$inlined$itemsIndexed$default$3
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(4);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
                invoke((LazyItemScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(LazyItemScope $this$items, int it, Composer $composer, int $changed) {
                ComposerKt.sourceInformation($composer, "C214@10657L26:LazyDsl.kt#428nma");
                int $dirty = $changed;
                if (($changed & 6) == 0) {
                    $dirty |= $composer.changed($this$items) ? 4 : 2;
                }
                if (($changed & 48) == 0) {
                    $dirty |= $composer.changed(it) ? 32 : 16;
                }
                if (!$composer.shouldExecute(($dirty & 147) != 146, $dirty & 1)) {
                    $composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1091073711, $dirty, -1, "androidx.compose.foundation.lazy.itemsIndexed.<anonymous> (LazyDsl.kt:214)");
                }
                Trace trace = (Trace) listRecordedPage$lambda$40.get(it);
                $composer.startReplaceGroup(-733299773);
                ComposerKt.sourceInformation($composer, "C*254@13773L15:RecordedRun.kt#vwezlt");
                RecordedRunKt.Plot(trace, $run, $composer, ((($dirty & 14) | ($dirty & 112)) >> 6) & 14);
                $composer.endReplaceGroup();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }));
        LazyListScope.item$default($this$LazyColumn, (Object) null, (Object) null, ComposableLambdaKt.composableLambdaInstance(1875690523, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: explorer.RecordedRunKt$RecordedPage$1$1$8
            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                invoke((LazyItemScope) p1, (Composer) p2, ((Number) p3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(LazyItemScope $this$item, Composer $composer, int $changed) {
                String str;
                Intrinsics.checkNotNullParameter($this$item, "$this$item");
                ComposerKt.sourceInformation($composer, "C256@13842L336:RecordedRun.kt#vwezlt");
                if (($changed & 17) == 16 && $composer.getSkipping()) {
                    $composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1875690523, $changed, -1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:256)");
                }
                if (RecordedRunKt.RecordedPage$lambda$40($traces$delegate) == null) {
                    str = "Preparing charts…";
                } else {
                    List listRecordedPage$lambda$402 = RecordedRunKt.RecordedPage$lambda$40($traces$delegate);
                    str = listRecordedPage$lambda$402 == null || listRecordedPage$lambda$402.isEmpty() ? "No timestamped measurements available." : "Gaps over 5 seconds break the line. Faster pace appears higher.";
                }
                TextKt.Text--4IGK_g(str, (Modifier) null, Color.Companion.getLightGray-0d7_KjU(), TextUnitKt.getSp(12), (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 3456, 0, 131058);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }), 3, (Object) null);
        return Unit.INSTANCE;
    }
}
