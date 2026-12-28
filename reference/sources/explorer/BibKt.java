package explorer;

import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Bib.kt */
@Metadata(d1 = {"\u0000*\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0015\u001a\u001c\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001H\u0000\u001a.\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\b\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0006H\u0000\u001a\u0016\u0010\n\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001H\u0000\u001a(\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u00012\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012H\u0000"}, d2 = {"bibHandles", "", "Lexplorer/BibPoint;", "corners", "bibBox", "l", "", "t", "r", "b", "validBib", "", "p", "detectBib", "w", "", "h", "pixels", ""}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
public final class BibKt {
    public static final List<BibPoint> bibHandles(List<BibPoint> list) {
        Intrinsics.checkNotNullParameter(list, "corners");
        ArrayList arrayList = new ArrayList(8);
        for (int i = 0; i < 8; i++) {
            int i2 = i;
            BibPoint p = list.get(i2 / 2);
            BibPoint q = list.get(((i2 / 2) + 1) % 4);
            if (i2 % 2 != 0) {
                float f = 2;
                p = new BibPoint((p.getX() + q.getX()) / f, (p.getY() + q.getY()) / f);
            }
            arrayList.add(p);
        }
        return arrayList;
    }

    public static final List<BibPoint> bibBox(float l, float t, float r, float b) {
        return bibHandles(CollectionsKt.listOf(new BibPoint[]{new BibPoint(l, t), new BibPoint(r, t), new BibPoint(r, b), new BibPoint(l, b)}));
    }

    private static final float validBib$cross(BibPoint a, BibPoint b, BibPoint c) {
        return ((b.getX() - a.getX()) * (c.getY() - a.getY())) - ((c.getX() - a.getX()) * (b.getY() - a.getY()));
    }

    public static final boolean validBib(List<BibPoint> list) {
        Intrinsics.checkNotNullParameter(list, "p");
        float area = 0.0f;
        int size = list.size();
        for (int i = 0; i < size; i++) {
            BibPoint a = list.get(i);
            BibPoint b = list.get((i + 1) % list.size());
            area += (a.getX() * b.getY()) - (b.getX() * a.getY());
            int size2 = list.size();
            for (int j = i + 2; j < size2; j++) {
                if (i != 0 || j != CollectionsKt.getLastIndex(list)) {
                    BibPoint c = list.get(j);
                    BibPoint d = list.get((j + 1) % list.size());
                    if (validBib$cross(a, b, c) * validBib$cross(a, b, d) <= 0.0f && validBib$cross(c, d, a) * validBib$cross(c, d, b) <= 0.0f) {
                        return false;
                    }
                }
            }
        }
        return area > 0.001f;
    }

    /* JADX WARN: Removed duplicated region for block: B:57:0x011c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.util.List<explorer.BibPoint> detectBib(int r65, int r66, int[] r67) {
        /*
            Method dump skipped, instructions count: 1354
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.BibKt.detectBib(int, int, int[]):java.util.List");
    }

    private static final BibPoint detectBib$along(int row, BibPoint a, BibPoint b) {
        float f = 10;
        return new BibPoint(a.getX() + (((b.getX() - a.getX()) * row) / f), a.getY() + (((b.getY() - a.getY()) * row) / f));
    }
}
