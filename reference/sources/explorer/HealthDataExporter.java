package explorer;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonElement;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSerializationContext;
import com.google.gson.JsonSerializer;
import java.io.Writer;
import java.lang.reflect.Type;
import java.time.Duration;
import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: HealthDataExporter.kt */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\bÆ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eR\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lexplorer/HealthDataExporter;", "", "<init>", "()V", "gson", "Lcom/google/gson/Gson;", "kotlin.jvm.PlatformType", "write", "", "data", "Lexplorer/Snapshot;", "full", "", "writer", "Ljava/io/Writer;", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class HealthDataExporter {
    public static final HealthDataExporter INSTANCE = new HealthDataExporter();
    private static final Gson gson = new GsonBuilder().serializeNulls().registerTypeAdapter(Instant.class, new JsonSerializer() { // from class: explorer.HealthDataExporter$$ExternalSyntheticLambda0
        public final JsonElement serialize(Object obj, Type type, JsonSerializationContext jsonSerializationContext) {
            return HealthDataExporter.gson$lambda$0((Instant) obj, type, jsonSerializationContext);
        }
    }).registerTypeAdapter(Duration.class, new JsonSerializer() { // from class: explorer.HealthDataExporter$$ExternalSyntheticLambda1
        public final JsonElement serialize(Object obj, Type type, JsonSerializationContext jsonSerializationContext) {
            return HealthDataExporter.gson$lambda$1((Duration) obj, type, jsonSerializationContext);
        }
    }).create();

    private HealthDataExporter() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final JsonElement gson$lambda$0(Instant v, Type type, JsonSerializationContext jsonSerializationContext) {
        return new JsonPrimitive(v.toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final JsonElement gson$lambda$1(Duration v, Type type, JsonSerializationContext jsonSerializationContext) {
        return new JsonPrimitive(v.toString());
    }

    public final void write(Snapshot data, boolean full, Writer writer) {
        Intrinsics.checkNotNullParameter(data, "data");
        Intrinsics.checkNotNullParameter(writer, "writer");
        gson.toJson(full ? data : ReportsKt.redacted(data), writer);
    }
}
