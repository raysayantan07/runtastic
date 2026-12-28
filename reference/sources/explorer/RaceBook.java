package explorer;

import android.content.Context;
import android.graphics.Bitmap;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimatableKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.snapshots.SnapshotStateList;
import androidx.compose.ui.geometry.Rect;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectOutputStream;
import java.io.OutputStream;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\u0003\b\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0006\u0010B\u001a\u00020CJ\u0006\u0010D\u001a\u00020)J\f\u0010E\u001a\b\u0012\u0004\u0012\u00020.0FJ\u000e\u0010G\u001a\u00020\t2\u0006\u0010H\u001a\u00020.J\u000e\u0010I\u001a\u00020C2\u0006\u0010H\u001a\u00020.R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R+\u0010\n\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u000f\u0010\u0010\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000eR\u001d\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00140\u0012¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R+\u0010\u0017\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u001a\u0010\u0010\u001a\u0004\b\u0018\u0010\f\"\u0004\b\u0019\u0010\u000eR\u001c\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001d\u0010\u001e\"\u0004\b\u001f\u0010 R+\u0010\"\u001a\u00020!2\u0006\u0010\b\u001a\u00020!8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b'\u0010\u0010\u001a\u0004\b#\u0010$\"\u0004\b%\u0010&R\u0011\u0010(\u001a\u00020)¢\u0006\b\n\u0000\u001a\u0004\b*\u0010+R\u0017\u0010,\u001a\b\u0012\u0004\u0012\u00020.0-¢\u0006\b\n\u0000\u001a\u0004\b/\u00100R+\u00101\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b4\u0010\u0010\u001a\u0004\b2\u0010\f\"\u0004\b3\u0010\u000eR/\u00105\u001a\u0004\u0018\u00010.2\b\u0010\b\u001a\u0004\u0018\u00010.8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b:\u0010\u0010\u001a\u0004\b6\u00107\"\u0004\b8\u00109R+\u0010<\u001a\u00020;2\u0006\u0010\b\u001a\u00020;8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\bA\u0010\u0010\u001a\u0004\b=\u0010>\"\u0004\b?\u0010@"}, d2 = {"Lexplorer/RaceBook;", "", "app", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "getApp", "()Landroid/content/Context;", "<set-?>", "", "summary", "getSummary", "()Z", "setSummary", "(Z)V", "summary$delegate", "Landroidx/compose/runtime/MutableState;", "launchProgress", "Landroidx/compose/animation/core/Animatable;", "", "Landroidx/compose/animation/core/AnimationVector1D;", "getLaunchProgress", "()Landroidx/compose/animation/core/Animatable;", "opening", "getOpening", "setOpening", "opening$delegate", "launchFace", "Landroid/graphics/Bitmap;", "getLaunchFace", "()Landroid/graphics/Bitmap;", "setLaunchFace", "(Landroid/graphics/Bitmap;)V", "", "year", "getYear", "()I", "setYear", "(I)V", "year$delegate", "dir", "Ljava/io/File;", "getDir", "()Ljava/io/File;", "entries", "Landroidx/compose/runtime/snapshots/SnapshotStateList;", "Lexplorer/Finish;", "getEntries", "()Landroidx/compose/runtime/snapshots/SnapshotStateList;", "open", "getOpen", "setOpen", "open$delegate", "selected", "getSelected", "()Lexplorer/Finish;", "setSelected", "(Lexplorer/Finish;)V", "selected$delegate", "Landroidx/compose/ui/geometry/Rect;", "origin", "getOrigin", "()Landroidx/compose/ui/geometry/Rect;", "setOrigin", "(Landroidx/compose/ui/geometry/Rect;)V", "origin$delegate", "add", "", "file", "read", "", "deleteRace", "f", "store"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class RaceBook {
    private final Context app;
    private final File dir;
    private final SnapshotStateList<Finish> entries;
    private Bitmap launchFace;
    private final Animatable<Float, AnimationVector1D> launchProgress;

    /* renamed from: open$delegate, reason: from kotlin metadata */
    private final MutableState open;

    /* renamed from: opening$delegate, reason: from kotlin metadata */
    private final MutableState opening;

    /* renamed from: origin$delegate, reason: from kotlin metadata */
    private final MutableState origin;

    /* renamed from: selected$delegate, reason: from kotlin metadata */
    private final MutableState selected;

    /* renamed from: summary$delegate, reason: from kotlin metadata */
    private final MutableState summary;

    /* renamed from: year$delegate, reason: from kotlin metadata */
    private final MutableState year;

    public RaceBook(Context app) {
        Intrinsics.checkNotNullParameter(app, "app");
        this.app = app;
        this.summary = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
        this.launchProgress = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
        this.opening = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
        this.year = SnapshotStateKt.mutableStateOf$default(Integer.valueOf(LocalDate.now().getYear()), (SnapshotMutationPolicy) null, 2, (Object) null);
        File $this$dir_u24lambda_u240 = new File(this.app.getFilesDir(), "race-album");
        $this$dir_u24lambda_u240.mkdirs();
        this.dir = $this$dir_u24lambda_u240;
        this.entries = SnapshotStateKt.mutableStateListOf();
        this.open = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
        this.selected = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
        this.origin = SnapshotStateKt.mutableStateOf$default(Rect.Companion.getZero(), (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    public final Context getApp() {
        return this.app;
    }

    public final boolean getSummary() {
        State $this$getValue$iv = this.summary;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    public final void setSummary(boolean z) {
        MutableState $this$setValue$iv = this.summary;
        Object value$iv = Boolean.valueOf(z);
        $this$setValue$iv.setValue(value$iv);
    }

    public final Animatable<Float, AnimationVector1D> getLaunchProgress() {
        return this.launchProgress;
    }

    public final boolean getOpening() {
        State $this$getValue$iv = this.opening;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    public final void setOpening(boolean z) {
        MutableState $this$setValue$iv = this.opening;
        Object value$iv = Boolean.valueOf(z);
        $this$setValue$iv.setValue(value$iv);
    }

    public final Bitmap getLaunchFace() {
        return this.launchFace;
    }

    public final void setLaunchFace(Bitmap bitmap) {
        this.launchFace = bitmap;
    }

    public final int getYear() {
        State $this$getValue$iv = this.year;
        return ((Number) $this$getValue$iv.getValue()).intValue();
    }

    public final void setYear(int i) {
        MutableState $this$setValue$iv = this.year;
        Object value$iv = Integer.valueOf(i);
        $this$setValue$iv.setValue(value$iv);
    }

    public final File getDir() {
        return this.dir;
    }

    public final SnapshotStateList<Finish> getEntries() {
        return this.entries;
    }

    public final boolean getOpen() {
        State $this$getValue$iv = this.open;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    public final void setOpen(boolean z) {
        MutableState $this$setValue$iv = this.open;
        Object value$iv = Boolean.valueOf(z);
        $this$setValue$iv.setValue(value$iv);
    }

    public final Finish getSelected() {
        State $this$getValue$iv = this.selected;
        return (Finish) $this$getValue$iv.getValue();
    }

    public final void setSelected(Finish finish) {
        MutableState $this$setValue$iv = this.selected;
        $this$setValue$iv.setValue(finish);
    }

    public final Rect getOrigin() {
        State $this$getValue$iv = this.origin;
        return (Rect) $this$getValue$iv.getValue();
    }

    public final void setOrigin(Rect rect) {
        Intrinsics.checkNotNullParameter(rect, "<set-?>");
        MutableState $this$setValue$iv = this.origin;
        $this$setValue$iv.setValue(rect);
    }

    public final void add() {
        setSelected(null);
        setOrigin(Rect.Companion.getZero());
        setOpen(true);
    }

    public final File file() {
        return new File(this.dir, UUID.randomUUID() + ".jpg");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00dc  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x00e1  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x00e5 A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v19 */
    /* JADX WARN: Type inference failed for: r2v20 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v7 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.util.List<explorer.Finish> read() {
        /*
            Method dump skipped, instructions count: 259
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.RaceBook.read():java.util.List");
    }

    public final boolean deleteRace(Finish f) throws IOException {
        Intrinsics.checkNotNullParameter(f, "f");
        if (!(Intrinsics.areEqual(new File(f.getId()).getName(), f.getId()) && (StringsKt.isBlank(f.getId()) ^ true))) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        File record = new File(this.dir, f.getId() + ".finish");
        Iterable $this$filter$iv = read();
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            if (!Intrinsics.areEqual(((Finish) element$iv$iv).getId(), f.getId())) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        Iterable<Finish> $this$flatMap$iv = (List) destination$iv$iv;
        Collection destination$iv$iv2 = new ArrayList();
        for (Finish it : $this$flatMap$iv) {
            Iterable list$iv$iv = CollectionsKt.plus(it.getPhotos(), it.getBib());
            CollectionsKt.addAll(destination$iv$iv2, list$iv$iv);
        }
        Set retained = CollectionsKt.toSet((List) destination$iv$iv2);
        if (!record.isFile() || !record.delete()) {
            throw new IOException("Race could not be removed");
        }
        boolean cleaned = true;
        for (String name : CollectionsKt.distinct(CollectionsKt.plus(f.getPhotos(), f.getBib()))) {
            if (!retained.contains(name) && Intrinsics.areEqual(new File(name).getName(), name) && (StringsKt.endsWith$default(name, ".jpg", false, 2, (Object) null) || StringsKt.endsWith$default(name, ".png", false, 2, (Object) null))) {
                File image = new File(this.dir, name);
                if (image.isFile() && !image.delete()) {
                    cleaned = false;
                }
            }
        }
        return cleaned;
    }

    public final void store(Finish f) throws Throwable {
        File tmp;
        Intrinsics.checkNotNullParameter(f, "f");
        File tmp2 = new File(this.dir, f.getId() + ".tmp");
        Finish record = f.copy((16063 & 1) != 0 ? f.id : null, (16063 & 2) != 0 ? f.name : null, (16063 & 4) != 0 ? f.bib : null, (16063 & 8) != 0 ? f.day : null, (16063 & 16) != 0 ? f.km : 0.0d, (16063 & 32) != 0 ? f.seconds : 0.0d, (16063 & 64) != 0 ? f.photos : new ArrayList(f.getPhotos()), (16063 & 128) != 0 ? f.start : null, (16063 & 256) != 0 ? f.details : new ArrayList(f.getDetails()), (16063 & 512) != 0 ? f.route : null, (16063 & 1024) != 0 ? f.city : null, (16063 & 2048) != 0 ? f.category : null, (16063 & 4096) != 0 ? f.wave : null, (16063 & 8192) != 0 ? f.startText : null);
        try {
            tmp = tmp2;
            try {
                OutputStream fileOutputStream = new FileOutputStream(tmp);
                ObjectOutputStream objectOutputStream = new ObjectOutputStream(fileOutputStream instanceof BufferedOutputStream ? (BufferedOutputStream) fileOutputStream : new BufferedOutputStream(fileOutputStream, 8192));
                try {
                    ObjectOutputStream it = objectOutputStream;
                    it.writeObject(record);
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(objectOutputStream, (Throwable) null);
                    if (!tmp.renameTo(new File(this.dir, f.getId() + ".finish"))) {
                        throw new IOException("Race file rename failed");
                    }
                    if (tmp.exists()) {
                        tmp.delete();
                    }
                } finally {
                }
            } catch (Throwable th) {
                th = th;
                if (tmp.exists()) {
                    tmp.delete();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            tmp = tmp2;
        }
    }
}
