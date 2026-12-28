package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\b\n\u0002\b\u0014\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0006HÆ\u0003J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0012J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003JD\u0010\u001a\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u001bJ\u0013\u0010\u001c\u001a\u00020\u001d2\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020\bHÖ\u0001J\t\u0010 \u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0013\u001a\u0004\b\u0011\u0010\u0012R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\r¨\u0006!"}, d2 = {"Lexplorer/Query;", "", "name", "", "range", "ms", "", "records", "", "error", "<init>", "(Ljava/lang/String;Ljava/lang/String;JLjava/lang/Integer;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getRange", "getMs", "()J", "getRecords", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getError", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/lang/String;Ljava/lang/String;JLjava/lang/Integer;Ljava/lang/String;)Lexplorer/Query;", "equals", "", "other", "hashCode", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Query {
    private final String error;
    private final long ms;
    private final String name;
    private final String range;
    private final Integer records;

    public static /* synthetic */ Query copy$default(Query query, String str, String str2, long j, Integer num, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = query.name;
        }
        if ((i & 2) != 0) {
            str2 = query.range;
        }
        if ((i & 4) != 0) {
            j = query.ms;
        }
        if ((i & 8) != 0) {
            num = query.records;
        }
        if ((i & 16) != 0) {
            str3 = query.error;
        }
        long j2 = j;
        return query.copy(str, str2, j2, num, str3);
    }

    /* renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* renamed from: component2, reason: from getter */
    public final String getRange() {
        return this.range;
    }

    /* renamed from: component3, reason: from getter */
    public final long getMs() {
        return this.ms;
    }

    /* renamed from: component4, reason: from getter */
    public final Integer getRecords() {
        return this.records;
    }

    /* renamed from: component5, reason: from getter */
    public final String getError() {
        return this.error;
    }

    public final Query copy(String name, String range, long ms, Integer records, String error) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(range, "range");
        return new Query(name, range, ms, records, error);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Query)) {
            return false;
        }
        Query query = (Query) other;
        return Intrinsics.areEqual(this.name, query.name) && Intrinsics.areEqual(this.range, query.range) && this.ms == query.ms && Intrinsics.areEqual(this.records, query.records) && Intrinsics.areEqual(this.error, query.error);
    }

    public int hashCode() {
        return (((((((this.name.hashCode() * 31) + this.range.hashCode()) * 31) + Long.hashCode(this.ms)) * 31) + (this.records == null ? 0 : this.records.hashCode())) * 31) + (this.error != null ? this.error.hashCode() : 0);
    }

    public String toString() {
        return "Query(name=" + this.name + ", range=" + this.range + ", ms=" + this.ms + ", records=" + this.records + ", error=" + this.error + ")";
    }

    public Query(String name, String range, long ms, Integer records, String error) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(range, "range");
        this.name = name;
        this.range = range;
        this.ms = ms;
        this.records = records;
        this.error = error;
    }

    public final String getName() {
        return this.name;
    }

    public final String getRange() {
        return this.range;
    }

    public final long getMs() {
        return this.ms;
    }

    public final Integer getRecords() {
        return this.records;
    }

    public final String getError() {
        return this.error;
    }
}
