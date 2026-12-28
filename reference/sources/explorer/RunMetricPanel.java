package explorer;

import androidx.compose.ui.graphics.Color;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u001a\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B]\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0018\u0010\b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\n0\t\u0012\u0010\b\u0002\u0010\u000b\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\f0\t\u0012\b\b\u0002\u0010\r\u001a\u00020\u0003¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u001c\u001a\u00020\u0005HÆ\u0003¢\u0006\u0004\b\u001d\u0010\u0013J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\u001b\u0010 \u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\n0\tHÆ\u0003J\u0011\u0010!\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\f0\tHÆ\u0003J\t\u0010\"\u001a\u00020\u0003HÆ\u0003Jp\u0010#\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\u001a\b\u0002\u0010\b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\n0\t2\u0010\b\u0002\u0010\u000b\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\f0\t2\b\b\u0002\u0010\r\u001a\u00020\u0003HÆ\u0001¢\u0006\u0004\b$\u0010%J\u0013\u0010&\u001a\u00020'2\b\u0010(\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010)\u001a\u00020*HÖ\u0001J\t\u0010+\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0013\u0010\u0004\u001a\u00020\u0005¢\u0006\n\n\u0002\u0010\u0014\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0011R#\u0010\b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\n0\t¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0019\u0010\u000b\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\f0\t¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0018R\u0011\u0010\r\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0011"}, d2 = {"Lexplorer/RunMetricPanel;", "", "title", "", "tint", "Landroidx/compose/ui/graphics/Color;", "value", "caption", "facts", "", "Lkotlin/Pair;", "bars", "", "chart", "<init>", "(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/internal/DefaultConstructorMarker;)V", "getTitle", "()Ljava/lang/String;", "getTint-0d7_KjU", "()J", "J", "getValue", "getCaption", "getFacts", "()Ljava/util/List;", "getBars", "getChart", "component1", "component2", "component2-0d7_KjU", "component3", "component4", "component5", "component6", "component7", "copy", "copy-sW7UJKQ", "(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)Lexplorer/RunMetricPanel;", "equals", "", "other", "hashCode", "", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class RunMetricPanel {
    private final List<Double> bars;
    private final String caption;
    private final String chart;
    private final List<Pair<String, String>> facts;
    private final long tint;
    private final String title;
    private final String value;

    public /* synthetic */ RunMetricPanel(String str, long j, String str2, String str3, List list, List list2, String str4, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, j, str2, str3, list, list2, str4);
    }

    /* renamed from: component1, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* renamed from: component2-0d7_KjU, reason: not valid java name and from getter */
    public final long getTint() {
        return this.tint;
    }

    /* renamed from: component3, reason: from getter */
    public final String getValue() {
        return this.value;
    }

    /* renamed from: component4, reason: from getter */
    public final String getCaption() {
        return this.caption;
    }

    public final List<Pair<String, String>> component5() {
        return this.facts;
    }

    public final List<Double> component6() {
        return this.bars;
    }

    /* renamed from: component7, reason: from getter */
    public final String getChart() {
        return this.chart;
    }

    /* renamed from: copy-sW7UJKQ, reason: not valid java name */
    public final RunMetricPanel m88copysW7UJKQ(String title, long tint, String value, String caption, List<Pair<String, String>> facts, List<Double> bars, String chart) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(value, "value");
        Intrinsics.checkNotNullParameter(caption, "caption");
        Intrinsics.checkNotNullParameter(facts, "facts");
        Intrinsics.checkNotNullParameter(bars, "bars");
        Intrinsics.checkNotNullParameter(chart, "chart");
        return new RunMetricPanel(title, tint, value, caption, facts, bars, chart, null);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof RunMetricPanel)) {
            return false;
        }
        RunMetricPanel runMetricPanel = (RunMetricPanel) other;
        return Intrinsics.areEqual(this.title, runMetricPanel.title) && Color.equals-impl0(this.tint, runMetricPanel.tint) && Intrinsics.areEqual(this.value, runMetricPanel.value) && Intrinsics.areEqual(this.caption, runMetricPanel.caption) && Intrinsics.areEqual(this.facts, runMetricPanel.facts) && Intrinsics.areEqual(this.bars, runMetricPanel.bars) && Intrinsics.areEqual(this.chart, runMetricPanel.chart);
    }

    public int hashCode() {
        return (((((((((((this.title.hashCode() * 31) + Color.hashCode-impl(this.tint)) * 31) + this.value.hashCode()) * 31) + this.caption.hashCode()) * 31) + this.facts.hashCode()) * 31) + this.bars.hashCode()) * 31) + this.chart.hashCode();
    }

    public String toString() {
        return "RunMetricPanel(title=" + this.title + ", tint=" + ((Object) Color.toString-impl(this.tint)) + ", value=" + this.value + ", caption=" + this.caption + ", facts=" + this.facts + ", bars=" + this.bars + ", chart=" + this.chart + ')';
    }

    private RunMetricPanel(String title, long tint, String value, String caption, List<Pair<String, String>> list, List<Double> list2, String chart) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(value, "value");
        Intrinsics.checkNotNullParameter(caption, "caption");
        Intrinsics.checkNotNullParameter(list, "facts");
        Intrinsics.checkNotNullParameter(list2, "bars");
        Intrinsics.checkNotNullParameter(chart, "chart");
        this.title = title;
        this.tint = tint;
        this.value = value;
        this.caption = caption;
        this.facts = list;
        this.bars = list2;
        this.chart = chart;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ RunMetricPanel(String str, long j, String str2, String str3, List list, List list2, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        List listEmptyList;
        String str5;
        if ((i & 32) == 0) {
            listEmptyList = list2;
        } else {
            listEmptyList = CollectionsKt.emptyList();
        }
        if ((i & 64) == 0) {
            str5 = str4;
        } else {
            str5 = "Monthly km · latest right";
        }
        this(str, j, str2, str3, list, listEmptyList, str5, null);
    }

    public final String getCaption() {
        return this.caption;
    }

    /* renamed from: getTint-0d7_KjU, reason: not valid java name */
    public final long m89getTint0d7_KjU() {
        return this.tint;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getValue() {
        return this.value;
    }

    public final List<Double> getBars() {
        return this.bars;
    }

    public final String getChart() {
        return this.chart;
    }

    public final List<Pair<String, String>> getFacts() {
        return this.facts;
    }
}
