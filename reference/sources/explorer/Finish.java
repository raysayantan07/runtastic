package explorer;

import java.io.Serializable;
import java.time.Instant;
import java.util.Arrays;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0013\n\u0002\b)\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u0000 @2\u00020\u0001:\u0001@B\u0095\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\b\u0012\f\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u00030\u000b\u0012\b\u0010\f\u001a\u0004\u0018\u00010\r\u0012\f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00030\u000b\u0012\u0006\u0010\u000f\u001a\u00020\u0010\u0012\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0015\u0010\u0016J\t\u0010*\u001a\u00020\u0003HÆ\u0003J\t\u0010+\u001a\u00020\u0003HÆ\u0003J\t\u0010,\u001a\u00020\u0003HÆ\u0003J\t\u0010-\u001a\u00020\u0003HÆ\u0003J\t\u0010.\u001a\u00020\bHÆ\u0003J\t\u0010/\u001a\u00020\bHÆ\u0003J\u000f\u00100\u001a\b\u0012\u0004\u0012\u00020\u00030\u000bHÆ\u0003J\u000b\u00101\u001a\u0004\u0018\u00010\rHÆ\u0003J\u000f\u00102\u001a\b\u0012\u0004\u0012\u00020\u00030\u000bHÆ\u0003J\t\u00103\u001a\u00020\u0010HÆ\u0003J\u000b\u00104\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00105\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00106\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u00107\u001a\u0004\u0018\u00010\u0003HÆ\u0003J«\u0001\u00108\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\b2\u000e\b\u0002\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u00030\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\u000e\b\u0002\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00030\u000b2\b\b\u0002\u0010\u000f\u001a\u00020\u00102\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u00109\u001a\u00020:2\b\u0010;\u001a\u0004\u0018\u00010<HÖ\u0003J\t\u0010=\u001a\u00020>HÖ\u0001J\t\u0010?\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0018R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0018R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0018R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001dR\u0017\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u00030\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010 R\u0013\u0010\f\u001a\u0004\u0018\u00010\r¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"R\u0017\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00030\u000b¢\u0006\b\n\u0000\u001a\u0004\b#\u0010 R\u0011\u0010\u000f\u001a\u00020\u0010¢\u0006\b\n\u0000\u001a\u0004\b$\u0010%R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\u0018R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b'\u0010\u0018R\u0013\u0010\u0013\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u0018R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\u0018"}, d2 = {"Lexplorer/Finish;", "Ljava/io/Serializable;", "id", "", "name", "bib", "day", "km", "", "seconds", "photos", "", "start", "Ljava/time/Instant;", "details", "route", "", "city", "category", "wave", "startText", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDLjava/util/List;Ljava/time/Instant;Ljava/util/List;[DLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getName", "getBib", "getDay", "getKm", "()D", "getSeconds", "getPhotos", "()Ljava/util/List;", "getStart", "()Ljava/time/Instant;", "getDetails", "getRoute", "()[D", "getCity", "getCategory", "getWave", "getStartText", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "copy", "equals", "", "other", "", "hashCode", "", "toString", "Companion"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class Finish implements Serializable {
    private static final long serialVersionUID = 1;
    private final String bib;
    private final String category;
    private final String city;
    private final String day;
    private final List<String> details;
    private final String id;
    private final double km;
    private final String name;
    private final List<String> photos;
    private final double[] route;
    private final double seconds;
    private final Instant start;
    private final String startText;
    private final String wave;

    /* renamed from: component1, reason: from getter */
    public final String getId() {
        return this.id;
    }

    /* renamed from: component10, reason: from getter */
    public final double[] getRoute() {
        return this.route;
    }

    /* renamed from: component11, reason: from getter */
    public final String getCity() {
        return this.city;
    }

    /* renamed from: component12, reason: from getter */
    public final String getCategory() {
        return this.category;
    }

    /* renamed from: component13, reason: from getter */
    public final String getWave() {
        return this.wave;
    }

    /* renamed from: component14, reason: from getter */
    public final String getStartText() {
        return this.startText;
    }

    /* renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* renamed from: component3, reason: from getter */
    public final String getBib() {
        return this.bib;
    }

    /* renamed from: component4, reason: from getter */
    public final String getDay() {
        return this.day;
    }

    /* renamed from: component5, reason: from getter */
    public final double getKm() {
        return this.km;
    }

    /* renamed from: component6, reason: from getter */
    public final double getSeconds() {
        return this.seconds;
    }

    public final List<String> component7() {
        return this.photos;
    }

    /* renamed from: component8, reason: from getter */
    public final Instant getStart() {
        return this.start;
    }

    public final List<String> component9() {
        return this.details;
    }

    public final Finish copy(String id, String name, String bib, String day, double km, double seconds, List<String> photos, Instant start, List<String> details, double[] route, String city, String category, String wave, String startText) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(bib, "bib");
        Intrinsics.checkNotNullParameter(day, "day");
        Intrinsics.checkNotNullParameter(photos, "photos");
        Intrinsics.checkNotNullParameter(details, "details");
        Intrinsics.checkNotNullParameter(route, "route");
        return new Finish(id, name, bib, day, km, seconds, photos, start, details, route, city, category, wave, startText);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Finish)) {
            return false;
        }
        Finish finish = (Finish) other;
        return Intrinsics.areEqual(this.id, finish.id) && Intrinsics.areEqual(this.name, finish.name) && Intrinsics.areEqual(this.bib, finish.bib) && Intrinsics.areEqual(this.day, finish.day) && Double.compare(this.km, finish.km) == 0 && Double.compare(this.seconds, finish.seconds) == 0 && Intrinsics.areEqual(this.photos, finish.photos) && Intrinsics.areEqual(this.start, finish.start) && Intrinsics.areEqual(this.details, finish.details) && Intrinsics.areEqual(this.route, finish.route) && Intrinsics.areEqual(this.city, finish.city) && Intrinsics.areEqual(this.category, finish.category) && Intrinsics.areEqual(this.wave, finish.wave) && Intrinsics.areEqual(this.startText, finish.startText);
    }

    public int hashCode() {
        return (((((((((((((((((((((((((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + this.bib.hashCode()) * 31) + this.day.hashCode()) * 31) + Double.hashCode(this.km)) * 31) + Double.hashCode(this.seconds)) * 31) + this.photos.hashCode()) * 31) + (this.start == null ? 0 : this.start.hashCode())) * 31) + this.details.hashCode()) * 31) + Arrays.hashCode(this.route)) * 31) + (this.city == null ? 0 : this.city.hashCode())) * 31) + (this.category == null ? 0 : this.category.hashCode())) * 31) + (this.wave == null ? 0 : this.wave.hashCode())) * 31) + (this.startText != null ? this.startText.hashCode() : 0);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("Finish(id=").append(this.id).append(", name=").append(this.name).append(", bib=").append(this.bib).append(", day=").append(this.day).append(", km=").append(this.km).append(", seconds=").append(this.seconds).append(", photos=").append(this.photos).append(", start=").append(this.start).append(", details=").append(this.details).append(", route=").append(Arrays.toString(this.route)).append(", city=").append(this.city).append(", category=");
        sb.append(this.category).append(", wave=").append(this.wave).append(", startText=").append(this.startText).append(')');
        return sb.toString();
    }

    public Finish(String id, String name, String bib, String day, double km, double seconds, List<String> list, Instant start, List<String> list2, double[] route, String city, String category, String wave, String startText) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(bib, "bib");
        Intrinsics.checkNotNullParameter(day, "day");
        Intrinsics.checkNotNullParameter(list, "photos");
        Intrinsics.checkNotNullParameter(list2, "details");
        Intrinsics.checkNotNullParameter(route, "route");
        this.id = id;
        this.name = name;
        this.bib = bib;
        this.day = day;
        this.km = km;
        this.seconds = seconds;
        this.photos = list;
        this.start = start;
        this.details = list2;
        this.route = route;
        this.city = city;
        this.category = category;
        this.wave = wave;
        this.startText = startText;
    }

    public /* synthetic */ Finish(String str, String str2, String str3, String str4, double d, double d2, List list, Instant instant, List list2, double[] dArr, String str5, String str6, String str7, String str8, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, d, d2, list, instant, list2, dArr, (i & 1024) != 0 ? null : str5, (i & 2048) != 0 ? null : str6, (i & 4096) != 0 ? null : str7, (i & 8192) != 0 ? null : str8);
    }

    public final String getBib() {
        return this.bib;
    }

    public final String getDay() {
        return this.day;
    }

    public final String getId() {
        return this.id;
    }

    public final double getKm() {
        return this.km;
    }

    public final String getName() {
        return this.name;
    }

    public final List<String> getDetails() {
        return this.details;
    }

    public final List<String> getPhotos() {
        return this.photos;
    }

    public final double getSeconds() {
        return this.seconds;
    }

    public final Instant getStart() {
        return this.start;
    }

    public final String getCategory() {
        return this.category;
    }

    public final String getCity() {
        return this.city;
    }

    public final double[] getRoute() {
        return this.route;
    }

    public final String getStartText() {
        return this.startText;
    }

    public final String getWave() {
        return this.wave;
    }
}
