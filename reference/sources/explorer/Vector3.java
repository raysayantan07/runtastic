package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: Runner.kt */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0018\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\u0011\u0010\f\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u0000H\u0086\u0002J\u0011\u0010\u000e\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u0000H\u0086\u0002J\u0011\u0010\u000f\u001a\u00020\u00002\u0006\u0010\u0010\u001a\u00020\u0003H\u0086\u0002J\u000e\u0010\u0011\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u0000J\u000e\u0010\u0012\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u0000J\u0006\u0010\u0013\u001a\u00020\u0003J\u0006\u0010\u0014\u001a\u00020\u0000J\u0016\u0010\u0015\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J'\u0010\u001a\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u001fHÖ\u0001J\t\u0010 \u001a\u00020!HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\""}, d2 = {"Lexplorer/Vector3;", "", "x", "", "y", "z", "<init>", "(DDD)V", "getX", "()D", "getY", "getZ", "plus", "b", "minus", "times", "k", "dot", "cross", "length", "unit", "mix", "t", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Vector3 {
    private final double x;
    private final double y;
    private final double z;

    public static /* synthetic */ Vector3 copy$default(Vector3 vector3, double d, double d2, double d3, int i, Object obj) {
        if ((i & 1) != 0) {
            d = vector3.x;
        }
        double d4 = d;
        if ((i & 2) != 0) {
            d2 = vector3.y;
        }
        double d5 = d2;
        if ((i & 4) != 0) {
            d3 = vector3.z;
        }
        return vector3.copy(d4, d5, d3);
    }

    /* renamed from: component1, reason: from getter */
    public final double getX() {
        return this.x;
    }

    /* renamed from: component2, reason: from getter */
    public final double getY() {
        return this.y;
    }

    /* renamed from: component3, reason: from getter */
    public final double getZ() {
        return this.z;
    }

    public final Vector3 copy(double x, double y, double z) {
        return new Vector3(x, y, z);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Vector3)) {
            return false;
        }
        Vector3 vector3 = (Vector3) other;
        return Double.compare(this.x, vector3.x) == 0 && Double.compare(this.y, vector3.y) == 0 && Double.compare(this.z, vector3.z) == 0;
    }

    public int hashCode() {
        return (((Double.hashCode(this.x) * 31) + Double.hashCode(this.y)) * 31) + Double.hashCode(this.z);
    }

    public String toString() {
        return "Vector3(x=" + this.x + ", y=" + this.y + ", z=" + this.z + ")";
    }

    public Vector3(double x, double y, double z) {
        this.x = x;
        this.y = y;
        this.z = z;
    }

    public final double getX() {
        return this.x;
    }

    public final double getY() {
        return this.y;
    }

    public final double getZ() {
        return this.z;
    }

    public final Vector3 plus(Vector3 b) {
        Intrinsics.checkNotNullParameter(b, "b");
        return new Vector3(this.x + b.x, this.y + b.y, this.z + b.z);
    }

    public final Vector3 minus(Vector3 b) {
        Intrinsics.checkNotNullParameter(b, "b");
        return new Vector3(this.x - b.x, this.y - b.y, this.z - b.z);
    }

    public final Vector3 times(double k) {
        return new Vector3(this.x * k, this.y * k, this.z * k);
    }

    public final double dot(Vector3 b) {
        Intrinsics.checkNotNullParameter(b, "b");
        return (this.x * b.x) + (this.y * b.y) + (this.z * b.z);
    }

    public final Vector3 cross(Vector3 b) {
        Intrinsics.checkNotNullParameter(b, "b");
        return new Vector3((this.y * b.z) - (this.z * b.y), (this.z * b.x) - (this.x * b.z), (this.x * b.y) - (this.y * b.x));
    }

    public final double length() {
        return Math.sqrt(dot(this));
    }

    public final Vector3 unit() {
        return times(1 / RangesKt.coerceAtLeast(length(), 1.0E-9d));
    }

    public final Vector3 mix(Vector3 b, double t) {
        Intrinsics.checkNotNullParameter(b, "b");
        return plus(b.minus(this).times(t));
    }
}
