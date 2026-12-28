package explorer;

import android.app.Activity;
import android.content.Context;
import com.samsung.android.sdk.health.data.HealthDataService;
import com.samsung.android.sdk.health.data.HealthDataStore;
import com.samsung.android.sdk.health.data.permission.AccessType;
import com.samsung.android.sdk.health.data.permission.Permission;
import com.samsung.android.sdk.health.data.request.DataType;
import com.samsung.android.sdk.health.data.request.DataTypes;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: SamsungHealthManager.kt */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J,\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u000e2\b\b\u0002\u0010\u0018\u001a\u00020\u0019H\u0086@¢\u0006\u0002\u0010\u001aR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\n\u0010\u000b\u001a\u0004\b\b\u0010\tR'\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\r8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0012\u0010\u000b\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001b"}, d2 = {"Lexplorer/SamsungHealthManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "store", "Lcom/samsung/android/sdk/health/data/HealthDataStore;", "getStore", "()Lcom/samsung/android/sdk/health/data/HealthDataStore;", "store$delegate", "Lkotlin/Lazy;", "requested", "", "", "Lcom/samsung/android/sdk/health/data/permission/Permission;", "getRequested", "()Ljava/util/Map;", "requested$delegate", "connect", "Lexplorer/Connection;", "activity", "Landroid/app/Activity;", "category", "calendarOnly", "", "(Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class SamsungHealthManager {
    public static final int $stable = 8;
    private final Context context;

    /* renamed from: requested$delegate, reason: from kotlin metadata */
    private final Lazy requested;

    /* renamed from: store$delegate, reason: from kotlin metadata */
    private final Lazy store;

    /* compiled from: SamsungHealthManager.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthManager", f = "SamsungHealthManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2}, l = {93, 100, 107}, m = "connect", n = {"activity", "category", "sdk", "version", "health", "checks", "errors", "calendarOnly", "activity", "category", "sdk", "version", "health", "checks", "errors", "calendarOnly", "activity", "sdk", "version", "checks", "errors", "warning"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
    /* renamed from: explorer.SamsungHealthManager$connect$1, reason: invalid class name */
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthManager.this.connect(null, null, false, (Continuation) this);
        }
    }

    public SamsungHealthManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.store = LazyKt.lazy(new Function0() { // from class: explorer.SamsungHealthManager$$ExternalSyntheticLambda0
            public final Object invoke() {
                return SamsungHealthManager.store_delegate$lambda$0(this.f$0);
            }
        });
        this.requested = LazyKt.lazy(new Function0() { // from class: explorer.SamsungHealthManager$$ExternalSyntheticLambda1
            public final Object invoke() {
                return SamsungHealthManager.requested_delegate$lambda$3();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final HealthDataStore store_delegate$lambda$0(SamsungHealthManager this$0) {
        Context applicationContext = this$0.context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        return HealthDataService.getStore(applicationContext);
    }

    public final HealthDataStore getStore() {
        return (HealthDataStore) this.store.getValue();
    }

    private final Map<String, Permission> getRequested() {
        return (Map) this.requested.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Map requested_delegate$lambda$3() {
        DataTypes.Companion companion = DataTypes.Companion;
        Map mapMapOf = MapsKt.mapOf(new Pair[]{TuplesKt.to("Exercise", DataTypes.EXERCISE), TuplesKt.to("Location", DataTypes.EXERCISE_LOCATION), TuplesKt.to("Heart", DataTypes.HEART_RATE), TuplesKt.to("Sleep", DataTypes.SLEEP), TuplesKt.to("Steps", DataTypes.STEPS), TuplesKt.to("Energy", DataTypes.ENERGY_SCORE), TuplesKt.to("Oxygen", DataTypes.BLOOD_OXYGEN), TuplesKt.to("Body", DataTypes.BODY_COMPOSITION), TuplesKt.to("Skin", DataTypes.SKIN_TEMPERATURE), TuplesKt.to("Activity", DataTypes.ACTIVITY_SUMMARY), TuplesKt.to("Floors", DataTypes.FLOORS_CLIMBED), TuplesKt.to("Step goal", DataTypes.STEPS_GOAL), TuplesKt.to("Sleep goal", DataTypes.SLEEP_GOAL)});
        Map linkedHashMap = new LinkedHashMap(MapsKt.mapCapacity(mapMapOf.size()));
        for (Object obj : mapMapOf.entrySet()) {
            linkedHashMap.put(((Map.Entry) obj).getKey(), Permission.Companion.of((DataType) ((Map.Entry) obj).getValue(), AccessType.READ));
        }
        return linkedHashMap;
    }

    public static /* synthetic */ Object connect$default(SamsungHealthManager samsungHealthManager, Activity activity, String str, boolean z, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        return samsungHealthManager.connect(activity, str, z, continuation);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(7:(3:204|32|33)|(4:(10:220|35|(4:37|(4:40|(2:42|232)(1:233)|43|38)|231|44)|(1:51)|196|53|(6:55|56|(4:58|59|(2:61|(2:63|(1:65)))|68)|69|70|71)(1:72)|211|73|(1:(4:76|208|96|(7:98|(1:100)(1:101)|102|(1:128)(1:129)|216|130|(1:132)(11:133|218|135|(1:137)(2:138|(1:140)(3:141|(1:143)(2:144|(2:145|(2:147|(2:223|149)(1:224))(2:222|150)))|(1:152)(1:153)))|154|(1:156)(1:157)|158|(1:160)(1:161)|(1:163)(1:164)|165|166))(3:200|104|(1:106)(6:107|108|(0)(0)|216|130|(0)(0))))(3:(1:78)(1:79)|80|(1:82)(10:83|206|84|(4:87|(6:227|89|90|202|91|230)(3:226|92|229)|228|85)|225|93|94|208|96|(0)(0))))(5:126|(0)(0)|216|130|(0)(0)))|211|73|(0)(0))|49|(0)|196|53|(0)(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:175:0x046d, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:176:0x046e, code lost:
    
        r12 = r2;
        r9 = r34;
        r11 = r22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x01a5, code lost:
    
        if (((java.lang.Number) r2.get(2)).intValue() < 2) goto L69;
     */
    /* JADX WARN: Not initialized variable reg: 12, insn: 0x00ca: MOVE (r15 I:??[OBJECT, ARRAY]) = (r12 I:??[OBJECT, ARRAY] A[D('sdk' java.lang.String)]), block:B:30:0x00ca */
    /* JADX WARN: Not initialized variable reg: 14, insn: 0x0326: MOVE (r15 I:??[OBJECT, ARRAY]) = (r14 I:??[OBJECT, ARRAY] A[D('sdk' java.lang.String)]), block:B:121:0x0326 */
    /* JADX WARN: Not initialized variable reg: 6, insn: 0x0064: MOVE (r15 I:??[OBJECT, ARRAY]) = (r6 I:??[OBJECT, ARRAY] A[D('sdk' java.lang.String)]), block:B:18:0x0064 */
    /* JADX WARN: Removed duplicated region for block: B:113:0x02ef  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x031c  */
    /* JADX WARN: Removed duplicated region for block: B:126:0x0339  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x0340  */
    /* JADX WARN: Removed duplicated region for block: B:129:0x0342  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x035b A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:133:0x035c  */
    /* JADX WARN: Removed duplicated region for block: B:137:0x036e  */
    /* JADX WARN: Removed duplicated region for block: B:138:0x0373 A[Catch: Exception -> 0x0457, NameNotFoundException -> 0x045d, TryCatch #20 {NameNotFoundException -> 0x045d, Exception -> 0x0457, blocks: (B:135:0x0368, B:154:0x03b9, B:156:0x03c8, B:158:0x0414, B:165:0x044d, B:138:0x0373, B:141:0x037e, B:144:0x0389, B:145:0x0391, B:147:0x0397), top: B:218:0x0368 }] */
    /* JADX WARN: Removed duplicated region for block: B:156:0x03c8 A[Catch: Exception -> 0x0457, NameNotFoundException -> 0x045d, TryCatch #20 {NameNotFoundException -> 0x045d, Exception -> 0x0457, blocks: (B:135:0x0368, B:154:0x03b9, B:156:0x03c8, B:158:0x0414, B:165:0x044d, B:138:0x0373, B:141:0x037e, B:144:0x0389, B:145:0x0391, B:147:0x0397), top: B:218:0x0368 }] */
    /* JADX WARN: Removed duplicated region for block: B:157:0x0413  */
    /* JADX WARN: Removed duplicated region for block: B:160:0x0442  */
    /* JADX WARN: Removed duplicated region for block: B:161:0x0445  */
    /* JADX WARN: Removed duplicated region for block: B:163:0x0449  */
    /* JADX WARN: Removed duplicated region for block: B:164:0x044c  */
    /* JADX WARN: Removed duplicated region for block: B:181:0x0480  */
    /* JADX WARN: Removed duplicated region for block: B:200:0x02bc A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0157 A[Catch: Exception -> 0x0146, NameNotFoundException -> 0x014f, TRY_LEAVE, TryCatch #19 {NameNotFoundException -> 0x014f, Exception -> 0x0146, blocks: (B:35:0x00f0, B:37:0x010b, B:38:0x011c, B:40:0x0122, B:42:0x0134, B:44:0x013f, B:51:0x0157, B:59:0x0172, B:61:0x017e, B:63:0x018d, B:65:0x019a), top: B:220:0x00f0 }] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0163 A[Catch: Exception -> 0x046d, NameNotFoundException -> 0x04b9, TRY_LEAVE, TryCatch #1 {Exception -> 0x046d, blocks: (B:53:0x015c, B:55:0x0163, B:69:0x01ad), top: B:196:0x015c }] */
    /* JADX WARN: Removed duplicated region for block: B:72:0x01c6  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01df  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0238 A[Catch: NameNotFoundException -> 0x0063, Exception -> 0x0331, TryCatch #6 {NameNotFoundException -> 0x0063, blocks: (B:13:0x0050, B:84:0x021e, B:85:0x0232, B:87:0x0238, B:89:0x0260, B:91:0x026c, B:93:0x0283), top: B:195:0x002b }] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x02aa A[Catch: Exception -> 0x031f, NameNotFoundException -> 0x0325, TryCatch #3 {NameNotFoundException -> 0x0325, blocks: (B:130:0x0343, B:111:0x02eb, B:115:0x02f3, B:117:0x031e, B:96:0x02a4, B:98:0x02aa, B:104:0x02bc, B:73:0x01ca, B:76:0x01e1, B:80:0x01fc), top: B:195:0x002b }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object connect(android.app.Activity r34, java.lang.String r35, boolean r36, kotlin.coroutines.Continuation<? super explorer.Connection> r37) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 1246
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthManager.connect(android.app.Activity, java.lang.String, boolean, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:20:0x007c  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00ed  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00f5  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x00c1 -> B:43:0x00cb). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:39:0x00ed -> B:18:0x0076). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object connect$inspect(java.util.Map<java.lang.String, java.lang.Boolean> r8, java.util.Map<java.lang.String, java.lang.String> r9, explorer.SamsungHealthManager r10, boolean r11, com.samsung.android.sdk.health.data.HealthDataStore r12, kotlin.coroutines.Continuation<? super kotlin.Unit> r13) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 258
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthManager.connect$inspect(java.util.Map, java.util.Map, explorer.SamsungHealthManager, boolean, com.samsung.android.sdk.health.data.HealthDataStore, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
