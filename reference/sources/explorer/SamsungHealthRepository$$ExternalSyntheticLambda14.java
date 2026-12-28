package explorer;

import java.util.List;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;

/* compiled from: D8$$SyntheticClass */
/* loaded from: /tmp/classes4.dex */
public final /* synthetic */ class SamsungHealthRepository$$ExternalSyntheticLambda14 implements Function1 {
    public final /* synthetic */ CalendarWindow f$0;
    public final /* synthetic */ SamsungHealthRepository f$1;
    public final /* synthetic */ Function2 f$2;

    public /* synthetic */ SamsungHealthRepository$$ExternalSyntheticLambda14(CalendarWindow calendarWindow, SamsungHealthRepository samsungHealthRepository, Function2 function2) {
        this.f$0 = calendarWindow;
        this.f$1 = samsungHealthRepository;
        this.f$2 = function2;
    }

    public final Object invoke(Object obj) {
        return Boolean.valueOf(SamsungHealthRepository.calendarMonth$lambda$1(this.f$0, this.f$1, this.f$2, (List) obj));
    }
}
