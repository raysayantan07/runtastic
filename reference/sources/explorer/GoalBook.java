package explorer;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.compose.runtime.IntState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotIntStateKt;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.ui.geometry.Offset;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0005\b\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010/\u001a\u0002002\u0006\u00101\u001a\u00020\u0013J\u000e\u00102\u001a\u0002002\u0006\u00101\u001a\u00020\u0013J\u0014\u00103\u001a\u0002002\f\u00104\u001a\b\u0012\u0004\u0012\u00020\u000b0\nJ\f\u00105\u001a\b\u0012\u0004\u0012\u00020\u000b0\nR\u0016\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R7\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000b0\n2\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u0011\u0010\u0012\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R/\u0010\u0014\u001a\u0004\u0018\u00010\u00132\b\u0010\t\u001a\u0004\u0018\u00010\u00138F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u0019\u0010\u0012\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R+\u0010\u001a\u001a\u00020\u00132\u0006\u0010\t\u001a\u00020\u00138F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u001f\u0010 \u001a\u0004\b\u001b\u0010\u001c\"\u0004\b\u001d\u0010\u001eR+\u0010\"\u001a\u00020!2\u0006\u0010\t\u001a\u00020!8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b'\u0010\u0012\u001a\u0004\b#\u0010$\"\u0004\b%\u0010&R\u001c\u0010(\u001a\u00020)X\u0086\u000e¢\u0006\u0010\n\u0002\u0010.\u001a\u0004\b*\u0010+\"\u0004\b,\u0010-"}, d2 = {"Lexplorer/GoalBook;", "", "app", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "prefs", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "<set-?>", "", "Lexplorer/RunAim;", "items", "getItems", "()Ljava/util/List;", "setItems", "(Ljava/util/List;)V", "items$delegate", "Landroidx/compose/runtime/MutableState;", "", "page", "getPage", "()Ljava/lang/Integer;", "setPage", "(Ljava/lang/Integer;)V", "page$delegate", "front", "getFront", "()I", "setFront", "(I)V", "front$delegate", "Landroidx/compose/runtime/MutableIntState;", "", "managing", "getManaging", "()Z", "setManaging", "(Z)V", "managing$delegate", "origin", "Landroidx/compose/ui/geometry/Offset;", "getOrigin-F1C5BW0", "()J", "setOrigin-k-4lQ0M", "(J)V", "J", "open", "", "index", "manage", "save", "list", "read"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class GoalBook {

    /* renamed from: front$delegate, reason: from kotlin metadata */
    private final MutableIntState front;

    /* renamed from: items$delegate, reason: from kotlin metadata */
    private final MutableState items;

    /* renamed from: managing$delegate, reason: from kotlin metadata */
    private final MutableState managing;
    private long origin;

    /* renamed from: page$delegate, reason: from kotlin metadata */
    private final MutableState page;
    private final SharedPreferences prefs;

    public GoalBook(Context app) {
        Intrinsics.checkNotNullParameter(app, "app");
        this.prefs = app.getSharedPreferences("running-goals", 0);
        this.items = SnapshotStateKt.mutableStateOf$default(read(), (SnapshotMutationPolicy) null, 2, (Object) null);
        this.page = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
        this.front = SnapshotIntStateKt.mutableIntStateOf(0);
        this.managing = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
        if (!getItems().isEmpty()) {
            save(getItems());
        }
        this.origin = Offset.Companion.getZero-F1C5BW0();
    }

    public final List<RunAim> getItems() {
        State $this$getValue$iv = this.items;
        return (List) $this$getValue$iv.getValue();
    }

    public final void setItems(List<RunAim> list) {
        Intrinsics.checkNotNullParameter(list, "<set-?>");
        MutableState $this$setValue$iv = this.items;
        $this$setValue$iv.setValue(list);
    }

    public final Integer getPage() {
        State $this$getValue$iv = this.page;
        return (Integer) $this$getValue$iv.getValue();
    }

    public final void setPage(Integer num) {
        MutableState $this$setValue$iv = this.page;
        $this$setValue$iv.setValue(num);
    }

    public final int getFront() {
        IntState $this$getValue$iv = this.front;
        return $this$getValue$iv.getIntValue();
    }

    public final void setFront(int i) {
        MutableIntState $this$setValue$iv = this.front;
        $this$setValue$iv.setIntValue(i);
    }

    public final boolean getManaging() {
        State $this$getValue$iv = this.managing;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    public final void setManaging(boolean z) {
        MutableState $this$setValue$iv = this.managing;
        Object value$iv = Boolean.valueOf(z);
        $this$setValue$iv.setValue(value$iv);
    }

    /* renamed from: getOrigin-F1C5BW0, reason: not valid java name and from getter */
    public final long getOrigin() {
        return this.origin;
    }

    /* renamed from: setOrigin-k-4lQ0M, reason: not valid java name */
    public final void m13setOrigink4lQ0M(long j) {
        this.origin = j;
    }

    public final void open(int index) {
        setManaging(false);
        setPage(Integer.valueOf(index));
    }

    public final void manage(int index) {
        setManaging(true);
        setPage(Integer.valueOf(index));
    }

    public final void save(List<RunAim> list) {
        Intrinsics.checkNotNullParameter(list, "list");
        this.prefs.edit().putString("items", CollectionsKt.joinToString$default(list, "\n", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1<RunAim, CharSequence>() { // from class: explorer.GoalBook.save.1
            public final CharSequence invoke(RunAim it) {
                Intrinsics.checkNotNullParameter(it, "it");
                return it.encode();
            }
        }, 30, (Object) null)).apply();
        setItems(list);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final List<RunAim> read() {
        RunAim runAim;
        String string = this.prefs.getString("items", "");
        List<String> listSplit$default = StringsKt.split$default(string != null ? string : "", new char[]{'\n'}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList();
        for (String str : listSplit$default) {
            if (!(str.length() == 0)) {
                try {
                    Result.Companion companion = Result.Companion;
                    GoalBook goalBook = this;
                    runAim = Result.constructor-impl(YearKt.decodeAim(str));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.Companion;
                    runAim = Result.constructor-impl(ResultKt.createFailure(th));
                }
                runAim = Result.isFailure-impl(runAim) ? null : runAim;
            }
            if (runAim != null) {
                arrayList.add(runAim);
            }
        }
        return arrayList;
    }
}
