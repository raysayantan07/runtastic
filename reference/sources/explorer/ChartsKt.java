package explorer;

import androidx.compose.foundation.CanvasKt;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.AndroidPath_androidKt;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.PathEffect;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.drawscope.DrawStyle;
import androidx.compose.ui.graphics.drawscope.Stroke;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Dp;
import java.time.Duration;
import java.time.Instant;
import java.time.ZoneId;
import java.time.temporal.Temporal;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* compiled from: Charts.kt */
@Metadata(d1 = {"\u0000$\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u001b\u0010\u0000\u001a\u00020\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003H\u0007¢\u0006\u0002\u0010\u0005\u001a\u0015\u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0007\u001a\u00020\bH\u0007¢\u0006\u0002\u0010\t\u001a\u0015\u0010\n\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\fH\u0007¢\u0006\u0002\u0010\r¨\u0006\u000e"}, d2 = {"Route", "", "fixes", "", "Lexplorer/Fix;", "(Ljava/util/List;Landroidx/compose/runtime/Composer;I)V", "Graphs", "run", "Lexplorer/Run;", "(Lexplorer/Run;Landroidx/compose/runtime/Composer;I)V", "Timeline", "s", "Lexplorer/Sleep;", "(Lexplorer/Sleep;Landroidx/compose/runtime/Composer;I)V", "app_debug"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class ChartsKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Graphs$lambda$26(Run run, int i, Composer composer, int i2) {
        Graphs(run, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Route$lambda$12(List list, int i, Composer composer, int i2) {
        Route(list, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Route$lambda$4(List list, int i, Composer composer, int i2) {
        Route(list, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Timeline$lambda$27(Sleep sleep, int i, Composer composer, int i2) {
        Timeline(sleep, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Timeline$lambda$33(Sleep sleep, int i, Composer composer, int i2) {
        Timeline(sleep, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    public static final void Route(final List<Fix> list, Composer $composer, final int $changed) {
        int $dirty;
        Iterable iterableEmptyList;
        Intrinsics.checkNotNullParameter(list, "fixes");
        Composer $composer2 = $composer.startRestartGroup(467200883);
        ComposerKt.sourceInformation($composer2, "C(Route)17@485L502,34@1140L717,34@1093L764:Charts.kt#vwezlt");
        int $dirty2 = $changed;
        if (($changed & 6) == 0) {
            $dirty2 |= $composer2.changedInstance(list) ? 4 : 2;
        }
        if (($dirty2 & 3) == 2 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(467200883, $dirty2, -1, "explorer.Route (Charts.kt:15)");
            }
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):Charts.kt#9igjgp");
            boolean zChanged = $composer2.changed(list);
            int i = 0;
            Object objRememberedValue = $composer2.rememberedValue();
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                Collection arrayList = new ArrayList();
                for (Object obj : list) {
                    if (((Fix) obj).valid()) {
                        arrayList.add(obj);
                    }
                }
                List listSortedWith = CollectionsKt.sortedWith((List) arrayList, new Comparator() { // from class: explorer.ChartsKt$Route$lambda$3$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(((Fix) t).getTime(), ((Fix) t2).getTime());
                    }
                });
                if (((Fix) CollectionsKt.firstOrNull(listSortedWith)) == null) {
                    iterableEmptyList = CollectionsKt.emptyList();
                    $dirty = $dirty2;
                } else {
                    List<Fix> list2 = listSortedWith;
                    Collection arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                    for (Fix fix : list2) {
                        arrayList2.add(Offset.box-impl(Offset.constructor-impl((Float.floatToRawIntBits((float) (Math.cos(Math.toRadians(r12.getLat())) * ((((fix.getLon() - r12.getLon()) + 540) % 360) - 180))) << 32) | (Float.floatToRawIntBits((float) (r12.getLat() - fix.getLat())) & 4294967295L))));
                        $dirty2 = $dirty2;
                        i = i;
                        objRememberedValue = objRememberedValue;
                    }
                    $dirty = $dirty2;
                    iterableEmptyList = (List) arrayList2;
                }
                $composer2.updateRememberedValue(iterableEmptyList);
                objRememberedValue = iterableEmptyList;
            } else {
                $dirty = $dirty2;
            }
            final List points = (List) objRememberedValue;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(-1991499053);
            ComposerKt.sourceInformation($composer2, "31@1024L43");
            if (points.isEmpty()) {
                TextKt.Text--4IGK_g("No valid coordinates", (Modifier) null, MainActivityKt.getMuted(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer2, 390, 0, 131066);
                $composer2.endReplaceGroup();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.ChartsKt$$ExternalSyntheticLambda3
                        public final Object invoke(Object obj2, Object obj3) {
                            return ChartsKt.Route$lambda$4(list, $changed, (Composer) obj2, ((Integer) obj3).intValue());
                        }
                    });
                    return;
                }
                return;
            }
            $composer2.endReplaceGroup();
            Modifier modifier = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(230));
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):Charts.kt#9igjgp");
            boolean zChangedInstance = $composer2.changedInstance(points);
            Object objRememberedValue2 = $composer2.rememberedValue();
            if (zChangedInstance || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object obj2 = new Function1() { // from class: explorer.ChartsKt$$ExternalSyntheticLambda4
                    public final Object invoke(Object obj3) {
                        return ChartsKt.Route$lambda$11$lambda$10(points, (DrawScope) obj3);
                    }
                };
                $composer2.updateRememberedValue(obj2);
                objRememberedValue2 = obj2;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifier, (Function1) objRememberedValue2, $composer2, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup2 = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup2 != null) {
            scopeUpdateScopeEndRestartGroup2.updateScope(new Function2() { // from class: explorer.ChartsKt$$ExternalSyntheticLambda5
                public final Object invoke(Object obj3, Object obj4) {
                    return ChartsKt.Route$lambda$12(list, $changed, (Composer) obj3, ((Integer) obj4).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Route$lambda$11$lambda$10(List $points, DrawScope $this$Canvas) {
        float left;
        DrawScope drawScope = $this$Canvas;
        Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
        Iterator it = $points.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        int i = 32;
        float left2 = Float.intBitsToFloat((int) (((Offset) it.next()).unbox-impl() >> 32));
        while (it.hasNext()) {
            left2 = Math.min(left2, Float.intBitsToFloat((int) (((Offset) it.next()).unbox-impl() >> 32)));
        }
        Iterator it2 = $points.iterator();
        if (!it2.hasNext()) {
            throw new NoSuchElementException();
        }
        long j = 4294967295L;
        float top = Float.intBitsToFloat((int) (((Offset) it2.next()).unbox-impl() & 4294967295L));
        while (it2.hasNext()) {
            long j2 = j;
            top = Math.min(top, Float.intBitsToFloat((int) (((Offset) it2.next()).unbox-impl() & j2)));
            j = j2;
        }
        long j3 = j;
        Iterator it3 = $points.iterator();
        if (!it3.hasNext()) {
            throw new NoSuchElementException();
        }
        float fIntBitsToFloat = Float.intBitsToFloat((int) (((Offset) it3.next()).unbox-impl() >> 32));
        while (it3.hasNext()) {
            fIntBitsToFloat = Math.max(fIntBitsToFloat, Float.intBitsToFloat((int) (((Offset) it3.next()).unbox-impl() >> 32)));
        }
        float w = fIntBitsToFloat - left2;
        Iterator it4 = $points.iterator();
        if (!it4.hasNext()) {
            throw new NoSuchElementException();
        }
        float fIntBitsToFloat2 = Float.intBitsToFloat((int) (((Offset) it4.next()).unbox-impl() & j3));
        while (it4.hasNext()) {
            fIntBitsToFloat2 = Math.max(fIntBitsToFloat2, Float.intBitsToFloat((int) (((Offset) it4.next()).unbox-impl() & j3)));
            i = i;
        }
        int i2 = i;
        float h = fIntBitsToFloat2 - top;
        float f = i2;
        float scale = Math.min((Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() >> i2)) - f) / Math.max(w, 1.0E-8f), (Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() & j3)) - f) / Math.max(h, 1.0E-8f));
        Path path = AndroidPath_androidKt.Path();
        int i3 = 0;
        for (Object obj : $points) {
            int i4 = i3 + 1;
            if (i3 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            int i5 = i3;
            long jRoute$lambda$11$lambda$10$project = Route$lambda$11$lambda$10$project(drawScope, left2, w, top, h, scale, ((Offset) obj).unbox-impl());
            float left3 = left2;
            float w2 = w;
            float top2 = top;
            float h2 = h;
            float scale2 = scale;
            if (i5 == 0) {
                left = left3;
                path.moveTo(Float.intBitsToFloat((int) (jRoute$lambda$11$lambda$10$project >> 32)), Float.intBitsToFloat((int) (jRoute$lambda$11$lambda$10$project & j3)));
            } else {
                left = left3;
                path.lineTo(Float.intBitsToFloat((int) (jRoute$lambda$11$lambda$10$project >> 32)), Float.intBitsToFloat((int) (jRoute$lambda$11$lambda$10$project & j3)));
            }
            drawScope = $this$Canvas;
            i3 = i4;
            left2 = left;
            top = top2;
            w = w2;
            h = h2;
            scale = scale2;
        }
        float left4 = left2;
        float w3 = w;
        float top3 = top;
        float h3 = h;
        float scale3 = scale;
        DrawScope.drawPath-LG529CI$default($this$Canvas, path, MainActivityKt.getBlue(), 0.0f, new Stroke(4.0f, 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 52, (Object) null);
        DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, Color.Companion.getGreen-0d7_KjU(), 12.0f, Route$lambda$11$lambda$10$project($this$Canvas, left4, w3, top3, h3, scale3, ((Offset) CollectionsKt.first($points)).unbox-impl()), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
        DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, Color.Companion.getRed-0d7_KjU(), 8.0f, Route$lambda$11$lambda$10$project($this$Canvas, left4, w3, top3, h3, scale3, ((Offset) CollectionsKt.last($points)).unbox-impl()), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
        return Unit.INSTANCE;
    }

    private static final long Route$lambda$11$lambda$10$project(DrawScope $this_Canvas, float left, float w, float top, float h, float scale, long p) {
        long j = $this_Canvas.getCenter-F1C5BW0();
        float f = 2;
        float fIntBitsToFloat = (Float.intBitsToFloat((int) (p >> 32)) - left) - (w / f);
        float fIntBitsToFloat2 = (Float.intBitsToFloat((int) (p & 4294967295L)) - top) - (h / f);
        return Offset.plus-MK-Hz9U(j, Offset.times-tuRUvjQ(Offset.constructor-impl((Float.floatToRawIntBits(fIntBitsToFloat) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat2) & 4294967295L)), scale));
    }

    public static final void Graphs(final Run run, Composer $composer, final int $changed) {
        Iterable iterable;
        int i;
        int i2;
        Iterable iterable2;
        int i3;
        Double dValueOf;
        Composer $composer2;
        String str;
        int i4;
        ZoneId zoneId;
        Composer $composer3;
        Intrinsics.checkNotNullParameter(run, "run");
        Composer $composer4 = $composer.startRestartGroup(119507304);
        ComposerKt.sourceInformation($composer4, "C(Graphs)55@1921L800,*74@2782L52:Charts.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer4.changedInstance(run) ? 4 : 2;
        }
        if (($dirty & 3) == 2 && $composer4.getSkipping()) {
            $composer4.skipToGroupEnd();
            $composer2 = $composer4;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(119507304, $dirty, -1, "explorer.Graphs (Charts.kt:53)");
            }
            $composer4.startReplaceGroup(5004770);
            String str2 = "CC(remember):Charts.kt#9igjgp";
            ComposerKt.sourceInformation($composer4, "CC(remember):Charts.kt#9igjgp");
            boolean zChanged = $composer4.changed(run);
            int i5 = 0;
            Object objRememberedValue = $composer4.rememberedValue();
            int i6 = 0;
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                Iterable log = run.getLog();
                if (log == null) {
                    log = CollectionsKt.emptyList();
                }
                Iterable iterableSortedWith = CollectionsKt.sortedWith(log, new Comparator() { // from class: explorer.ChartsKt$Graphs$lambda$19$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(((Sample) t).getTime(), ((Sample) t2).getTime());
                    }
                });
                Iterable iterable3 = iterableSortedWith;
                int i7 = 2;
                int i8 = 1;
                Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable3, 10));
                Iterator it = iterable3.iterator();
                while (it.hasNext()) {
                    arrayList.add(((Sample) it.next()).values());
                }
                List list = (List) arrayList;
                Iterable iterableListOf = CollectionsKt.listOf(new String[]{"Heart rate · bpm", "Pace · min/km", "Cadence · /min", "Power · W"});
                Collection arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableListOf, 10));
                Iterable iterable4 = iterableListOf;
                int i9 = 0;
                int i10 = 0;
                for (Object obj : iterable4) {
                    int i11 = i10 + 1;
                    if (i10 < 0) {
                        CollectionsKt.throwIndexOverflow();
                    }
                    Iterable iterable5 = iterable4;
                    String str3 = (String) obj;
                    int i12 = i9;
                    Iterable iterable6 = iterableSortedWith;
                    boolean z = zChanged;
                    int i13 = i5;
                    Object obj2 = objRememberedValue;
                    Collection arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable6, 10));
                    Iterable iterable7 = iterable6;
                    int i14 = 0;
                    int i15 = 0;
                    for (Object obj3 : iterable7) {
                        int i16 = i15 + 1;
                        if (i15 < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        Iterable iterable8 = iterable6;
                        Instant time = ((Sample) obj3).getTime();
                        switch (i10) {
                            case 1:
                                iterable = iterable7;
                                i = i14;
                                i2 = i6;
                                Double dPace = ModelKt.pace((Double) ((List) list.get(i15)).get(i7));
                                if (dPace != null) {
                                    iterable2 = iterableListOf;
                                    dValueOf = Double.valueOf(dPace.doubleValue() / 60);
                                    i3 = i10;
                                    break;
                                } else {
                                    iterable2 = iterableListOf;
                                    i3 = i10;
                                    dValueOf = null;
                                    break;
                                }
                            case 2:
                                iterable = iterable7;
                                i = i14;
                                i2 = i6;
                                dValueOf = (Double) ((List) list.get(i15)).get(i8);
                                iterable2 = iterableListOf;
                                i3 = i10;
                                break;
                            default:
                                iterable = iterable7;
                                i = i14;
                                i2 = i6;
                                iterable2 = iterableListOf;
                                i3 = i10;
                                dValueOf = (Double) ((List) list.get(i15)).get(i3);
                                break;
                        }
                        arrayList3.add(TuplesKt.to(time, dValueOf));
                        i10 = i3;
                        iterableListOf = iterable2;
                        i15 = i16;
                        iterable6 = iterable8;
                        iterable7 = iterable;
                        i14 = i;
                        i6 = i2;
                        i7 = 2;
                        i8 = 1;
                    }
                    arrayList2.add(TuplesKt.to(str3, (List) arrayList3));
                    i10 = i11;
                    iterable4 = iterable5;
                    i9 = i12;
                    zChanged = z;
                    i5 = i13;
                    objRememberedValue = obj2;
                    i6 = i6;
                    i7 = 2;
                    i8 = 1;
                }
                Collection collection = (List) arrayList2;
                Iterable route = run.getRoute();
                if (route == null) {
                    route = CollectionsKt.emptyList();
                }
                Iterable<Fix> iterableSortedWith2 = CollectionsKt.sortedWith(route, new Comparator() { // from class: explorer.ChartsKt$Graphs$lambda$19$$inlined$sortedBy$2
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(((Fix) t).getTime(), ((Fix) t2).getTime());
                    }
                });
                Collection arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableSortedWith2, 10));
                for (Fix fix : iterableSortedWith2) {
                    arrayList4.add(TuplesKt.to(fix.getTime(), fix.getAltitudeM()));
                    iterableSortedWith2 = iterableSortedWith2;
                    list = list;
                }
                Object objPlus = CollectionsKt.plus(collection, TuplesKt.to("Elevation · m", (List) arrayList4));
                $composer4.updateRememberedValue(objPlus);
                objRememberedValue = objPlus;
            }
            Iterable<Pair> series = (List) objRememberedValue;
            $composer4.endReplaceGroup();
            for (Pair pair : series) {
                String str4 = (String) pair.component1();
                final List list2 = (List) pair.component2();
                $composer4.startReplaceGroup(5004770);
                ComposerKt.sourceInformation($composer4, str2);
                boolean zChanged2 = $composer4.changed(list2);
                Composer composer = $composer4;
                Object objRememberedValue2 = composer.rememberedValue();
                if (zChanged2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                    Collection arrayList5 = new ArrayList();
                    Iterator it2 = list2.iterator();
                    while (it2.hasNext()) {
                        Double d = (Double) ((Pair) it2.next()).getSecond();
                        if (d != null) {
                            arrayList5.add(d);
                        }
                    }
                    Object obj4 = (List) arrayList5;
                    composer.updateRememberedValue(obj4);
                    objRememberedValue2 = obj4;
                }
                List list3 = (List) objRememberedValue2;
                $composer4.endReplaceGroup();
                if (list3.isEmpty()) {
                    $composer4.startReplaceGroup(-461429);
                    ComposerKt.sourceInformation($composer4, "75@2864L42");
                    $composer3 = $composer4;
                    TextKt.Text--4IGK_g(str4 + " · no samples", (Modifier) null, MainActivityKt.getMuted(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer3, 384, 0, 131066);
                    $composer3.endReplaceGroup();
                    str = str2;
                } else {
                    Composer $composer5 = $composer4;
                    $composer5.startReplaceGroup(-14198494);
                    ComposerKt.sourceInformation($composer5, "80@3088L55,81@3203L1175,81@3156L1222,105@4391L182");
                    final double dMinOrThrow = CollectionsKt.minOrThrow(list3);
                    final double dMaxOrThrow = CollectionsKt.maxOrThrow(list3);
                    TextKt.Text--4IGK_g(str4 + "  " + Graphs$lambda$25$axis(str4, dMinOrThrow) + " – " + Graphs$lambda$25$axis(str4, dMaxOrThrow), (Modifier) null, MainActivityKt.getBlue(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer5, 384, 0, 131066);
                    Modifier modifier = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(126));
                    $composer5.startReplaceGroup(-1224400529);
                    ComposerKt.sourceInformation($composer5, str2);
                    boolean zChangedInstance = $composer5.changedInstance(run) | $composer5.changedInstance(list2) | $composer5.changed(dMaxOrThrow) | $composer5.changed(dMinOrThrow);
                    Object objRememberedValue3 = $composer5.rememberedValue();
                    if (zChangedInstance || objRememberedValue3 == Composer.Companion.getEmpty()) {
                        str = str2;
                        i4 = 1;
                        zoneId = null;
                        objRememberedValue3 = new Function1() { // from class: explorer.ChartsKt$$ExternalSyntheticLambda6
                            public final Object invoke(Object obj5) {
                                return ChartsKt.Graphs$lambda$25$lambda$24$lambda$23(run, list2, dMaxOrThrow, dMinOrThrow, (DrawScope) obj5);
                            }
                        };
                        $composer5.updateRememberedValue(objRememberedValue3);
                    } else {
                        str = str2;
                        zoneId = null;
                        i4 = 1;
                    }
                    $composer5.endReplaceGroup();
                    CanvasKt.Canvas(modifier, (Function1) objRememberedValue3, $composer5, 6);
                    String strLocal$default = ModelKt.local$default(run.getStart(), zoneId, i4, zoneId);
                    Intrinsics.checkNotNullExpressionValue(strLocal$default, "local$default(...)");
                    String strSubstring = strLocal$default.substring(11, 19);
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                    String strLocal$default2 = ModelKt.local$default(run.getEnd(), zoneId, i4, zoneId);
                    Intrinsics.checkNotNullExpressionValue(strLocal$default2, "local$default(...)");
                    String strSubstring2 = strLocal$default2.substring(11, 19);
                    Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                    $composer3 = $composer5;
                    TextKt.Text--4IGK_g(strSubstring + "  →  " + strSubstring2, (Modifier) null, MainActivityKt.getMuted(), 0L, (FontStyle) null, (FontWeight) null, MainActivityKt.getMono(), 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer3, 1573248, 0, 131002);
                    $composer3.endReplaceGroup();
                }
                $composer4 = $composer3;
                str2 = str;
            }
            $composer2 = $composer4;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.ChartsKt$$ExternalSyntheticLambda7
                public final Object invoke(Object obj5, Object obj6) {
                    return ChartsKt.Graphs$lambda$26(run, $changed, (Composer) obj5, ((Integer) obj6).intValue());
                }
            });
        }
    }

    private static final String Graphs$lambda$25$axis(String label, double v) {
        return StringsKt.startsWith$default(label, "Pace", false, 2, (Object) null) ? ModelKt.paceMinutes(v) : ModelKt.f(v);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Graphs$lambda$25$lambda$24$lambda$23(Run $run, List $points, double $hi, double $lo, DrawScope $this$Canvas) {
        long span;
        Object obj;
        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
        long span2 = RangesKt.coerceAtLeast(Duration.between($run.getStart(), $run.getEnd()).toMillis(), 1L);
        Path path = AndroidPath_androidKt.Path();
        Object last = null;
        long span3 = MainActivityKt.getMuted();
        long span4 = Offset.constructor-impl((Float.floatToRawIntBits(0.0f) << 32) | (Float.floatToRawIntBits(Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() & 4294967295L))) & 4294967295L));
        long span5 = span2;
        DrawScope.drawLine-NGM6Ib0$default($this$Canvas, span3, span4, Offset.constructor-impl((Float.floatToRawIntBits(Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() >> 32))) << 32) | (Float.floatToRawIntBits(Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() & 4294967295L))) & 4294967295L)), 0.0f, 0, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 504, (Object) null);
        Iterator it = $points.iterator();
        while (it.hasNext()) {
            Pair pair = (Pair) it.next();
            Object obj2 = (Instant) pair.component1();
            Double d = (Double) pair.component2();
            if (d == null) {
                obj = null;
                span = span5;
            } else {
                Object last2 = $run.getStart();
                long span6 = span5;
                float millis = (Duration.between((Temporal) last2, (Temporal) obj2).toMillis() / span6) * Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() >> 32));
                float fIntBitsToFloat = ($hi > $lo ? 1 : ($hi == $lo ? 0 : -1)) == 0 ? Float.intBitsToFloat((int) ($this$Canvas.getCenter-F1C5BW0() & 4294967295L)) : (((float) (($hi - d.doubleValue()) / ($hi - $lo))) * (Float.intBitsToFloat((int) ($this$Canvas.getSize-NH-jbRc() & 4294967295L)) - 8)) + 4;
                Object obj3 = last;
                if (obj3 == null || Duration.between((Temporal) obj3, (Temporal) obj2).toMillis() > 5000) {
                    path.moveTo(millis, fIntBitsToFloat);
                    long span7 = MainActivityKt.getBlue();
                    span = span6;
                    DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, span7, 2.5f, Offset.constructor-impl((Float.floatToRawIntBits(millis) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat) & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                } else {
                    path.lineTo(millis, fIntBitsToFloat);
                    span = span6;
                }
                obj = obj2;
            }
            last = obj;
            span5 = span;
        }
        DrawScope.drawPath-LG529CI$default($this$Canvas, path, MainActivityKt.getBlue(), 0.0f, new Stroke(3.0f, 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 52, (Object) null);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:54:0x0264 A[LOOP:0: B:52:0x025e->B:54:0x0264, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:57:0x02cc  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void Timeline(final explorer.Sleep r58, androidx.compose.runtime.Composer r59, final int r60) {
        /*
            Method dump skipped, instructions count: 764
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.ChartsKt.Timeline(explorer.Sleep, androidx.compose.runtime.Composer, int):void");
    }

    private static final float Timeline$lambda$30$lambda$29$x(Sleep $s, long duration, DrawScope $this_Canvas, Instant time) {
        return RangesKt.coerceIn(Duration.between($s.getStart(), time).toMillis() / duration, 0.0f, 1.0f) * Float.intBitsToFloat((int) ($this_Canvas.getSize-NH-jbRc() >> 32));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Timeline$lambda$30$lambda$29(Sleep $s, Map $colors, long $duration, DrawScope $this$Canvas) {
        Sleep sleep = $s;
        long j = $duration;
        DrawScope drawScope = $this$Canvas;
        Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
        Iterable<Stage> stages = sleep.getStages();
        if (stages == null) {
            stages = CollectionsKt.emptyList();
        }
        for (Stage stage : stages) {
            Color color = (Color) $colors.get(stage.getType());
            long j2 = color != null ? color.unbox-impl() : MainActivityKt.getMuted();
            long j3 = Offset.constructor-impl((Float.floatToRawIntBits(Timeline$lambda$30$lambda$29$x(sleep, j, drawScope, stage.getStart())) << 32) | (Float.floatToRawIntBits(0.0f) & 4294967295L));
            float fMax = Math.max(0.0f, Timeline$lambda$30$lambda$29$x(sleep, j, drawScope, stage.getEnd()) - Timeline$lambda$30$lambda$29$x(sleep, j, drawScope, stage.getStart()));
            float fIntBitsToFloat = Float.intBitsToFloat((int) (drawScope.getSize-NH-jbRc() & 4294967295L));
            DrawScope.drawRect-n-J9OG0$default(drawScope, j2, j3, Size.constructor-impl((Float.floatToRawIntBits(fMax) << 32) | (Float.floatToRawIntBits(fIntBitsToFloat) & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
            sleep = $s;
            j = $duration;
            drawScope = $this$Canvas;
        }
        return Unit.INSTANCE;
    }
}
