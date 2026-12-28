package explorer;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.media.ExifInterface;
import android.net.Uri;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.JsonReader;
import android.util.JsonWriter;
import android.view.View;
import android.widget.Toast;
import androidx.activity.compose.BackHandlerKt;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimatableKt;
import androidx.compose.animation.core.AnimateAsStateKt;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.animation.core.EasingKt;
import androidx.compose.animation.core.SuspendAnimationKt;
import androidx.compose.foundation.BackgroundKt;
import androidx.compose.foundation.BorderKt;
import androidx.compose.foundation.CanvasKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.ScrollState;
import androidx.compose.foundation.gestures.DragGestureDetectorKt;
import androidx.compose.foundation.gestures.DraggableKt;
import androidx.compose.foundation.gestures.DraggableState;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.PressGestureScope;
import androidx.compose.foundation.gestures.TapGestureDetectorKt;
import androidx.compose.foundation.gestures.TargetedFlingBehavior;
import androidx.compose.foundation.gestures.snapping.SnapPosition;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.BoxWithConstraintsKt;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.FlowLayoutKt;
import androidx.compose.foundation.layout.FlowRowScope;
import androidx.compose.foundation.layout.OffsetKt;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.layout.SpacerKt;
import androidx.compose.foundation.layout.WindowInsets;
import androidx.compose.foundation.layout.WindowInsetsPaddingKt;
import androidx.compose.foundation.layout.WindowInsetsPadding_androidKt;
import androidx.compose.foundation.layout.WindowInsets_androidKt;
import androidx.compose.foundation.lazy.LazyListItemInfo;
import androidx.compose.foundation.lazy.LazyListLayoutInfo;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.foundation.pager.PageSize;
import androidx.compose.foundation.pager.PagerKt;
import androidx.compose.foundation.pager.PagerScope;
import androidx.compose.foundation.pager.PagerState;
import androidx.compose.foundation.pager.PagerStateKt;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.foundation.text.BasicTextKt;
import androidx.compose.foundation.text.TextAutoSize;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.FloatState;
import androidx.compose.runtime.IntState;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.PrimitiveSnapshotStateKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotIntStateKt;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.snapshots.SnapshotStateList;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.draw.DrawModifierKt;
import androidx.compose.ui.geometry.CornerRadius;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.AndroidCanvas_androidKt;
import androidx.compose.ui.graphics.AndroidPath_androidKt;
import androidx.compose.ui.graphics.Brush;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.ColorProducer;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.PathEffect;
import androidx.compose.ui.graphics.PathFillType;
import androidx.compose.ui.graphics.Shadow;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.graphics.StrokeCap;
import androidx.compose.ui.graphics.StrokeJoin;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.drawscope.DrawStyle;
import androidx.compose.ui.graphics.drawscope.Stroke;
import androidx.compose.ui.input.nestedscroll.NestedScrollConnection;
import androidx.compose.ui.input.pointer.AwaitPointerEventScope;
import androidx.compose.ui.input.pointer.PointerInputChange;
import androidx.compose.ui.input.pointer.PointerInputEventHandler;
import androidx.compose.ui.input.pointer.PointerInputScope;
import androidx.compose.ui.input.pointer.SuspendingPointerInputFilterKt;
import androidx.compose.ui.layout.LayoutCoordinates;
import androidx.compose.ui.layout.LayoutCoordinatesKt;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.layout.OnGloballyPositionedModifierKt;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.semantics.SemanticsModifierKt;
import androidx.compose.ui.semantics.SemanticsPropertiesKt;
import androidx.compose.ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.ui.text.PlatformTextStyle;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.Font;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontFamilyKt;
import androidx.compose.ui.text.font.FontKt;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontSynthesis;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.intl.LocaleList;
import androidx.compose.ui.text.style.BaselineShift;
import androidx.compose.ui.text.style.LineHeightStyle;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.text.style.TextGeometricTransform;
import androidx.compose.ui.text.style.TextIndent;
import androidx.compose.ui.text.style.TextMotion;
import androidx.compose.ui.text.style.TextOverflow;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.TextUnitKt;
import explorer.YearKt;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.OutputStream;
import java.io.Reader;
import java.io.StringWriter;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.net.URLDecoder;
import java.time.Instant;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
import java.time.chrono.ChronoLocalDate;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Random;
import java.util.Set;
import java.util.concurrent.CancellationException;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.RestrictedSuspendLambda;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.internal.ProgressionUtilKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.math.MathKt;
import kotlin.ranges.IntProgression;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000¤\u0004\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\"\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b!\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0019\n\u0002\u0018\u0002\n\u0002\b\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0013\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u001b\n\u0002\u0018\u0002\n\u0002\b\u0019\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\f\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0002\b$\n\u0002\u0018\u0002\n\u0002\b-\n\u0002\u0018\u0002\n\u0002\b\u0016\u001a\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b*\u0004\u0018\u00010\u000bH\u0002¢\u0006\u0002\u0010\f\u001a\"\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\b2\b\u0010\u0012\u001a\u0004\u0018\u00010\bH\u0002\u001aB\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00160\u00142\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u00152\u0006\u0010\u001e\u001a\u00020\u001fH\u0082@¢\u0006\u0002\u0010 \u001a>\u0010!\u001a\u00020\u001a2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%2\u0006\u0010\u001d\u001a\u00020\u00152\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010&\u001a\u00020\u000eH\u0082@¢\u0006\u0002\u0010'\u001a=\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020\b2\u0006\u0010+\u001a\u00020,2\b\b\u0002\u0010-\u001a\u00020\u00032\b\b\u0002\u0010.\u001a\u00020/2\b\b\u0002\u00100\u001a\u00020\u000eH\u0003¢\u0006\u0004\b1\u00102\u001a\u0014\u00103\u001a\u00020)*\u0002042\u0006\u00105\u001a\u00020\u000eH\u0002\u001a\f\u00106\u001a\u00020)*\u000204H\u0002\u001a\f\u00107\u001a\u00020)*\u000204H\u0002\u001a\u001b\u00108\u001a\u00020)2\f\u00109\u001a\b\u0012\u0004\u0012\u00020)0:H\u0007¢\u0006\u0002\u0010;\u001aÁ\u0001\u0010<\u001a\u00020)2\u0006\u0010\u001d\u001a\u00020\u00152\u0006\u0010=\u001a\u00020\u00032\f\u0010>\u001a\b\u0012\u0004\u0012\u00020%0\u00062\u001e\u0010?\u001a\u001a\u0012\u0004\u0012\u00020%\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00160\u00140\u00142\u0006\u0010@\u001a\u00020A2\u0006\u0010B\u001a\u00020C2\u0006\u0010D\u001a\u00020\b2\u0006\u0010E\u001a\u00020\u000e2\u0006\u0010F\u001a\u00020\u000e2\f\u0010G\u001a\b\u0012\u0004\u0012\u00020,0:2\u0012\u0010H\u001a\u000e\u0012\u0004\u0012\u00020,\u0012\u0004\u0012\u00020J0I2\u0006\u0010K\u001a\u00020\u00102\u0012\u0010L\u001a\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020)0M2\f\u0010N\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0004\bO\u0010P\u001a\u0017\u0010Q\u001a\u00020\b2\b\u0010R\u001a\u0004\u0018\u00010\u000bH\u0002¢\u0006\u0002\u0010S\u001a\u0017\u0010T\u001a\u00020\b2\b\u0010R\u001a\u0004\u0018\u00010\u000bH\u0002¢\u0006\u0002\u0010S\u001a8\u0010U\u001a\b\u0012\u0004\u0012\u00020V0\u00062\f\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u00062\f\u0010>\u001a\b\u0012\u0004\u0012\u00020%0\u00062\f\u0010?\u001a\b\u0012\u0004\u0012\u00020%0YH\u0002\u001a\u007f\u0010Z\u001a\u00020)2\u0006\u0010[\u001a\u00020\\2\f\u0010]\u001a\b\u0012\u0004\u0012\u00020)0:2\f\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u00062\f\u0010>\u001a\b\u0012\u0004\u0012\u00020%0\u00062\f\u0010?\u001a\b\u0012\u0004\u0012\u00020%0Y2\u0006\u0010^\u001a\u00020\u00102\u0006\u0010_\u001a\u00020\u000e2\u0006\u0010`\u001a\u00020a2\u0006\u0010b\u001a\u00020\u000e2\u0006\u0010c\u001a\u00020\u000e2\u0006\u0010d\u001a\u00020,H\u0003¢\u0006\u0004\be\u0010f\u001a-\u0010g\u001a\u00020/2\u0006\u0010h\u001a\u00020\u00102\u0006\u0010b\u001a\u00020\u000e2\u0006\u0010c\u001a\u00020\u000e2\u0006\u0010i\u001a\u00020,H\u0003¢\u0006\u0002\u0010j\u001a\u001d\u0010k\u001a\u00020)2\u0006\u0010l\u001a\u00020V2\u0006\u0010m\u001a\u00020/H\u0003¢\u0006\u0002\u0010n\u001a\u0010\u0010r\u001a\u00020s2\u0006\u0010t\u001a\u00020\bH\u0002\u001a7\u0010u\u001a\u00020)2\u0006\u0010+\u001a\u00020a2\u0006\u0010v\u001a\u00020\b2\b\b\u0002\u0010w\u001a\u00020\u00032\f\u0010x\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0004\by\u0010z\u001aE\u0010{\u001a\u00020)2\u0006\u0010|\u001a\u00020}2\f\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u00062\u0006\u0010`\u001a\u00020a2\u0006\u0010~\u001a\u00020\u000e2\f\u0010\u007f\u001a\b\u0012\u0004\u0012\u00020,0:H\u0003¢\u0006\u0006\b\u0080\u0001\u0010\u0081\u0001\u001a2\u0010\u0082\u0001\u001a\u00020)2\u0007\u0010\u0083\u0001\u001a\u00020s2\f\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u00062\u0007\u0010\u0084\u0001\u001a\u00020aH\u0003¢\u0006\u0006\b\u0085\u0001\u0010\u0086\u0001\u001a\u001a\u0010\u0087\u0001\u001a\u0004\u0018\u00010\u000b2\u0007\u0010\u0088\u0001\u001a\u00020\bH\u0002¢\u0006\u0003\u0010\u0089\u0001\u001a\u001a\u0010\u008a\u0001\u001a\u0004\u0018\u00010\u000b2\u0007\u0010\u0088\u0001\u001a\u00020\bH\u0002¢\u0006\u0003\u0010\u0089\u0001\u001a6\u0010\u008b\u0001\u001a\u00020)2\u0007\u0010\u008c\u0001\u001a\u00020\b2\u0007\u0010\u008d\u0001\u001a\u00020\b2\u0013\u0010\u008e\u0001\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u008f\u0001\u001a&\u0010\u0090\u0001\u001a\u00020)2\u0007\u0010\u0091\u0001\u001a\u00020\b2\f\u0010x\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010\u0092\u0001\u001a<\u0010\u0093\u0001\u001a\u00020)2\r\u0010\u0094\u0001\u001a\b\u0012\u0004\u0012\u00020\b0\u00062\u0007\u0010\u0095\u0001\u001a\u00020\u00102\u0013\u0010\u0096\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u0097\u0001\u001a\u001f\u0010\u0098\u0001\u001a\u00020)2\u0006\u0010|\u001a\u00020}2\u0006\u0010\u0019\u001a\u00020\u0010H\u0003¢\u0006\u0003\u0010\u0099\u0001\u001a%\u0010\u009a\u0001\u001a\u00020)2\u0006\u0010|\u001a\u00020}2\f\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u0006H\u0003¢\u0006\u0003\u0010\u009b\u0001\u001a\u001c\u0010\u009c\u0001\u001a\u000b \u009d\u0001*\u0004\u0018\u00010\b0\b2\b\u0010\u009e\u0001\u001a\u00030\u009f\u0001H\u0002\u001a%\u0010 \u0001\u001a\u00020/*\u00020/2\r\u0010¡\u0001\u001a\b\u0012\u0004\u0012\u00020,0:2\u0007\u0010¢\u0001\u001a\u00020,H\u0002\u001aD\u0010£\u0001\u001a\u00020)2\u0007\u0010\u0083\u0001\u001a\u00020s2\f\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u00062\r\u0010¡\u0001\u001a\b\u0012\u0004\u0012\u00020,0:2\r\u0010¤\u0001\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010¥\u0001\u001a'\u0010¦\u0001\u001a\u00030§\u0001*\u00020s2\u000e\u0010¨\u0001\u001a\t\u0012\u0005\u0012\u00030\u009f\u00010\u00062\u0007\u0010\u001d\u001a\u00030©\u0001H\u0002\u001a0\u0010ª\u0001\u001a\u00020)2\u0006\u0010|\u001a\u00020}2\f\u0010W\u001a\b\u0012\u0004\u0012\u00020X0\u00062\u0006\u0010`\u001a\u00020aH\u0003¢\u0006\u0006\b«\u0001\u0010¬\u0001\u001a\u001b\u0010®\u0001\u001a\u000b \u009d\u0001*\u0004\u0018\u00010\b0\b2\u0007\u0010¯\u0001\u001a\u00020\u000bH\u0002\u001a \u0010°\u0001\u001a\u00030±\u00012\t\u0010\u0088\u0001\u001a\u0004\u0018\u00010\b2\t\u0010²\u0001\u001a\u0004\u0018\u00010\bH\u0002\u001a\u0019\u0010³\u0001\u001a\u00020\b2\u000e\u0010´\u0001\u001a\t\u0012\u0005\u0012\u00030±\u00010\u0006H\u0002\u001aJ\u0010µ\u0001\u001a\u00020)*\u00030¶\u00012\u0007\u0010·\u0001\u001a\u00020,2\u0007\u0010¸\u0001\u001a\u00020,2\u0007\u0010¹\u0001\u001a\u00020\u000e2\t\b\u0002\u0010º\u0001\u001a\u00020,2\t\b\u0002\u0010»\u0001\u001a\u00020,2\t\b\u0002\u0010¼\u0001\u001a\u00020\u000eH\u0002\u001a)\u0010½\u0001\u001a\u00020)*\u00030¶\u00012\u0007\u0010º\u0001\u001a\u00020,2\u0007\u0010»\u0001\u001a\u00020,2\u0007\u0010¾\u0001\u001a\u00020,H\u0002\u001a¥\u0003\u0010À\u0001\u001a\u00020)2\u0006\u0010[\u001a\u00020\\2\u0006\u0010\u001d\u001a\u00020\u00152\u0007\u0010Á\u0001\u001a\u00020\u00152\u000e\u0010Â\u0001\u001a\t\u0012\u0005\u0012\u00030±\u00010\u00062\n\u0010Ã\u0001\u001a\u0005\u0018\u00010Ä\u00012\u0007\u0010Å\u0001\u001a\u00020\u000e2\u0007\u0010Æ\u0001\u001a\u00020\u000e2\b\u0010Ç\u0001\u001a\u00030È\u00012\u0012\u0010H\u001a\u000e\u0012\u0004\u0012\u00020,\u0012\u0004\u0012\u00020J0I2\u0019\u0010É\u0001\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020,\u0012\u0004\u0012\u00020J0I0\u00062\u0007\u0010Ê\u0001\u001a\u00020\u000e2\u0007\u0010Ë\u0001\u001a\u00020\u000e2\b\u0010Ì\u0001\u001a\u00030Í\u00012\u0007\u0010Î\u0001\u001a\u00020\u00152\n\u0010Ï\u0001\u001a\u0005\u0018\u00010Ä\u00012\u0007\u0010Ð\u0001\u001a\u00020\u00102\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\u001a\u0010Ó\u0001\u001a\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020)0Ô\u00012\r\u0010Õ\u0001\u001a\b\u0012\u0004\u0012\u00020)0:2&\u0010Ö\u0001\u001a!\u0012\u0004\u0012\u00020%\u0012\u0017\u0012\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030×\u00010\u00060\u00140\u00142\u0014\u0010Ø\u0001\u001a\u000f\u0012\u0005\u0012\u00030Ù\u0001\u0012\u0004\u0012\u00020)0M2\u001a\u0010Ú\u0001\u001a\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030±\u00010\u00060M2\u0013\u0010Û\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020)0M2\u0014\u0010Ü\u0001\u001a\u000f\u0012\u0005\u0012\u00030Ý\u0001\u0012\u0004\u0012\u00020)0M2\u001a\u0010Þ\u0001\u001a\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030±\u00010\u0006\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010ß\u0001\u001a\u001c\u0010á\u0001\u001a\u00030Ä\u00012\u0007\u0010\u0088\u0001\u001a\u00020\b2\u0007\u0010Á\u0001\u001a\u00020\u0015H\u0002\u001a\u0011\u0010ë\u0001\u001a\u00020)2\b\u0010ì\u0001\u001a\u00030í\u0001\u001at\u0010î\u0001\u001a\u000f\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100ï\u00012\b\u0010ð\u0001\u001a\u00030Ä\u00012\u0006\u0010\u001d\u001a\u00020\u00152\u0010\u0010&\u001a\f\u0012\u0004\u0012\u00020\b\u0012\u0002\b\u00030\u00142&\u0010ñ\u0001\u001a!\u0012\u0004\u0012\u00020%\u0012\u0017\u0012\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030×\u00010\u00060\u00140\u00142\u0010\b\u0002\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u0006H\u0002\u001aª\u0001\u0010ò\u0001\u001a\u00020)2\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\u0006\u0010\u001d\u001a\u00020\u00152&\u0010ñ\u0001\u001a!\u0012\u0004\u0012\u00020%\u0012\u0017\u0012\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030×\u00010\u00060\u00140\u00142\u0010\u0010ó\u0001\u001a\u000b\u0012\u0007\u0012\u0005\u0018\u00010Ä\u00010\u00062\u0007\u0010\u0095\u0001\u001a\u00020\u00102\u0006\u0010h\u001a\u00020\u00102\u0013\u0010ô\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020)0M2\u0013\u0010õ\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020)0M2\f\u00109\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010ö\u0001\u001a{\u0010÷\u0001\u001a\u00020)2\n\u0010ø\u0001\u001a\u0005\u0018\u00010Ä\u00012\u0007\u0010Á\u0001\u001a\u00020\u00152\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\t\u0010¹\u0001\u001a\u0004\u0018\u00010\b2\u0014\u0010ù\u0001\u001a\u000f\u0012\u0005\u0012\u00030Ä\u0001\u0012\u0004\u0012\u00020\b0M2\f\u00109\u001a\b\u0012\u0004\u0012\u00020)0:2\u0016\u0010Þ\u0001\u001a\u0011\u0012\u0007\u0012\u0005\u0018\u00010Ä\u0001\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010ú\u0001\u001a\u001b\u0010û\u0001\u001a\u00020)2\b\u0010ü\u0001\u001a\u00030ý\u00012\b\u0010ì\u0001\u001a\u00030í\u0001\u001a\u0018\u0010þ\u0001\u001a\u00020)*\u00030ÿ\u00012\b\u0010\u0080\u0002\u001a\u00030\u0081\u0002H\u0002\u001a\u000f\u0010þ\u0001\u001a\u00030\u0081\u0002*\u00030\u0082\u0002H\u0002\u001a\u000f\u0010\u0083\u0002\u001a\u00030\u0084\u0002*\u00030\u0082\u0002H\u0002\u001a6\u0010\u0085\u0002\u001a\u00020)2\u0007\u0010\u008c\u0001\u001a\u00020\b2\u0007\u0010\u008d\u0001\u001a\u00020\b2\u0013\u0010\u0086\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u008f\u0001\u001a7\u0010\u0087\u0002\u001a\u00020)2\u0006\u0010\u0012\u001a\u00020\b2\b\u0010\u0080\u0002\u001a\u00030\u0081\u00022\u0014\u0010\u008e\u0001\u001a\u000f\u0012\u0005\u0012\u00030\u0081\u0002\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u0088\u0002\u001a/\u0010\u0089\u0002\u001a\u00020)2\b\u0010\u008a\u0002\u001a\u00030±\u00012\u0014\u0010\u008b\u0002\u001a\u000f\u0012\u0005\u0012\u00030±\u0001\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u008c\u0002\u001a.\u0010\u008d\u0002\u001a\u00020)2\u0007\u0010\u008a\u0001\u001a\u00020\u00102\b\u0010\u008e\u0002\u001a\u00030\u0084\u00022\u0007\u0010\u008f\u0002\u001a\u00020\u0003H\u0003¢\u0006\u0006\b\u0090\u0002\u0010\u0091\u0002\u001a\u001d\u0010\u0092\u0002\u001a\u00020)2\r\u0010\u0093\u0002\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0002\u0010;\u001a2\u0010\u0094\u0002\u001a\t\u0012\u0005\u0012\u00030±\u00010\u00062\u000e\u0010\u0095\u0002\u001a\t\u0012\u0005\u0012\u00030±\u00010\u00062\u0007\u0010\u0096\u0002\u001a\u00020\u00102\u0007\u0010\u0097\u0002\u001a\u00020\u0010H\u0002\u001a=\u0010\u0098\u0002\u001a\u00020)2\b\u0010\u0099\u0002\u001a\u00030Ý\u00012\f\u00109\u001a\b\u0012\u0004\u0012\u00020)0:2\u0014\u0010Þ\u0001\u001a\u000f\u0012\u0005\u0012\u00030±\u0001\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u009a\u0002\u001a \u0010\u009c\u0002\u001a\u0005\u0018\u00010Ò\u0001*\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\u0007\u0010\u009d\u0002\u001a\u00020\u0015H\u0002\u001a\u0098\u0001\u0010¨\u0001\u001a\t\u0012\u0005\u0012\u00030\u009e\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u00152\u0014\u0010\u009f\u0002\u001a\u000f\u0012\u0004\u0012\u00020\u0015\u0012\u0005\u0012\u00030±\u00010\u00142\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\u0010\u0010&\u001a\f\u0012\u0004\u0012\u00020\b\u0012\u0002\b\u00030\u00142&\u0010ñ\u0001\u001a!\u0012\u0004\u0012\u00020%\u0012\u0017\u0012\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030×\u00010\u00060\u00140\u00142\u001e\u0010W\u001a\u001a\u0012\u0004\u0012\u00020%\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00160\u00140\u0014H\u0002\u001a!\u0010 \u0002\u001a\u00020\\2\u000e\u0010¡\u0002\u001a\t\u0012\u0005\u0012\u00030\u009e\u00020\u00062\u0006\u0010\u001d\u001a\u00020\u0015H\u0002\u001a\u0017\u0010¢\u0002\u001a\u00020\u00032\u0006\u0010R\u001a\u00020\u0010H\u0002¢\u0006\u0003\u0010£\u0002\u001a/\u0010¤\u0002\u001a\u00020)2\u0007\u0010\u008a\u0001\u001a\u00020\u00102\u0007\u0010¥\u0002\u001a\u00020\u000e2\f\u0010]\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010¦\u0002\u001a{\u0010§\u0002\u001a\u00020)2\u0006\u0010\u001d\u001a\u00020\u00152\u0007\u0010¨\u0002\u001a\u00020\u00152\u0007\u0010©\u0002\u001a\u00020\u000e2\u000e\u0010¡\u0002\u001a\t\u0012\u0005\u0012\u00030\u009e\u00020\u00062\u0006\u0010[\u001a\u00020\\2\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\u001a\u0010\u008b\u0002\u001a\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030Ò\u00010\u0006\u0012\u0004\u0012\u00020)0M2\f\u00109\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010ª\u0002\u001a6\u0010«\u0002\u001a\u00030Ä\u00012\b\u0010ø\u0001\u001a\u00030Ä\u00012\b\u0010¬\u0002\u001a\u00030Ä\u00012\u0006\u0010\u001d\u001a\u00020\u00152\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u0006H\u0002\u001a\u001d\u0010\u00ad\u0002\u001a\u00020\b2\b\u0010ø\u0001\u001a\u00030Ä\u00012\b\u0010¬\u0002\u001a\u00030Ä\u0001H\u0002\u001a\u001b\u0010¯\u0002\u001a\u00020)2\b\u0010ü\u0001\u001a\u00030ý\u00012\b\u0010ì\u0001\u001a\u00030í\u0001\u001a\u0096\u0001\u0010°\u0002\u001a\u00020\b2\b\u0010ü\u0001\u001a\u00030ý\u00012\b\u0010ð\u0001\u001a\u00030Ä\u00012\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\u0010\u0010&\u001a\f\u0012\u0004\u0012\u00020\b\u0012\u0002\b\u00030\u00142&\u0010ñ\u0001\u001a!\u0012\u0004\u0012\u00020%\u0012\u0017\u0012\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030×\u00010\u00060\u00140\u00142\u001e\u0010W\u001a\u001a\u0012\u0004\u0012\u00020%\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00160\u00140\u00142\r\u0010±\u0002\u001a\b\u0012\u0004\u0012\u00020s0\u0006H\u0002\u001a6\u0010²\u0002\u001a\u00020)2\u001a\u0010³\u0002\u001a\u0015\u0012\u0011\u0012\u000f\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b0ï\u00010\u00062\u0006\u0010w\u001a\u00020\u0003H\u0003¢\u0006\u0006\b´\u0002\u0010µ\u0002\u001a-\u0010¶\u0002\u001a\u00020)2\u0006\u0010[\u001a\u00020\\2\u0006\u0010.\u001a\u00020/2\f\u0010]\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010·\u0002\u001aD\u0010¸\u0002\u001a\u00020)2\u0007\u0010¹\u0002\u001a\u00020\u00102\b\b\u0002\u0010.\u001a\u00020/2 \u0010º\u0002\u001a\u001b\u0012\u0005\u0012\u00030»\u0002\u0012\u0004\u0012\u00020)0M¢\u0006\u0003\b¼\u0002¢\u0006\u0003\b½\u0002H\u0003¢\u0006\u0003\u0010¾\u0002\u001a.\u0010¿\u0002\u001a\u00020)2\u0006\u0010[\u001a\u00020\\2\n\u0010\u009c\u0002\u001a\u0005\u0018\u00010Ò\u00012\u0006\u0010w\u001a\u00020\u0003H\u0003¢\u0006\u0006\bÀ\u0002\u0010Á\u0002\u001a+\u0010Â\u0002\u001a\u00020)2\u000e\u0010Ã\u0002\u001a\t\u0012\u0005\u0012\u00030×\u00010\u00062\u0007\u0010\u008f\u0002\u001a\u00020\u0003H\u0003¢\u0006\u0006\bÄ\u0002\u0010µ\u0002\u001a\u001c\u0010Æ\u0002\u001a\u00020)2\u0007\u0010Ç\u0002\u001a\u00020\u00102\n\u0010ì\u0001\u001a\u0005\u0018\u00010í\u0001\u001a\u001c\u0010È\u0002\u001a\u00030É\u00022\u0007\u0010Ê\u0002\u001a\u00020\u001f2\u0007\u0010Ë\u0002\u001a\u00020\u0010H\u0002\u001a\u001c\u0010Ì\u0002\u001a\u00020\b2\u0007\u0010Ê\u0002\u001a\u00020\u001f2\b\u0010\u0097\u0002\u001a\u00030É\u0002H\u0002\u001a?\u0010Í\u0002\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u00022\u0007\u0010Ï\u0002\u001a\u00020\b2\u0006\u0010.\u001a\u00020/2\t\b\u0002\u0010Ð\u0002\u001a\u00020\u000e2\t\b\u0002\u0010Ë\u0002\u001a\u00020\u0010H\u0003¢\u0006\u0003\u0010Ñ\u0002\u001a%\u0010Ò\u0002\u001a\u00030É\u00022\u0007\u0010|\u001a\u00030Î\u00022\b\u0010Ó\u0002\u001a\u00030Ô\u00022\u0006\u0010w\u001a\u00020\u0010H\u0002\u001a\u0012\u0010Õ\u0002\u001a\u00020,2\u0007\u0010\u008d\u0001\u001a\u00020,H\u0002\u001a;\u0010×\u0002\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u00022\u0006\u0010`\u001a\u00020a2\u0007\u0010Ø\u0002\u001a\u00020\u000e2\r\u0010Ù\u0002\u001a\b\u0012\u0004\u0012\u00020,0:H\u0003¢\u0006\u0006\bÚ\u0002\u0010Û\u0002\u001aj\u0010Ü\u0002\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u00022\u000e\u0010Ý\u0002\u001a\t\u0012\u0005\u0012\u00030Ô\u00020\u00062\r\u0010Ù\u0002\u001a\b\u0012\u0004\u0012\u00020,0:2\u0011\u0010Þ\u0002\u001a\f\u0012\u0004\u0012\u00020,\u0012\u0002\b\u00030I2\u0007\u0010ß\u0002\u001a\u00020\u000e2\u0015\u0010@\u001a\u0011\u0012\u0005\u0012\u00030Ô\u0002\u0012\u0005\u0012\u00030á\u00020à\u0002H\u0003¢\u0006\u0003\u0010â\u0002\u001a\u0014\u0010\u008f\u0002\u001a\u00020\u0003*\u00030Ô\u0002H\u0002¢\u0006\u0003\u0010ä\u0002\u001a1\u0010å\u0002\u001a\u00020/*\u00020/2\u0007\u0010\u007f\u001a\u00030æ\u00022\u0007\u0010ç\u0002\u001a\u00020,2\u0007\u0010è\u0002\u001a\u00020,2\u0007\u0010é\u0002\u001a\u00020,H\u0002\u001aV\u0010ê\u0002\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u00022\u001e\u0010?\u001a\u001a\u0012\u0004\u0012\u00020%\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00160\u00140\u00142\u0006\u0010E\u001a\u00020\u000e2\u0014\u0010ë\u0002\u001a\u000f\u0012\u0005\u0012\u00030Ù\u0001\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010ì\u0002\u001a'\u0010í\u0002\u001a\u0016\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u0006\u0012\u0005\u0012\u00030î\u00020ï\u00012\b\u0010\u009e\u0001\u001a\u00030ï\u0002H\u0002\u001ap\u0010ð\u0002\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u00022\u001e\u0010?\u001a\u001a\u0012\u0004\u0012\u00020%\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00160\u00140\u00142\u0006\u0010E\u001a\u00020\u000e2\n\u0010ñ\u0002\u001a\u0005\u0018\u00010Ô\u00022\f\u00109\u001a\b\u0012\u0004\u0012\u00020)0:2\u0014\u0010Â\u0001\u001a\u000f\u0012\u0005\u0012\u00030Ô\u0002\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010ò\u0002\u001ap\u0010ó\u0002\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u00022\b\u0010Ó\u0002\u001a\u00030Ô\u00022\n\u0010ô\u0002\u001a\u0005\u0018\u00010×\u00012\u0007\u0010\u007f\u001a\u00030æ\u00022\u0013\u0010õ\u0002\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020)0M2\u0014\u0010ë\u0002\u001a\u000f\u0012\u0005\u0012\u00030Ù\u0001\u0012\u0004\u0012\u00020)0M2\f\u00109\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010ö\u0002\u001a0\u0010÷\u0002\u001a\u00020/*\u00020/2\b\u0010ø\u0002\u001a\u00030ù\u00022\u0006\u0010\u0019\u001a\u00020\u00102\t\b\u0002\u0010ú\u0002\u001a\u00020,H\u0003¢\u0006\u0003\u0010û\u0002\u001a\u001a\u0010ü\u0002\u001a\t\u0012\u0005\u0012\u00030ý\u00020\u00062\b\u0010þ\u0002\u001a\u00030ï\u0002H\u0002\u001a\u001c\u0010ÿ\u0002\u001a\u000b\u0012\u0005\u0012\u00030\u0080\u0003\u0018\u00010\u00062\b\u0010\u0081\u0003\u001a\u00030É\u0002H\u0002\u001a>\u0010\u0082\u0003\u001a\u00030\u0083\u00032\u000e\u0010\u0084\u0003\u001a\t\u0012\u0005\u0012\u00030\u0080\u00030\u00062\u0007\u0010\u0085\u0003\u001a\u00020,2\u0007\u0010\u0086\u0003\u001a\u00020,2\u0007\u0010º\u0001\u001a\u00020,2\u0007\u0010»\u0001\u001a\u00020,H\u0002\u001a,\u0010\u0087\u0003\u001a\u00020\b2\u0007\u0010Ê\u0002\u001a\u00020\u001f2\b\u0010\u0088\u0003\u001a\u00030É\u00022\u000e\u0010\u0084\u0003\u001a\t\u0012\u0005\u0012\u00030\u0080\u00030\u0006H\u0002\u001aL\u0010\u0089\u0003\u001a\u00020)*\u00030»\u00022\b\u0010\u0081\u0003\u001a\u00030É\u00022\u0010\u0010\u008a\u0003\u001a\u000b\u0012\u0005\u0012\u00030\u0080\u0003\u0018\u00010\u00062\u001a\u0010\u008b\u0003\u001a\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030\u0080\u00030\u0006\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u008c\u0003\u001a\n\u0010\u008d\u0003\u001a\u00030á\u0002H\u0002\u001a\u000e\u0010\u008e\u0003\u001a\u00020\b*\u00030Ô\u0002H\u0002\u001a\u0018\u0010\u008f\u0003\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u0002H\u0003¢\u0006\u0003\u0010\u0090\u0003\u001aQ\u0010\u0093\u0003\u001a\u00020)2\u0006\u0010\u0012\u001a\u00020\b2\u0007\u0010\u008d\u0001\u001a\u00020\b2\u0007\u0010\u0094\u0003\u001a\u00020\b2\u0006\u0010.\u001a\u00020/2\t\b\u0002\u0010\u0095\u0003\u001a\u00020\u000e2\u0013\u0010\u008e\u0001\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010\u0096\u0003\u001a\u000f\u0010\u0097\u0003\u001a\u00020)H\u0003¢\u0006\u0003\u0010\u0098\u0003\u001a0\u0010\u0099\u0003\u001a\u00020)2\u0007\u0010|\u001a\u00030Î\u00022\u0007\u0010\u009a\u0003\u001a\u00020\b2\r\u0010\u009b\u0003\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010\u009c\u0003\u001a*\u0010\u009d\u0003\u001a\u00020)2\n\u0010\u009e\u0003\u001a\u0005\u0018\u00010\u009f\u00032\r\u0010\u0096\u0001\u001a\b\u0012\u0004\u0012\u00020)0:H\u0003¢\u0006\u0003\u0010 \u0003\u001a\"\u0010¡\u0003\u001a\u00020)2\b\u0010Ì\u0001\u001a\u00030Í\u00012\u0007\u0010¢\u0003\u001a\u00020\u000eH\u0003¢\u0006\u0003\u0010£\u0003\u001a\u008c\u0001\u0010¤\u0003\u001a\u00020)2\u0006\u0010i\u001a\u00020a2\b\u0010Ç\u0001\u001a\u00030È\u00012\u0012\u0010H\u001a\u000e\u0012\u0004\u0012\u00020,\u0012\u0004\u0012\u00020J0I2\u0007\u0010¥\u0003\u001a\u00020\u00152\u0007\u0010¦\u0003\u001a\u00020\u00102\u0006\u0010B\u001a\u00020C2\u001e\u0010?\u001a\u001a\u0012\u0004\u0012\u00020%\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00160\u00140\u00142\u0006\u0010\u001d\u001a\u00020\u00152\u0007\u0010§\u0003\u001a\u00020\u00152\u0007\u0010¨\u0003\u001a\u00020\u0015H\u0003¢\u0006\u0006\b©\u0003\u0010ª\u0003\u001a;\u0010«\u0003\u001a\u00020)2\u0006\u0010W\u001a\u00020\u000e2\u0007\u0010¬\u0003\u001a\u00020\b2\u0007\u0010¨\u0001\u001a\u00020\b2\u0007\u0010\u00ad\u0003\u001a\u00020,2\u0007\u0010®\u0003\u001a\u00020\u000eH\u0003¢\u0006\u0003\u0010¯\u0003\u001aº\u0001\u0010°\u0003\u001a\u00020)2\u0006\u0010.\u001a\u00020/2\u0007\u0010±\u0003\u001a\u00020\u00152\u0006\u0010\u001d\u001a\u00020\u00152\u000e\u0010´\u0001\u001a\t\u0012\u0005\u0012\u00030±\u00010\u00062&\u0010Ö\u0001\u001a!\u0012\u0004\u0012\u00020%\u0012\u0017\u0012\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030×\u00010\u00060\u00140\u00142\u000e\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u00062\u0007\u0010²\u0003\u001a\u00020\u000e2\r\u0010Õ\u0001\u001a\b\u0012\u0004\u0012\u00020)0:2\u001a\u0010Ó\u0001\u001a\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020)0Ô\u00012\u0014\u0010Ø\u0001\u001a\u000f\u0012\u0005\u0012\u00030Ù\u0001\u0012\u0004\u0012\u00020)0MH\u0003¢\u0006\u0003\u0010³\u0003\u001a\u0014\u0010¸\u0003\u001a\u00030¹\u00032\b\u0010º\u0003\u001a\u00030»\u0003H\u0002\u001a(\u0010¼\u0003\u001a\u00020)2\u0007\u0010½\u0003\u001a\u00020\u00102\u000e\u0010¾\u0003\u001a\t\u0012\u0004\u0012\u00020,0¿\u0003H\u0003¢\u0006\u0003\u0010À\u0003\u001a \u0010Á\u0003\u001a\u00020/*\u00020/2\b\u0010Ì\u0001\u001a\u00030Í\u00012\u0007\u0010Â\u0003\u001a\u00020\u0010H\u0002\u001av\u0010Ã\u0003\u001a\u00020)2\u0007\u0010½\u0003\u001a\u00020\u00102\u0007\u0010Ä\u0003\u001a\u00020\u00152\u0007\u0010\u008c\u0001\u001a\u00020\b2\u0007\u0010Å\u0003\u001a\u00020\u000e2\u0007\u0010Æ\u0003\u001a\u00020\u000e2\u0007\u0010²\u0003\u001a\u00020\u000e2\u0012\u00105\u001a\u000e\u0012\u0004\u0012\u00020,\u0012\u0004\u0012\u00020J0I2\u0012\u0010T\u001a\u000e\u0012\u0004\u0012\u00020,\u0012\u0004\u0012\u00020J0I2\u0007\u0010®\u0003\u001a\u00020,H\u0003¢\u0006\u0003\u0010Ç\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0010\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0004\"\u0014\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0010\u0010\t\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0004\"\u0014\u0010o\u001a\b\u0012\u0004\u0012\u00020\b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0014\u0010p\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0010\u0010q\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0004\"\u0015\u0010\u00ad\u0001\u001a\b\u0012\u0004\u0012\u00020\b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0015\u0010¿\u0001\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0015\u0010à\u0001\u001a\b\u0012\u0004\u0012\u00020\b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"9\u0010ä\u0001\u001a\u0005\u0018\u00010ã\u00012\n\u0010â\u0001\u001a\u0005\u0018\u00010ã\u00018B@BX\u0082\u008e\u0002¢\u0006\u0018\n\u0006\bé\u0001\u0010ê\u0001\u001a\u0006\bå\u0001\u0010æ\u0001\"\u0006\bç\u0001\u0010è\u0001\"\u0015\u0010\u009b\u0002\u001a\b\u0012\u0004\u0012\u00020\b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0011\u0010®\u0002\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000\" \u0010Å\u0002\u001a\u0013\u0012\u0007\u0012\u0005\u0018\u00010ã\u0001\u0012\u0004\u0012\u00020)\u0018\u00010MX\u0082\u000e¢\u0006\u0002\n\u0000\"\u000f\u0010Ö\u0002\u001a\u00020,X\u0082T¢\u0006\u0002\n\u0000\"\u0015\u0010ã\u0002\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0011\u0010\u0091\u0003\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0004\"\u0011\u0010\u0092\u0003\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0004\"\u0015\u0010´\u0003\u001a\b\u0012\u0004\u0012\u00020\b0\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0015\u0010µ\u0003\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0015\u0010¶\u0003\u001a\b\u0012\u0004\u0012\u00020\u00030\u0006X\u0082\u0004¢\u0006\u0002\n\u0000\"\u001b\u0010·\u0003\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020,0\u00060\u0006X\u0082\u0004¢\u0006\u0002\n\u0000²\u0006\u0013\u0010\u001d\u001a\u000b \u009d\u0001*\u0004\u0018\u00010\u00150\u0015X\u008a\u008e\u0002²\u0006\u000b\u0010Ð\u0001\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000e\u0010È\u0003\u001a\u0005\u0018\u00010Ý\u0001X\u008a\u008e\u0002²\u0006\u000b\u0010\u0095\u0001\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\n\u0010h\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010É\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010Ê\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000e\u0010Ë\u0003\u001a\u0005\u0018\u00010Ù\u0001X\u008a\u008e\u0002²\u0006\u000b\u0010Ì\u0003\u001a\u00020\bX\u008a\u008e\u0002²\u0006\n\u0010D\u001a\u00020\bX\u008a\u008e\u0002²\u0006\n\u0010N\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\n\u0010E\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010©\u0002\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\r\u0010Í\u0003\u001a\u0004\u0018\u00010\u0015X\u008a\u008e\u0002²\u0006\u0012\u0010Ñ\u0001\u001a\t\u0012\u0005\u0012\u00030Ò\u00010\u0006X\u008a\u008e\u0002²\u0006\u000b\u0010Î\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u0012\u0010Ï\u0003\u001a\t\u0012\u0005\u0012\u00030\u009e\u00020\u0006X\u008a\u0084\u0002²\u0006\u000b\u0010Ð\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010Ñ\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000e\u0010Ò\u0003\u001a\u0005\u0018\u00010Ó\u0003X\u008a\u008e\u0002²\u0006\u000b\u0010®\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010Ô\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010Õ\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010Ö\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010×\u0003\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010Ø\u0003\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010Ù\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010Ê\u0001\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010Ú\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\n\u0010F\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010Â\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010Û\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000e\u0010Ü\u0003\u001a\u0005\u0018\u00010Ó\u0003X\u008a\u008e\u0002²\u0006\u000b\u0010Ý\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010Þ\u0003\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010\u0093\u0002\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010ß\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010à\u0003\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010á\u0003\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010â\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010ã\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010ä\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010ç\u0002\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010å\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010æ\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010ç\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000e\u0010è\u0003\u001a\u0005\u0018\u00010Ó\u0003X\u008a\u008e\u0002²\u0006\u000e\u0010é\u0003\u001a\u0005\u0018\u00010Ó\u0003X\u008a\u008e\u0002²\u0006\u000e\u0010ê\u0003\u001a\u0005\u0018\u00010Ó\u0003X\u008a\u008e\u0002²\u0006\u000b\u0010ë\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010ì\u0003\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010í\u0003\u001a\u00020\u000eX\u008a\u0084\u0002²\u0006\u000b\u0010\u0094\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010î\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010ï\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0091\u0001\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010ð\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010ñ\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u0014\u0010ò\u0003\u001a\u000b \u009d\u0001*\u0004\u0018\u00010\b0\bX\u008a\u008e\u0002²\u0006\u000b\u0010±\u0003\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010ó\u0003\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010ô\u0003\u001a\u00020\bX\u008a\u008e\u0002²\u0006\n\u0010x\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010õ\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010ö\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\f\u0010÷\u0003\u001a\u00030ø\u0003X\u008a\u008e\u0002²\u0006\u000b\u0010\u0088\u0001\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010ù\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u0012\u0010ú\u0003\u001a\t\u0012\u0005\u0012\u00030±\u00010\u0006X\u008a\u008e\u0002²\u0006\u000b\u0010û\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010ü\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0088\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010ý\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010þ\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010ÿ\u0003\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010ô\u0001\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010\u0080\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0081\u0004\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010\u0082\u0004\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010\u0083\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u0084\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u0085\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u0086\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u0087\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u0088\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u0089\u0004\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\n\u00105\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u008a\u0004\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000e\u0010\u008b\u0004\u001a\u0005\u0018\u00010É\u0002X\u008a\u008e\u0002²\u0006\u000b\u0010\u008c\u0004\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010\u008d\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u008e\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\f\u0010ú\u0003\u001a\u00030Ä\u0001X\u008a\u008e\u0002²\u0006\u000b\u0010\u0095\u0002\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010\u009d\u0002\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010\u008f\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010\u0090\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0091\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0092\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000e\u0010Ç\u0002\u001a\u0005\u0018\u00010Ä\u0001X\u008a\u008e\u0002²\u0006\u000b\u0010\u0093\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u0011\u0010\u0094\u0004\u001a\b\u0012\u0004\u0012\u00020)0:X\u008a\u0084\u0002²\u0006\u000b\u0010î\u0003\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010\u0095\u0004\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\f\u0010\u008a\u0002\u001a\u00030±\u0001X\u008a\u008e\u0002²\u0006\u000b\u0010\u0096\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010\u0097\u0004\u001a\u00020\u0015X\u008a\u008e\u0002²\u0006\u000b\u0010´\u0001\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010\u0098\u0004\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010\u0099\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0095\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010\u009a\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u009b\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\n\u0010b\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u009c\u0004\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010\u009d\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\u000b\u0010\u009e\u0004\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u0016\u0010\u009f\u0004\u001a\r\u0012\u0007\u0012\u0005\u0018\u00010ï\u0002\u0018\u00010\u0006X\u008a\u008e\u0002²\u0006\u000e\u0010\u0081\u0003\u001a\u0005\u0018\u00010É\u0002X\u008a\u008e\u0002²\u0006\u000b\u0010 \u0004\u001a\u00020,X\u008a\u008e\u0002²\u0006\r\u0010¡\u0004\u001a\u0004\u0018\u00010\u0010X\u008a\u008e\u0002²\u0006\u000e\u0010¢\u0004\u001a\u0005\u0018\u00010Ó\u0003X\u008a\u008e\u0002²\u0006\u000b\u0010£\u0004\u001a\u00020,X\u008a\u008e\u0002²\u0006\u000b\u0010¤\u0004\u001a\u00020,X\u008a\u008e\u0002²\u0006\f\u0010¥\u0004\u001a\u00030¦\u0004X\u008a\u008e\u0002²\u0006\u000b\u0010§\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010ö\u0003\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\r\u0010õ\u0002\u001a\u0004\u0018\u00010\bX\u008a\u008e\u0002²\u0006\u000b\u0010Å\u0001\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010¨\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0090\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010©\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010ª\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010«\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010¬\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010\u00ad\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010®\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\r\u0010¯\u0004\u001a\u0004\u0018\u00010\bX\u008a\u008e\u0002²\u0006\u000b\u0010\u0091\u0001\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010\u009a\u0003\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010\u009d\u0002\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010¯\u0001\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010°\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000e\u0010\u009e\u0003\u001a\u0005\u0018\u00010\u009f\u0003X\u008a\u008e\u0002²\u0006\u001f\u0010±\u0004\u001a\u0016\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u0006\u0012\u0005\u0012\u00030î\u00020ï\u0001X\u008a\u008e\u0002²\u0006\u000b\u0010²\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010³\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u000b\u0010´\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0096\u0004\u001a\u00020\bX\u008a\u008e\u0002²\u0006\u0014\u0010µ\u0004\u001a\u000b\u0012\u0005\u0012\u00030\u0080\u0003\u0018\u00010\u0006X\u008a\u008e\u0002²\u0006\u000e\u0010¶\u0004\u001a\u0005\u0018\u00010É\u0002X\u008a\u008e\u0002²\u0006\u0014\u0010·\u0004\u001a\u000b\u0012\u0005\u0012\u00030ý\u0002\u0018\u00010\u0006X\u008a\u0084\u0002²\u0006\f\u0010¸\u0004\u001a\u00030¦\u0004X\u008a\u008e\u0002²\u0006\u0012\u0010\u0084\u0003\u001a\t\u0012\u0005\u0012\u00030\u0080\u00030\u0006X\u008a\u008e\u0002²\u0006\u000b\u0010¹\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010º\u0004\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010\u0095\u0001\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010¨\u0003\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\u000b\u0010»\u0004\u001a\u00020,X\u008a\u0084\u0002²\u0006\n\u0010&\u001a\u00020\u000eX\u008a\u008e\u0002²\u0006\u000b\u0010¼\u0004\u001a\u00020\u000eX\u008a\u008e\u0002"}, d2 = {"displayFace", "Landroidx/compose/ui/text/font/FontFamily;", "gray", "Landroidx/compose/ui/graphics/Color;", "J", "palette", "", "legend", "", "shortRun", "valid", "", "(Ljava/lang/Double;)Ljava/lang/Double;", "matchesWeek", "", "type", "", "sport", "title", "readDays", "", "Ljava/time/LocalDate;", "Lexplorer/DayRuns;", "cache", "Lexplorer/WorkoutCache;", "index", "Lexplorer/MonthIndex;", "zone", "Ljava/time/ZoneId;", "today", "archive", "Ljava/io/File;", "(Lexplorer/WorkoutCache;Lexplorer/MonthIndex;Ljava/time/ZoneId;Ljava/time/LocalDate;Ljava/io/File;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "syncMonth", "repo", "Lexplorer/SamsungHealthRepository;", "month", "Ljava/time/YearMonth;", "manual", "(Lexplorer/WorkoutCache;Lexplorer/SamsungHealthRepository;Ljava/time/YearMonth;Ljava/time/LocalDate;Ljava/time/ZoneId;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "Label", "", "text", "size", "", "color", "modifier", "Landroidx/compose/ui/Modifier;", "display", "Label-T042LqI", "(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V", "pulse", "Landroid/view/View;", "tick", "selectionTick", "actionTap", "YearScreen", "close", "Lkotlin/Function0;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "HeatGrid", "rim", "months", "loaded", "previews", "Lexplorer/PreviewState;", "weeks", "Landroidx/compose/foundation/lazy/LazyListState;", "status", "busy", "hidden", "scatter", "fold", "Landroidx/compose/animation/core/Animatable;", "Landroidx/compose/animation/core/AnimationVector1D;", "targetRow", "openWeek", "Lkotlin/Function1;", "retry", "HeatGrid-XdJUo5Q", "(Ljava/time/LocalDate;JLjava/util/List;Ljava/util/Map;Lexplorer/PreviewState;Landroidx/compose/foundation/lazy/LazyListState;Ljava/lang/String;ZZLkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V", "fmt", "n", "(Ljava/lang/Double;)Ljava/lang/String;", "clock", "panels", "Lexplorer/RunMetricPanel;", "runs", "Lexplorer/Effort;", "", "Metrics", "stats", "Lexplorer/Consistency;", "show", "count", "partial", "width", "Landroidx/compose/ui/unit/Dp;", "exiting", "arriving", "fallHeight", "Metrics-DQFIw2A", "(Lexplorer/Consistency;Lkotlin/jvm/functions/Function0;Ljava/util/List;Ljava/util/List;Ljava/util/Set;IZFZZFLandroidx/compose/runtime/Composer;II)V", "cardMotion", "slot", "height", "(IZZFLandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/Modifier;", "StatCard", "p", "motion", "(Lexplorer/RunMetricPanel;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V", "events", "lengths", "surface", "decodeAim", "Lexplorer/RunAim;", "line", "GoalPlus", "description", "tint", "action", "GoalPlus-lPaDLhM", "(FLjava/lang/String;JLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V", "GoalShelf", "book", "Lexplorer/GoalBook;", "active", "flight", "GoalShelf-942rkJo", "(Lexplorer/GoalBook;Ljava/util/List;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "GoalWidget", "g", "side", "GoalWidget-TDGSqEk", "(Lexplorer/RunAim;Ljava/util/List;FLandroidx/compose/runtime/Composer;I)V", "parseGoalTime", "raw", "(Ljava/lang/String;)Ljava/lang/Double;", "number", "GoalField", "label", "value", "change", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "GoalAction", "name", "(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "Choices", "options", "selected", "choose", "(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "SetupGoal", "(Lexplorer/GoalBook;ILandroidx/compose/runtime/Composer;I)V", "GoalOverlay", "(Lexplorer/GoalBook;Ljava/util/List;Landroidx/compose/runtime/Composer;I)V", "stamp", "kotlin.jvm.PlatformType", "r", "Lexplorer/GoalSample;", "revealPart", "progress", "delay", "GoalDetail", "add", "(Lexplorer/RunAim;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "trend", "Lexplorer/GoalTrend;", "history", "", "GoalInsights", "GoalInsights-TDGSqEk", "(Lexplorer/GoalBook;Ljava/util/List;FLandroidx/compose/runtime/Composer;I)V", "training", "kmText", "km", "readSession", "Lexplorer/WeekSession;", "legacy", "weekSummary", "days", "ticketWave", "Landroidx/compose/ui/graphics/drawscope/DrawScope;", "hold", "elapsed", "undo", "w", "h", "race", "raceWave", "phase", "ticketColors", "WeeklyPlan", "monday", "saved", "program", "Lexplorer/Program;", "editing", "visible", "bounds", "Lexplorer/TrainingBounds;", "tickets", "mirrorWeek", "posterMode", "pager", "Landroidx/compose/foundation/pager/PagerState;", "anchor", "running", "revision", "breaks", "Lexplorer/BreakDays;", "recover", "Lkotlin/Function2;", "marked", "recordings", "Lexplorer/SessionRef;", "openRecord", "Lexplorer/WeeklyRecord;", "readWeek", "edit", "detail", "Lexplorer/DayEdit;", "save", "(Lexplorer/Consistency;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Lexplorer/Program;ZZLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/util/List;ZZLandroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Lexplorer/Program;ILjava/util/List;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;III)V", "codes", "parseProgram", "<set-?>", "Landroid/net/Uri;", "pickedFile", "getPickedFile", "()Landroid/net/Uri;", "setPickedFile", "(Landroid/net/Uri;)V", "pickedFile$delegate", "Landroidx/compose/runtime/MutableState;", "receivePlan", "intent", "Landroid/content/Intent;", "planProgress", "Lkotlin/Pair;", "plan", "records", "PlanLibrary", "plans", "open", "activate", "(Ljava/util/List;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/List;IILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "ProgramEditor", "old", "export", "(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "writePlanGuide", "ctx", "Landroid/content/Context;", "leg", "Landroid/util/JsonWriter;", "part", "Lexplorer/Leg;", "Landroid/util/JsonReader;", "circuit", "Lexplorer/Circuit;", "Adjust", "step", "LegControls", "(Ljava/lang/String;Lexplorer/Leg;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "WorkoutBlocks", "item", "update", "(Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "SetDetails", "group", "ink", "SetDetails-XO-JAsU", "(ILexplorer/Circuit;JLandroidx/compose/runtime/Composer;I)V", "ClearPlanButton", "clear", "swapDays", "week", "a", "b", "SingleWorkoutEditor", "request", "(Lexplorer/DayEdit;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "reasons", "pause", "day", "Lexplorer/LogDay;", "schedule", "consistency", "log", "streakColor", "(I)J", "StreakChip", "frozen", "(IZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "Recovery", "initial", "focusBreak", "(Ljava/time/LocalDate;Ljava/time/LocalDate;ZLjava/util/List;Lexplorer/Consistency;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "revise", "next", "comparison", "recoveryFile", "saveRecovery", "exportRecovery", "goals", "StreakNumbers", "entries", "StreakNumbers-RPmYEkk", "(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V", "TrainingSummary", "(Lexplorer/Consistency;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "MotionSection", "order", "content", "Landroidx/compose/foundation/layout/ColumnScope;", "Landroidx/compose/runtime/Composable;", "Lkotlin/ExtensionFunctionType;", "(ILandroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V", "FireHero", "FireHero-XO-JAsU", "(Lexplorer/Consistency;Lexplorer/BreakDays;JLandroidx/compose/runtime/Composer;I)V", "RecordedSummary", "matches", "RecordedSummary-RPmYEkk", "pickedRacePhoto", "racePhotoResult", "result", "raceBitmap", "Landroid/graphics/Bitmap;", "file", "limit", "saveImage", "RaceImage", "Lexplorer/RaceBook;", "key", "fit", "(Lexplorer/RaceBook;Ljava/lang/String;Landroidx/compose/ui/Modifier;ZILandroidx/compose/runtime/Composer;II)V", "racePoster", "f", "Lexplorer/Finish;", "glassEase", "RACE_CARD_STRIDE", "RaceShelf", "showYear", "departure", "RaceShelf-uFdPcIQ", "(Lexplorer/RaceBook;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "RaceReel", "cards", "slide", "changing", "", "Lexplorer/RaceGlass;", "(Lexplorer/RaceBook;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ZLjava/util/Map;Landroidx/compose/runtime/Composer;I)V", "raceInks", "(Lexplorer/Finish;)J", "posterMotion", "Lexplorer/TicketFlight;", "dx", "dy", "tilt", "RacePage", "record", "(Lexplorer/RaceBook;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "raceDetails", "", "Lexplorer/Run;", "RaceEditor", "original", "(Lexplorer/RaceBook;Ljava/util/Map;ZLexplorer/Finish;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "RacePoster", "ref", "zoom", "(Lexplorer/RaceBook;Lexplorer/Finish;Lexplorer/SessionRef;Lexplorer/TicketFlight;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "raceDrift", "scroll", "Landroidx/compose/foundation/ScrollState;", "depth", "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/ScrollState;IFLandroidx/compose/runtime/Composer;II)Landroidx/compose/ui/Modifier;", "raceKm", "Lexplorer/RaceKm;", "run", "findPanel", "Lexplorer/BibPoint;", "image", "bibPath", "Landroid/graphics/Path;", "points", "x", "y", "writeBib", "source", "BibEditor", "guess", "accept", "(Landroidx/compose/foundation/layout/ColumnScope;Landroid/graphics/Bitmap;Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "addRaceGlass", "eventKind", "RaceSummary", "(Lexplorer/RaceBook;Landroidx/compose/runtime/Composer;I)V", "ticketOrange", "ticketGray", "TicketField", "hint", "locked", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V", "Perforation", "(Landroidx/compose/runtime/Composer;I)V", "TicketBib", "bib", "upload", "(Lexplorer/RaceBook;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "TicketBarcode", "link", "Ljava/time/Instant;", "(Ljava/time/Instant;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "TrainingSections", "enabled", "(Landroidx/compose/foundation/pager/PagerState;ZLandroidx/compose/runtime/Composer;I)V", "TrainingFold", "shown", "row", "first", "last", "TrainingFold-Z3Oy47U", "(FLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/time/LocalDate;ILandroidx/compose/foundation/lazy/LazyListState;Ljava/util/Map;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroidx/compose/runtime/Composer;I)V", "TrainingSubtitle", "weekly", "font", "expanded", "(ZLjava/lang/String;Ljava/lang/String;FZLandroidx/compose/runtime/Composer;I)V", "PosterWeek", "start", "live", "(Landroidx/compose/ui/Modifier;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;Ljava/util/List;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "posterWords", "posterInk", "posterPaper", "posterWidths", "posterGlyph", "Landroidx/compose/ui/graphics/Path;", "letter", "", "PosterWord", "i", "press", "Landroidx/compose/runtime/State;", "(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/Composer;I)V", "paperEdge", "page", "PosterNotes", "date", "rest", "current", "(ILjava/time/LocalDate;Ljava/lang/String;ZZZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;FLandroidx/compose/runtime/Composer;I)V", "singleDay", "editWeek", "connected", "weeklyRecord", "weeklyText", "recovery", "markRevision", "journal", "primary", "position", "movement", "Lkotlinx/coroutines/Job;", "kick", "foreground", "lastRetry", "folded", "folding", "weekMounted", "away", "cursor", "periodJob", "raceAway", "racing", "goalsIn", "movingGoals", "headerClear", "departing", "opacity", "grid", "pull", "liftDepth", "twist", "landing", "xJob", "yJob", "spread", "settled", "more", "fill", "sample", "kind", "event", "target", "unit", "error", "entry", "closing", "panelOrigin", "Landroidx/compose/ui/geometry/Offset;", "invalid", "draft", "jump", "saving", "morph", "pressedDay", "compression", "manualDone", "charge", "shake", "push", "lag", "lift", "rimPull", "corePull", "trailPull", "burst", "focus", "art", "drag", "adjusting", "reviewing", "errorText", "confirm", "leaving", "commitOnExit", "help", "onClear", "warning", "message", "from", "reason", "ongoing", "form", "rules", "sectionY", "reveal", "textHeight", "readings", "direction", "outgoing", "job", "pos", "speed", "screen", "Landroidx/compose/ui/geometry/Rect;", "adding", "mounted", "removing", "failed", "showStats", "wave", "startText", "city", "category", "time", "extra", "choosing", "filter", "working", "outline", "crop", "splits", "origin", "preview", "showingRuns", "pressure", "held"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
public final class YearKt {
    private static final float RACE_CARD_STRIDE = 1.205f;
    private static final List<String> codes;
    private static final List<String> events;
    private static final List<String> legend;
    private static final List<Double> lengths;
    private static final List<Color> palette;
    private static final MutableState pickedFile$delegate;
    private static Function1<? super Uri, Unit> pickedRacePhoto;
    private static final List<Color> posterInk;
    private static final List<Color> posterPaper;
    private static final List<List<Float>> posterWidths;
    private static final List<String> posterWords;
    private static final List<Color> raceInks;
    private static final List<String> reasons;
    private static String recoveryFile;
    private static final long shortRun;
    private static final long surface;
    private static final List<Color> ticketColors;
    private static final long ticketGray;
    private static final long ticketOrange;
    private static final List<String> training;
    private static final FontFamily displayFace = FontFamilyKt.FontFamily(new Font[]{FontKt.Font-YpTlLL0$default(2131034112, (FontWeight) null, 0, 0, 14, (Object) null)});
    private static final long gray = ColorKt.Color(4288256415L);

    /* compiled from: Year.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt", f = "Year.kt", i = {1, 1, 1, 1, 1, 1}, l = {106, 110, 112}, m = "syncMonth", n = {"cache", "month", "today", "prior", "since", "fresh"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
    /* renamed from: explorer.YearKt$syncMonth$1, reason: invalid class name and case insensitive filesystem */
    static final class C00701 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        C00701(Continuation<? super C00701> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return YearKt.syncMonth(null, null, null, null, null, false, (Continuation) this);
        }
    }

    static {
        Iterable $this$map$iv = CollectionsKt.listOf(new Long[]{4294958886L, 4294946309L, 4294924040L, 4294125334L, 4287501367L});
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Object item$iv$iv : $this$map$iv) {
            long it = ((Number) item$iv$iv).longValue();
            destination$iv$iv.add(Color.box-impl(ColorKt.Color(it)));
        }
        palette = (List) destination$iv$iv;
        legend = CollectionsKt.listOf(new String[]{"1–3", "3–5", "5–10", "10–15", "15+"});
        shortRun = ColorKt.Color(4294964136L);
        events = CollectionsKt.listOf(new String[]{"5K", "10K", "HM", "FM"});
        lengths = CollectionsKt.listOf(new Double[]{Double.valueOf(5000.0d), Double.valueOf(10000.0d), Double.valueOf(21097.5d), Double.valueOf(42195.0d)});
        surface = ColorKt.Color(4279834908L);
        training = CollectionsKt.listOf(new String[]{"Rest day", "Easy run", "Long run", "Tempo run", "Intervals", "Upper body", "Lower body", "PB attempt", "Race", "Strength", "Run"});
        Iterable $this$map$iv2 = CollectionsKt.listOf(new Long[]{4281808700L, 4294958886L, 4294943498L, 4294935346L, 4294948391L, 4291161415L, 4292802667L, 4294930736L, 4294927657L, 4291292504L, 4294954290L});
        Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv2, 10));
        for (Object item$iv$iv2 : $this$map$iv2) {
            long it2 = ((Number) item$iv$iv2).longValue();
            destination$iv$iv2.add(Color.box-impl(ColorKt.Color(it2)));
        }
        ticketColors = (List) destination$iv$iv2;
        codes = CollectionsKt.listOf(new String[]{"rest", "easy", "long", "tempo", "intervals", "upper", "lower", "pb", "race", "strength", "run"});
        pickedFile$delegate = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
        reasons = CollectionsKt.listOf(new String[]{"Sick", "Injury", "Travel", "Recovery", "Personal"});
        Iterable $this$map$iv3 = CollectionsKt.listOf(new Long[]{4294927131L, 4294956344L, 4294927790L, 4283479551L, 4290218751L, 4283753662L, 4294931052L});
        Collection destination$iv$iv3 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv3, 10));
        for (Object item$iv$iv3 : $this$map$iv3) {
            long it3 = ((Number) item$iv$iv3).longValue();
            destination$iv$iv3.add(Color.box-impl(ColorKt.Color(it3)));
        }
        raceInks = (List) destination$iv$iv3;
        ticketOrange = ColorKt.Color(4294926869L);
        ticketGray = ColorKt.Color(4291019724L);
        posterWords = CollectionsKt.listOf(new String[]{"MON", "TUE", "WED", "THU", "FRI", "SATUR", "SUN"});
        Iterable $this$map$iv4 = CollectionsKt.listOf(new Long[]{4290770432L, 4278802618L, 4292203475L, 4285073853L, 4285008319L, 4294176223L, 4278802618L});
        Collection destination$iv$iv4 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv4, 10));
        for (Object item$iv$iv4 : $this$map$iv4) {
            long it4 = ((Number) item$iv$iv4).longValue();
            destination$iv$iv4.add(Color.box-impl(ColorKt.Color(it4)));
        }
        posterInk = (List) destination$iv$iv4;
        Iterable $this$map$iv5 = CollectionsKt.listOf(new Long[]{4294132114L, 4291032320L, 4280163100L, 4293695884L, 4294918400L, 4286631908L, 4278190080L});
        Collection destination$iv$iv5 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv5, 10));
        for (Object item$iv$iv5 : $this$map$iv5) {
            long it5 = ((Number) item$iv$iv5).longValue();
            destination$iv$iv5.add(Color.box-impl(ColorKt.Color(it5)));
        }
        posterPaper = (List) destination$iv$iv5;
        posterWidths = CollectionsKt.listOf(new List[]{CollectionsKt.listOf(new Float[]{Float.valueOf(0.28f), Float.valueOf(0.47f), Float.valueOf(0.25f)}), CollectionsKt.listOf(new Float[]{Float.valueOf(0.44f), Float.valueOf(0.25f), Float.valueOf(0.31f)}), CollectionsKt.listOf(new Float[]{Float.valueOf(0.39f), Float.valueOf(0.22f), Float.valueOf(0.39f)}), CollectionsKt.listOf(new Float[]{Float.valueOf(0.38f), Float.valueOf(0.24f), Float.valueOf(0.38f)}), CollectionsKt.listOf(new Float[]{Float.valueOf(0.38f), Float.valueOf(0.43f), Float.valueOf(0.19f)}), CollectionsKt.listOf(new Float[]{Float.valueOf(0.23f), Float.valueOf(0.2f), Float.valueOf(0.14f), Float.valueOf(0.26f), Float.valueOf(0.17f)}), CollectionsKt.listOf(new Float[]{Float.valueOf(0.28f), Float.valueOf(0.22f), Float.valueOf(0.5f)})});
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Double valid(Double $this$valid) {
        if ($this$valid == null) {
            return null;
        }
        double it = $this$valid.doubleValue();
        if (((Math.abs(it) > Double.MAX_VALUE ? 1 : (Math.abs(it) == Double.MAX_VALUE ? 0 : -1)) <= 0) && it > 0.0d) {
            return $this$valid;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean matchesWeek(int type, String sport, String title) {
        boolean strength = type == 5 || type == 6 || type == 9;
        switch (sport.hashCode()) {
            case -2026200673:
                if (!sport.equals("RUNNING")) {
                    return false;
                }
                break;
            case -1586487546:
                if (!sport.equals("TREADMILL")) {
                    return false;
                }
                break;
            case -83499381:
                if (!sport.equals("TRACK_RUNNING")) {
                    return false;
                }
                break;
            case 75532016:
                if (!sport.equals("OTHER")) {
                    return false;
                }
                if (strength || type == 0) {
                    return !StringsKt.equals(title != null ? StringsKt.trim(title).toString() : null, "Other workout (auto)", true);
                }
                return false;
            default:
                return false;
        }
        return !strength;
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Ljava/time/LocalDate;", "Lexplorer/DayRuns;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$readDays$2", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$readDays$2, reason: invalid class name and case insensitive filesystem */
    static final class C00672 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Map<LocalDate, ? extends DayRuns>>, Object> {
        final /* synthetic */ File $archive;
        final /* synthetic */ WorkoutCache $cache;
        final /* synthetic */ MonthIndex $index;
        final /* synthetic */ LocalDate $today;
        final /* synthetic */ ZoneId $zone;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00672(MonthIndex monthIndex, File file, ZoneId zoneId, LocalDate localDate, WorkoutCache workoutCache, Continuation<? super C00672> continuation) {
            super(2, continuation);
            this.$index = monthIndex;
            this.$archive = file;
            this.$zone = zoneId;
            this.$today = localDate;
            this.$cache = workoutCache;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> c00672 = new C00672(this.$index, this.$archive, this.$zone, this.$today, this.$cache, continuation);
            c00672.L$0 = obj;
            return c00672;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Map<LocalDate, DayRuns>> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) {
            ArrayList arrayList;
            List summaries;
            ObjectOutputStream objectOutputStream;
            Object obj2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    Object $result = obj;
                    CoroutineScope $this$withContext = (CoroutineScope) this.L$0;
                    Iterable $this$filterTo$iv$iv = this.$index.getSessions();
                    ZoneId zoneId = this.$zone;
                    LocalDate localDate = this.$today;
                    Collection destination$iv$iv = new ArrayList();
                    Iterator it = $this$filterTo$iv$iv.iterator();
                    while (true) {
                        int i = 0;
                        if (!it.hasNext()) {
                            List refs = (List) destination$iv$iv;
                            File file = new File(this.$archive.getParentFile(), this.$archive.getName() + ".summary1");
                            String stamp = new StringBuilder().append(this.$archive.lastModified()).append('/').append(this.$archive.length()).append('/').append(this.$zone).append('/').append(refs.hashCode()).toString();
                            try {
                                objectOutputStream = new ObjectInputStream(new BufferedInputStream(new FileInputStream(file)));
                                try {
                                    ObjectInputStream input = objectOutputStream;
                                    if (Intrinsics.areEqual(input.readUTF(), stamp)) {
                                        int size = refs.size();
                                        ArrayList arrayList2 = new ArrayList(size);
                                        while (i < size) {
                                            arrayList2.add((Effort) input.readObject());
                                            i++;
                                        }
                                        arrayList = arrayList2;
                                    } else {
                                        arrayList = null;
                                    }
                                    CloseableKt.closeFinally(objectOutputStream, (Throwable) null);
                                } finally {
                                }
                            } catch (Exception e) {
                                arrayList = null;
                            }
                            List saved = arrayList;
                            if (saved == null) {
                                List $this$map$iv = refs;
                                WorkoutCache workoutCache = this.$cache;
                                Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
                                for (Object item$iv$iv : $this$map$iv) {
                                    SessionRef ref = (SessionRef) item$iv$iv;
                                    CoroutineScopeKt.ensureActive($this$withContext);
                                    Run r = workoutCache.detail(ref).getRun();
                                    destination$iv$iv2.add(r != null ? new Effort(ref.getStart(), YearKt.valid(Boxing.boxDouble(r.getDuration().toMillis() / 1000.0d)), YearKt.valid(r.getMeters()), YearKt.valid(r.getMeanHr()), YearKt.valid(r.getMaxHr()), YearKt.valid(r.getVo2Max()), YearKt.valid(r.getMeanCadence()), YearKt.valid(Boxing.boxDouble(r.getKcal()))) : null);
                                }
                                summaries = (List) destination$iv$iv2;
                            } else {
                                summaries = saved;
                            }
                            if (saved == null) {
                                try {
                                    File tmp = new File(file.getPath() + ".tmp");
                                    objectOutputStream = new ObjectOutputStream(new BufferedOutputStream(new FileOutputStream(tmp)));
                                    try {
                                        ObjectOutputStream out = objectOutputStream;
                                        out.writeUTF(stamp);
                                        Iterable $this$forEach$iv = summaries;
                                        for (Object element$iv : $this$forEach$iv) {
                                            Effort it2 = (Effort) element$iv;
                                            out.writeObject(it2);
                                        }
                                        Unit unit = Unit.INSTANCE;
                                        CloseableKt.closeFinally(objectOutputStream, (Throwable) null);
                                        tmp.renameTo(file);
                                    } finally {
                                        try {
                                            throw th;
                                        } finally {
                                        }
                                    }
                                } catch (IOException e2) {
                                }
                            }
                            Iterable $this$groupByTo$iv$iv = CollectionsKt.getIndices(refs);
                            ZoneId zoneId2 = this.$zone;
                            Map destination$iv$iv3 = new LinkedHashMap();
                            for (Object element$iv$iv : $this$groupByTo$iv$iv) {
                                int it3 = ((Number) element$iv$iv).intValue();
                                LocalDate localDate2 = ((SessionRef) refs.get(it3)).getStart().atZone(zoneId2).toLocalDate();
                                Object answer$iv$iv$iv = destination$iv$iv3.get(localDate2);
                                if (answer$iv$iv$iv == null) {
                                    answer$iv$iv$iv = new ArrayList();
                                    destination$iv$iv3.put(localDate2, answer$iv$iv$iv);
                                }
                                List list$iv$iv = (List) answer$iv$iv$iv;
                                list$iv$iv.add(element$iv$iv);
                            }
                            Map destination$iv$iv4 = new LinkedHashMap(MapsKt.mapCapacity(destination$iv$iv3.size()));
                            Iterable $this$associateByTo$iv$iv$iv = destination$iv$iv3.entrySet();
                            for (Object element$iv$iv$iv : $this$associateByTo$iv$iv$iv) {
                                Map.Entry it$iv$iv = (Map.Entry) element$iv$iv$iv;
                                Object key = it$iv$iv.getKey();
                                Map.Entry entry = (Map.Entry) element$iv$iv$iv;
                                Object element$iv$iv$iv2 = null;
                                List ids = (List) entry.getValue();
                                List $this$forEach$iv$iv$iv = ids;
                                Collection destination$iv$iv5 = new ArrayList();
                                for (Object element$iv$iv2 : $this$forEach$iv$iv$iv) {
                                    int it4 = ((Number) element$iv$iv2).intValue();
                                    Effort effort = (Effort) summaries.get(it4);
                                    if (effort != null) {
                                        destination$iv$iv5.add(effort);
                                    }
                                }
                                List efforts = (List) destination$iv$iv5;
                                List $this$forEach$iv$iv$iv2 = efforts;
                                Collection destination$iv$iv6 = new ArrayList();
                                for (Object element$iv$iv3 : $this$forEach$iv$iv$iv2) {
                                    Effort it5 = (Effort) element$iv$iv3;
                                    Double meters = it5.getMeters();
                                    if (meters != null) {
                                        obj2 = element$iv$iv$iv2;
                                        destination$iv$iv6.add(meters);
                                    } else {
                                        obj2 = element$iv$iv$iv2;
                                    }
                                    element$iv$iv$iv2 = obj2;
                                }
                                List distances = (List) destination$iv$iv6;
                                List $this$map$iv2 = ids;
                                Object $result2 = $result;
                                Collection destination$iv$iv7 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv2, 10));
                                for (Object item$iv$iv2 : $this$map$iv2) {
                                    int it6 = ((Number) item$iv$iv2).intValue();
                                    destination$iv$iv7.add((SessionRef) refs.get(it6));
                                }
                                destination$iv$iv4.put(key, new DayRuns((List) destination$iv$iv7, distances.size() == ids.size() ? Boxing.boxDouble(CollectionsKt.sumOfDouble(distances)) : null, efforts));
                                $result = $result2;
                            }
                            return destination$iv$iv4;
                        }
                        Object element$iv$iv4 = it.next();
                        SessionRef it7 = (SessionRef) element$iv$iv4;
                        if (CollectionsKt.listOf(new String[]{"RUNNING", "TRACK_RUNNING", "TREADMILL"}).contains(it7.getType()) && it7.getStart().atZone(zoneId).toLocalDate().compareTo((ChronoLocalDate) localDate) <= 0) {
                            i = 1;
                        }
                        if (i != 0) {
                            destination$iv$iv.add(element$iv$iv4);
                        }
                    }
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object readDays(WorkoutCache cache, MonthIndex index, ZoneId zone, LocalDate today, File archive, Continuation<? super Map<LocalDate, DayRuns>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C00672(index, archive, zone, today, cache, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0016  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object syncMonth(explorer.WorkoutCache r19, explorer.SamsungHealthRepository r20, java.time.YearMonth r21, java.time.LocalDate r22, java.time.ZoneId r23, boolean r24, kotlin.coroutines.Continuation<? super explorer.MonthIndex> r25) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 386
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.syncMonth(explorer.WorkoutCache, explorer.SamsungHealthRepository, java.time.YearMonth, java.time.LocalDate, java.time.ZoneId, boolean, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0018\u0010\u0002\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0003H\n"}, d2 = {"<anonymous>", "", "emit", "Lkotlin/Function2;", "Lexplorer/SessionRef;", "Lexplorer/CalendarRead;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$syncMonth$2", f = "Year.kt", i = {}, l = {106}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$syncMonth$2, reason: invalid class name and case insensitive filesystem */
    static final class C00712 extends SuspendLambda implements Function2<Function2<? super SessionRef, ? super CalendarRead, ? extends Unit>, Continuation<? super Unit>, Object> {
        final /* synthetic */ YearMonth $month;
        final /* synthetic */ SamsungHealthRepository $repo;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00712(SamsungHealthRepository samsungHealthRepository, YearMonth yearMonth, Continuation<? super C00712> continuation) {
            super(2, continuation);
            this.$repo = samsungHealthRepository;
            this.$month = yearMonth;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> c00712 = new C00712(this.$repo, this.$month, continuation);
            c00712.L$0 = obj;
            return c00712;
        }

        public final Object invoke(Function2<? super SessionRef, ? super CalendarRead, Unit> function2, Continuation<? super Unit> continuation) {
            return create(function2, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    Function2 emit = (Function2) this.L$0;
                    this.label = 1;
                    if (this.$repo.calendarMonth(this.$month, emit, (Continuation) this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    break;
                case 1:
                    ResultKt.throwOnFailure($result);
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            return Unit.INSTANCE;
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0018\u0010\u0002\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0003H\n"}, d2 = {"<anonymous>", "", "emit", "Lkotlin/Function2;", "Lexplorer/SessionRef;", "Lexplorer/CalendarRead;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$syncMonth$5", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$syncMonth$5, reason: invalid class name and case insensitive filesystem */
    static final class C00735 extends SuspendLambda implements Function2<Function2<? super SessionRef, ? super CalendarRead, ? extends Unit>, Continuation<? super Unit>, Object> {
        final /* synthetic */ WorkoutCache $cache;
        final /* synthetic */ LinkedHashMap<SessionRef, CalendarRead> $fresh;
        final /* synthetic */ MonthIndex $prior;
        final /* synthetic */ Instant $since;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00735(MonthIndex monthIndex, LinkedHashMap<SessionRef, CalendarRead> linkedHashMap, Instant instant, WorkoutCache workoutCache, Continuation<? super C00735> continuation) {
            super(2, continuation);
            this.$prior = monthIndex;
            this.$fresh = linkedHashMap;
            this.$since = instant;
            this.$cache = workoutCache;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> c00735 = new C00735(this.$prior, this.$fresh, this.$since, this.$cache, continuation);
            c00735.L$0 = obj;
            return c00735;
        }

        public final Object invoke(Function2<? super SessionRef, ? super CalendarRead, Unit> function2, Continuation<? super Unit> continuation) {
            return create(function2, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    Function2 emit = (Function2) this.L$0;
                    Iterable $this$filterTo$iv$iv = this.$prior.getSessions();
                    Instant instant = this.$since;
                    Collection destination$iv$iv = new ArrayList();
                    for (Object element$iv$iv : $this$filterTo$iv$iv) {
                        if (((SessionRef) element$iv$iv).getStart().compareTo(instant) < 0) {
                            destination$iv$iv.add(element$iv$iv);
                        }
                    }
                    Iterable<SessionRef> $this$forEach$iv = (List) destination$iv$iv;
                    WorkoutCache workoutCache = this.$cache;
                    for (SessionRef it : $this$forEach$iv) {
                        emit.invoke(it, workoutCache.detail(it));
                    }
                    Map $this$forEach$iv2 = this.$fresh;
                    for (Map.Entry element$iv : $this$forEach$iv2.entrySet()) {
                        SessionRef ref = element$iv.getKey();
                        CalendarRead read = element$iv.getValue();
                        emit.invoke(ref, read);
                    }
                    return Unit.INSTANCE;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: Label-T042LqI, reason: not valid java name */
    public static final void m118LabelT042LqI(final String text, final float size, long color, Modifier modifier, boolean display, Composer $composer, final int $changed, final int i) {
        long j;
        Modifier modifier2;
        boolean z;
        long color2;
        Modifier modifier3;
        boolean display2;
        Composer $composer2 = $composer.startRestartGroup(-1619073679);
        int $dirty = $changed;
        if ((i & 1) != 0) {
            $dirty |= 6;
        } else if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(text) ? 4 : 2;
        }
        if ((i & 2) != 0) {
            $dirty |= 48;
        } else if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(size) ? 32 : 16;
        }
        int i2 = i & 4;
        if (i2 != 0) {
            $dirty |= 384;
            j = color;
        } else if (($changed & 384) == 0) {
            j = color;
            $dirty |= $composer2.changed(j) ? 256 : 128;
        } else {
            j = color;
        }
        int i3 = i & 8;
        if (i3 != 0) {
            $dirty |= 3072;
            modifier2 = modifier;
        } else if (($changed & 3072) == 0) {
            modifier2 = modifier;
            $dirty |= $composer2.changed(modifier2) ? 2048 : 1024;
        } else {
            modifier2 = modifier;
        }
        int i4 = i & 16;
        if (i4 != 0) {
            $dirty |= 24576;
            z = display;
        } else if (($changed & 24576) == 0) {
            z = display;
            $dirty |= $composer2.changed(z) ? 16384 : 8192;
        } else {
            z = display;
        }
        if (($dirty & 9363) == 9362 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
            modifier3 = modifier2;
            display2 = z;
            color2 = j;
        } else {
            long color3 = i2 != 0 ? gray : j;
            Modifier modifier4 = i3 != 0 ? (Modifier) Modifier.Companion : modifier2;
            boolean display3 = i4 != 0 ? false : z;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1619073679, $dirty, -1, "explorer.Label (Year.kt:118)");
            }
            long sp = TextUnitKt.getSp(size);
            FontFamily sansSerif = display3 ? displayFace : FontFamily.Companion.getSansSerif();
            FontWeight.Companion companion = FontWeight.Companion;
            BasicTextKt.BasicText-RWo7tUw(text, modifier4, new TextStyle(color3, sp, display3 ? companion.getNormal() : companion.getBold(), (FontStyle) null, (FontSynthesis) null, sansSerif, (String) null, display3 ? TextUnitKt.getSp((-0.025f) * size) : TextUnitKt.getSp(0), (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, (TextDecoration) null, (Shadow) null, (DrawStyle) null, TextAlign.Companion.getCenter-e0LSkKk(), 0, TextUnitKt.getSp(1.13f * size), (TextIndent) null, (PlatformTextStyle) null, (LineHeightStyle) null, 0, 0, (TextMotion) null, 16613208, (DefaultConstructorMarker) null), (Function1) null, 0, false, 0, 0, (ColorProducer) null, (TextAutoSize) null, $composer2, ($dirty & 14) | (($dirty >> 6) & 112), 1016);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            color2 = color3;
            modifier3 = modifier4;
            display2 = display3;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final long j2 = color2;
            final Modifier modifier5 = modifier3;
            final boolean z2 = display2;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$Label$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i5) {
                    YearKt.m118LabelT042LqI(text, size, j2, modifier5, z2, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1), i);
                }
            });
        }
    }

    private static final void pulse(View $this$pulse, boolean tick) {
        boolean sent;
        try {
            Context context = $this$pulse.getContext();
            Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
            sent = PlanHomeKt.touchPulse(context, tick ? 10L : 16L, tick ? 85 : 120);
        } catch (RuntimeException e) {
            sent = false;
        }
        if (!sent) {
            $this$pulse.performHapticFeedback(tick ? 4 : 3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void selectionTick(View $this$selectionTick) {
        pulse($this$selectionTick, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void actionTap(View $this$actionTap) {
        pulse($this$actionTap, false);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:125:0x04ef  */
    /* JADX WARN: Removed duplicated region for block: B:126:0x04f9  */
    /* JADX WARN: Removed duplicated region for block: B:287:0x0bf0  */
    /* JADX WARN: Removed duplicated region for block: B:290:0x0bf5  */
    /* JADX WARN: Removed duplicated region for block: B:456:0x138c  */
    /* JADX WARN: Removed duplicated region for block: B:463:0x13e2  */
    /* JADX WARN: Removed duplicated region for block: B:466:0x145a  */
    /* JADX WARN: Removed duplicated region for block: B:469:0x1466  */
    /* JADX WARN: Removed duplicated region for block: B:470:0x146a  */
    /* JADX WARN: Removed duplicated region for block: B:473:0x1498  */
    /* JADX WARN: Removed duplicated region for block: B:477:0x14ae  */
    /* JADX WARN: Removed duplicated region for block: B:481:0x15f0  */
    /* JADX WARN: Removed duplicated region for block: B:482:0x15f7  */
    /* JADX WARN: Removed duplicated region for block: B:485:0x1609  */
    /* JADX WARN: Removed duplicated region for block: B:490:0x164d  */
    /* JADX WARN: Removed duplicated region for block: B:494:0x1667  */
    /* JADX WARN: Removed duplicated region for block: B:501:0x16c8  */
    /* JADX WARN: Removed duplicated region for block: B:502:0x16ce  */
    /* JADX WARN: Removed duplicated region for block: B:516:0x1747  */
    /* JADX WARN: Removed duplicated region for block: B:537:0x18a1  */
    /* JADX WARN: Removed duplicated region for block: B:540:0x18c6  */
    /* JADX WARN: Removed duplicated region for block: B:541:0x18ce  */
    /* JADX WARN: Removed duplicated region for block: B:555:0x197e  */
    /* JADX WARN: Removed duplicated region for block: B:566:0x1a14  */
    /* JADX WARN: Removed duplicated region for block: B:588:0x0bf9 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void YearScreen(final kotlin.jvm.functions.Function0<kotlin.Unit> r155, androidx.compose.runtime.Composer r156, final int r157) throws java.lang.NumberFormatException {
        /*
            Method dump skipped, instructions count: 6734
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.YearScreen(kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LocalDate YearScreen$lambda$6(MutableState<LocalDate> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (LocalDate) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$13(MutableIntState $revision$delegate) {
        IntState $this$getValue$iv = (IntState) $revision$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DayEdit YearScreen$lambda$16(MutableState<DayEdit> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (DayEdit) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$21(MutableIntState $selected$delegate) {
        IntState $this$getValue$iv = (IntState) $selected$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$24(MutableIntState $slot$delegate) {
        IntState $this$getValue$iv = (IntState) $slot$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0072  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.util.List<explorer.WeekSession> YearScreen$weekFor(explorer.Program r24, android.content.SharedPreferences r25, android.content.SharedPreferences r26, java.time.LocalDate r27) {
        /*
            r0 = r27
            if (r24 == 0) goto L18
            r1 = r24
            r2 = 0
            java.time.temporal.ChronoUnit r3 = java.time.temporal.ChronoUnit.DAYS
            java.time.LocalDate r4 = r1.getStart()
            java.time.temporal.Temporal r4 = (java.time.temporal.Temporal) r4
            r5 = r0
            java.time.temporal.Temporal r5 = (java.time.temporal.Temporal) r5
            long r3 = r3.between(r4, r5)
            int r1 = (int) r3
            goto L19
        L18:
            r1 = -1
        L19:
            java.util.ArrayList r2 = new java.util.ArrayList
            r3 = 7
            r2.<init>(r3)
            r4 = 0
            r5 = r4
        L21:
            if (r5 >= r3) goto Lc4
            r6 = r5
            r7 = 0
            long r8 = (long) r6
            java.time.LocalDate r8 = r0.plusDays(r8)
            java.lang.String r8 = r8.toString()
            java.lang.String r9 = "toString(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r8, r9)
            if (r24 == 0) goto L72
            int r9 = r24.getLength()
            int r10 = r1 + r6
            if (r10 < 0) goto L41
            if (r10 >= r9) goto L41
            r9 = 1
            goto L42
        L41:
            r9 = r4
        L42:
            if (r9 == 0) goto L72
            java.util.Map r9 = r24.getDays()
            int r10 = r1 + r6
            java.lang.Integer r10 = java.lang.Integer.valueOf(r10)
            java.lang.Object r9 = r9.get(r10)
            explorer.WeekSession r9 = (explorer.WeekSession) r9
            if (r9 != 0) goto L6d
            explorer.WeekSession r9 = new explorer.WeekSession
            r20 = 255(0xff, float:3.57E-43)
            r21 = 0
            r11 = 0
            r12 = 0
            r13 = 0
            r14 = 0
            r16 = 0
            r17 = 0
            r18 = 0
            r19 = 0
            r10 = r9
            r10.<init>(r11, r12, r13, r14, r16, r17, r18, r19, r20, r21)
        L6d:
            r10 = r25
            r12 = r26
            goto Lbc
        L72:
            r9 = 0
            r10 = r25
            java.lang.String r11 = r10.getString(r8, r9)
            if (r11 == 0) goto Lb2
            java.lang.String r12 = "{"
            r13 = 2
            boolean r12 = kotlin.text.StringsKt.startsWith$default(r11, r12, r4, r13, r9)
            if (r12 == 0) goto Lb2
            explorer.Program r9 = parseProgram(r11, r0)
            java.util.Map r9 = r9.getDays()
            java.lang.Integer r12 = java.lang.Integer.valueOf(r4)
            java.lang.Object r9 = r9.get(r12)
            explorer.WeekSession r9 = (explorer.WeekSession) r9
            if (r9 != 0) goto Laf
            explorer.WeekSession r9 = new explorer.WeekSession
            r22 = 255(0xff, float:3.57E-43)
            r23 = 0
            r13 = 0
            r14 = 0
            r15 = 0
            r16 = 0
            r18 = 0
            r19 = 0
            r20 = 0
            r21 = 0
            r12 = r9
            r12.<init>(r13, r14, r15, r16, r18, r19, r20, r21, r22, r23)
        Laf:
            r12 = r26
            goto Lbc
        Lb2:
            r12 = r26
            java.lang.String r9 = r12.getString(r8, r9)
            explorer.WeekSession r9 = readSession(r11, r9)
        Lbc:
            r2.add(r9)
            int r5 = r5 + 1
            goto L21
        Lc4:
            r10 = r25
            r12 = r26
            java.util.List r2 = (java.util.List) r2
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.YearScreen$weekFor(explorer.Program, android.content.SharedPreferences, android.content.SharedPreferences, java.time.LocalDate):java.util.List");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0061  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void YearScreen$commit(androidx.compose.runtime.snapshots.SnapshotStateList<explorer.Program> r18, android.content.SharedPreferences r19, explorer.Program r20, androidx.compose.runtime.MutableIntState r21, java.time.LocalDate r22, androidx.compose.runtime.MutableState<java.time.LocalDate> r23, int r24, explorer.Program r25) {
        /*
            Method dump skipped, instructions count: 324
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.YearScreen$commit(androidx.compose.runtime.snapshots.SnapshotStateList, android.content.SharedPreferences, explorer.Program, androidx.compose.runtime.MutableIntState, java.time.LocalDate, androidx.compose.runtime.MutableState, int, explorer.Program):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean YearScreen$lambda$32(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$lambda$33(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean YearScreen$lambda$36(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$lambda$37(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final WeeklyRecord YearScreen$lambda$41(MutableState<WeeklyRecord> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (WeeklyRecord) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String YearScreen$lambda$48(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String YearScreen$lambda$53(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$56(MutableIntState $retry$delegate) {
        IntState $this$getValue$iv = (IntState) $retry$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean YearScreen$lambda$59(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$lambda$60(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final boolean YearScreen$lambda$62(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$lambda$63(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final LocalDate YearScreen$lambda$65(MutableState<LocalDate> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (LocalDate) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<BreakDays> YearScreen$lambda$70(MutableState<List<BreakDays>> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (List) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$74(MutableIntState $markRevision$delegate) {
        IntState $this$getValue$iv = (IntState) $markRevision$delegate;
        return $this$getValue$iv.getIntValue();
    }

    private static final List<LogDay> YearScreen$lambda$81(State<? extends List<LogDay>> state) {
        Object thisObj$iv = state.getValue();
        return (List) thisObj$iv;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$87(MutableIntState $primary$delegate) {
        IntState $this$getValue$iv = (IntState) $primary$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float YearScreen$lambda$93(MutableFloatState $position$delegate) {
        FloatState $this$getValue$iv = (FloatState) $position$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Job YearScreen$lambda$96(MutableState<Job> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Job) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$lambda$100(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean YearScreen$lambda$99(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float YearScreen$lambda$102(MutableFloatState $kick$delegate) {
        FloatState $this$getValue$iv = (FloatState) $kick$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$trackHeader(View view, MutableFloatState position$delegate, float value) {
        if (MathKt.roundToInt(YearScreen$lambda$93(position$delegate)) != MathKt.roundToInt(value)) {
            selectionTick(view);
        }
        position$delegate.setFloatValue(value);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$glide(PreviewState previews, CoroutineScope scope, MutableState<Job> mutableState, MutableIntState primary$delegate, MutableFloatState position$delegate, View view, int page, float velocity) {
        Job jobYearScreen$lambda$96 = YearScreen$lambda$96(mutableState);
        if (jobYearScreen$lambda$96 != null) {
            Job.DefaultImpls.cancel$default(jobYearScreen$lambda$96, (CancellationException) null, 1, (Object) null);
        }
        primary$delegate.setIntValue(RangesKt.coerceIn(page, 0, 2));
        previews.setTarget(null);
        mutableState.setValue(BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new YearKt$YearScreen$glide$1(velocity, position$delegate, primary$delegate, view, null), 3, (Object) null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void YearScreen$unfoldWeek(PreviewState previews, CoroutineScope scope, PagerState weekPager, LocalDate monday, PagerState sections, LocalDate date) {
        previews.setTarget(null);
        BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new YearKt$YearScreen$unfoldWeek$1(weekPager, monday, date, sections, null), 3, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$107(MutableIntState $foreground$delegate) {
        IntState $this$getValue$iv = (IntState) $foreground$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int YearScreen$lambda$111(MutableIntState $lastRetry$delegate) {
        IntState $this$getValue$iv = (IntState) $lastRetry$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: HeatGrid-XdJUo5Q, reason: not valid java name */
    public static final void m117HeatGridXdJUo5Q(final LocalDate today, final long rim, final List<YearMonth> list, final Map<YearMonth, ? extends Map<LocalDate, DayRuns>> map, final PreviewState previews, final LazyListState weeks, final String status, final boolean busy, final boolean hidden, final Function0<Float> function0, final Animatable<Float, AnimationVector1D> animatable, final int targetRow, final Function1<? super LocalDate, Unit> function1, final Function0<Unit> function02, Composer $composer, final int $changed, final int $changed1) {
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(-1727478761);
        int $dirty = $changed;
        int $dirty1 = $changed1;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(today) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changed(rim) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changedInstance(list) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty |= $composer3.changedInstance(map) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty |= $composer3.changedInstance(previews) ? 16384 : 8192;
        }
        if (($changed & 196608) == 0) {
            $dirty |= $composer3.changed(weeks) ? 131072 : 65536;
        }
        if (($changed & 1572864) == 0) {
            $dirty |= $composer3.changed(status) ? 1048576 : 524288;
        }
        if (($changed & 12582912) == 0) {
            $dirty |= $composer3.changed(busy) ? 8388608 : 4194304;
        }
        if (($changed & 100663296) == 0) {
            $dirty |= $composer3.changed(hidden) ? 67108864 : 33554432;
        }
        if (($changed & 805306368) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 536870912 : 268435456;
        }
        if (($changed1 & 6) == 0) {
            $dirty1 |= ($changed1 & 8) == 0 ? $composer3.changed(animatable) : $composer3.changedInstance(animatable) ? 4 : 2;
        }
        if (($changed1 & 48) == 0) {
            $dirty1 |= $composer3.changed(targetRow) ? 32 : 16;
        }
        if (($changed1 & 384) == 0) {
            $dirty1 |= $composer3.changedInstance(function1) ? 256 : 128;
        }
        if (($changed1 & 3072) == 0) {
            $dirty1 |= $composer3.changedInstance(function02) ? 2048 : 1024;
        }
        if ((306783379 & $dirty) != 306783378 || ($dirty1 & 1171) != 1170 || !$composer3.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1727478761, $dirty, $dirty1, "explorer.HeatGrid (Year.kt:738)");
            }
            CompositionLocal this_$iv = AndroidCompositionLocals_androidKt.getLocalView();
            ComposerKt.sourceInformationMarkerStart($composer3, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer3.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            View view = (View) objConsume;
            LocalDate start = ((YearMonth) CollectionsKt.last(list)).atDay(1);
            LocalDate end = ((YearMonth) CollectionsKt.first(list)).atEndOfMonth();
            LocalDate lastMonday = end.minusDays(end.getDayOfWeek().getValue() - 1);
            LocalDate firstMonday = start.minusDays(start.getDayOfWeek().getValue() - 1);
            int rows = ((int) ChronoUnit.WEEKS.between(firstMonday, lastMonday)) + 1;
            $composer2 = $composer3;
            BoxWithConstraintsKt.BoxWithConstraints(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), (Alignment) null, false, ComposableLambdaKt.rememberComposableLambda(-376000531, true, new YearKt$HeatGrid$1(hidden, weeks, rows, lastMonday, start, end, today, animatable, function0, function1, map, previews, targetRow, rim, view, status, busy, function02), $composer2, 54), $composer2, 3078, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$HeatGrid$2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    YearKt.m117HeatGridXdJUo5Q(today, rim, list, map, previews, weeks, status, busy, hidden, function0, animatable, targetRow, function1, function02, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1), RecomposeScopeImplKt.updateChangedFlags($changed1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String fmt(Double n) {
        Double dValid = valid(n);
        if (dValid != null) {
            double it = dValid.doubleValue();
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(it)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            if (str != null) {
                return str;
            }
        }
        return "—";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String clock(Double n) {
        Double dValid = valid(n);
        if (dValid == null) {
            return "—";
        }
        long s = MathKt.roundToLong(dValid.doubleValue());
        if (s >= 3600) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            long j = 60;
            String str = String.format(Locale.US, "%d:%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(s / 3600), Long.valueOf((s / j) % j), Long.valueOf(s % j)}, 3));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
        long j2 = 60;
        String str2 = String.format(Locale.US, "%d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(s / j2), Long.valueOf(s % j2)}, 2));
        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
        return str2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v14 */
    private static final List<RunMetricPanel> panels(List<Effort> $this$groupBy$iv, List<YearMonth> list, Set<YearMonth> set) {
        List recent;
        int i;
        Double dValueOf;
        Object next;
        String str;
        String str2;
        Pair pair;
        YearMonth it;
        int count$iv;
        Integer numValueOf;
        int count$iv2;
        String string;
        Collection destination$iv$iv;
        LocalDate localDatePanels$day;
        boolean z;
        Object answer$iv$iv$iv;
        Iterable $this$mapNotNull$iv;
        Iterable $this$mapNotNull$iv2;
        Iterable $this$mapNotNull$iv3;
        Collection destination$iv$iv2;
        Double dValueOf2;
        Collection destination$iv$iv3;
        Iterable $this$any$iv;
        Double dValueOf3;
        Object answer$iv$iv$iv2;
        Object answer$iv$iv$iv3;
        ZoneId zone = ZoneId.systemDefault();
        Map destination$iv$iv4 = new LinkedHashMap();
        for (Object element$iv$iv : $this$groupBy$iv) {
            Effort it2 = (Effort) element$iv$iv;
            YearMonth yearMonthFrom = YearMonth.from(panels$day(it2, zone));
            Object value$iv$iv$iv = destination$iv$iv4.get(yearMonthFrom);
            if (value$iv$iv$iv == null) {
                answer$iv$iv$iv3 = new ArrayList();
                destination$iv$iv4.put(yearMonthFrom, answer$iv$iv$iv3);
            } else {
                answer$iv$iv$iv3 = value$iv$iv$iv;
            }
            List list$iv$iv = (List) answer$iv$iv$iv3;
            list$iv$iv.add(element$iv$iv);
        }
        Map groups = destination$iv$iv4;
        ?? r4 = 1;
        boolean monthly = list.size() == 1;
        int i2 = 1000;
        if (monthly) {
            Map destination$iv$iv5 = new LinkedHashMap();
            for (Object element$iv$iv2 : $this$groupBy$iv) {
                Effort it3 = (Effort) element$iv$iv2;
                Integer numValueOf2 = Integer.valueOf(panels$day(it3, zone).getDayOfMonth());
                Object value$iv$iv$iv2 = destination$iv$iv5.get(numValueOf2);
                if (value$iv$iv$iv2 == null) {
                    answer$iv$iv$iv2 = new ArrayList();
                    destination$iv$iv5.put(numValueOf2, answer$iv$iv$iv2);
                } else {
                    answer$iv$iv$iv2 = value$iv$iv$iv2;
                }
                List list$iv$iv2 = (List) answer$iv$iv$iv2;
                list$iv$iv2.add(element$iv$iv2);
            }
            int iLengthOfMonth = ((YearMonth) CollectionsKt.first(list)).lengthOfMonth();
            ArrayList arrayList = new ArrayList(iLengthOfMonth);
            int i3 = 0;
            while (i3 < iLengthOfMonth) {
                int i4 = i3;
                List<Effort> entries = (List) destination$iv$iv5.get(Integer.valueOf(i4 + 1));
                if (entries == null) {
                    entries = CollectionsKt.emptyList();
                }
                List $this$any$iv2 = entries;
                if (!($this$any$iv2 instanceof Collection) || !$this$any$iv2.isEmpty()) {
                    Iterator it4 = $this$any$iv2.iterator();
                    while (true) {
                        if (!it4.hasNext()) {
                            $this$any$iv = null;
                            break;
                        }
                        Object element$iv = it4.next();
                        Effort it5 = (Effort) element$iv;
                        Effort it6 = it5.getMeters() == null ? r4 : null;
                        if (it6 != null) {
                            $this$any$iv = r4;
                            break;
                        }
                    }
                } else {
                    $this$any$iv = null;
                }
                if ($this$any$iv != null) {
                    dValueOf3 = null;
                } else {
                    double dDoubleValue = 0.0d;
                    for (Effort it7 : entries) {
                        Double meters = it7.getMeters();
                        Intrinsics.checkNotNull(meters);
                        dDoubleValue += meters.doubleValue();
                    }
                    dValueOf3 = Double.valueOf(dDoubleValue / 1000);
                }
                arrayList.add(dValueOf3);
                i3++;
                r4 = 1;
            }
            recent = arrayList;
        } else {
            int i5 = 12;
            int iMin = Math.min(12, list.size());
            ArrayList arrayList2 = new ArrayList(iMin);
            int i6 = 0;
            while (i6 < iMin) {
                int index = i6;
                YearMonth m = list.get((Math.min(i5, list.size()) - 1) - index);
                Iterable iterableEmptyList = (List) groups.get(m);
                if (iterableEmptyList == null) {
                    iterableEmptyList = CollectionsKt.emptyList();
                }
                Iterable $this$mapNotNull$iv4 = iterableEmptyList;
                Collection destination$iv$iv6 = new ArrayList();
                for (Object element$iv$iv$iv : $this$mapNotNull$iv4) {
                    Effort it8 = (Effort) element$iv$iv$iv;
                    Double meters2 = it8.getMeters();
                    if (meters2 != null) {
                        destination$iv$iv6.add(meters2);
                    }
                }
                List ds = (List) destination$iv$iv6;
                if (set.contains(m)) {
                    int size = ds.size();
                    List listEmptyList = (List) groups.get(m);
                    if (listEmptyList == null) {
                        listEmptyList = CollectionsKt.emptyList();
                    }
                    if (size != listEmptyList.size()) {
                        i = iMin;
                    } else {
                        i = iMin;
                        dValueOf = Double.valueOf(CollectionsKt.sumOfDouble(ds) / 1000);
                        arrayList2.add(dValueOf);
                        i6++;
                        iMin = i;
                        i5 = 12;
                    }
                } else {
                    i = iMin;
                }
                dValueOf = null;
                arrayList2.add(dValueOf);
                i6++;
                iMin = i;
                i5 = 12;
            }
            recent = arrayList2;
        }
        List<Effort> $this$filter$iv = $this$groupBy$iv;
        Collection destination$iv$iv7 = new ArrayList();
        for (Object element$iv$iv3 : $this$filter$iv) {
            Effort it9 = (Effort) element$iv$iv3;
            if ((it9.getSeconds() == null || it9.getMeters() == null) ? false : true) {
                destination$iv$iv7.add(element$iv$iv3);
            }
        }
        Iterable<Effort> timed = (List) destination$iv$iv7;
        Iterable $this$map$iv = timed;
        Collection destination$iv$iv8 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Iterator it10 = $this$map$iv.iterator(); it10.hasNext(); it10 = it10) {
            Object item$iv$iv = it10.next();
            Effort it11 = (Effort) item$iv$iv;
            Double seconds = it11.getSeconds();
            Intrinsics.checkNotNull(seconds);
            double dDoubleValue2 = seconds.doubleValue() * 1000;
            Double meters3 = it11.getMeters();
            Intrinsics.checkNotNull(meters3);
            destination$iv$iv8.add(Double.valueOf(dDoubleValue2 / meters3.doubleValue()));
        }
        List pace = (List) destination$iv$iv8;
        List<Effort> $this$mapNotNull$iv5 = $this$groupBy$iv;
        Collection destination$iv$iv9 = new ArrayList();
        for (Object element$iv$iv$iv2 : $this$mapNotNull$iv5) {
            Effort it12 = (Effort) element$iv$iv$iv2;
            Double meters4 = it12.getMeters();
            if (meters4 != null) {
                destination$iv$iv2 = destination$iv$iv9;
                dValueOf2 = Double.valueOf(meters4.doubleValue() / i2);
            } else {
                destination$iv$iv2 = destination$iv$iv9;
                dValueOf2 = null;
            }
            if (dValueOf2 != null) {
                destination$iv$iv3 = destination$iv$iv2;
                destination$iv$iv3.add(dValueOf2);
            } else {
                destination$iv$iv3 = destination$iv$iv2;
            }
            destination$iv$iv9 = destination$iv$iv3;
            i2 = 1000;
        }
        List km = (List) destination$iv$iv9;
        List<Effort> $this$mapNotNull$iv6 = $this$groupBy$iv;
        Collection destination$iv$iv10 = new ArrayList();
        for (Object element$iv$iv$iv3 : $this$mapNotNull$iv6) {
            Effort it13 = (Effort) element$iv$iv$iv3;
            Double seconds2 = it13.getSeconds();
            if (seconds2 != null) {
                $this$mapNotNull$iv3 = $this$mapNotNull$iv6;
                destination$iv$iv10.add(seconds2);
            } else {
                $this$mapNotNull$iv3 = $this$mapNotNull$iv6;
            }
            $this$mapNotNull$iv6 = $this$mapNotNull$iv3;
        }
        Iterable times = (List) destination$iv$iv10;
        List<Effort> $this$filter$iv2 = $this$groupBy$iv;
        Collection destination$iv$iv11 = new ArrayList();
        for (Object element$iv$iv4 : $this$filter$iv2) {
            Effort it14 = (Effort) element$iv$iv4;
            if ((it14.getHr() == null || it14.getSeconds() == null) ? false : true) {
                destination$iv$iv11.add(element$iv$iv4);
            }
        }
        Iterable<Effort> hr = (List) destination$iv$iv11;
        List<Effort> $this$filter$iv3 = $this$groupBy$iv;
        Collection destination$iv$iv12 = new ArrayList();
        for (Object element$iv$iv5 : $this$filter$iv3) {
            Iterable $this$filter$iv4 = $this$filter$iv3;
            Effort it15 = (Effort) element$iv$iv5;
            if (it15.getVo() != null) {
                destination$iv$iv12.add(element$iv$iv5);
            }
            $this$filter$iv3 = $this$filter$iv4;
        }
        List vo = (List) destination$iv$iv12;
        List<Effort> $this$mapNotNull$iv7 = $this$groupBy$iv;
        Collection destination$iv$iv13 = new ArrayList();
        for (Object element$iv$iv$iv4 : $this$mapNotNull$iv7) {
            Effort it16 = (Effort) element$iv$iv$iv4;
            Double cadence = it16.getCadence();
            if (cadence != null) {
                $this$mapNotNull$iv2 = $this$mapNotNull$iv7;
                destination$iv$iv13.add(cadence);
            } else {
                $this$mapNotNull$iv2 = $this$mapNotNull$iv7;
            }
            $this$mapNotNull$iv7 = $this$mapNotNull$iv2;
        }
        Object key$iv$iv = (List) destination$iv$iv13;
        List<Effort> $this$mapNotNull$iv8 = $this$groupBy$iv;
        Collection destination$iv$iv14 = new ArrayList();
        for (Object element$iv$iv$iv5 : $this$mapNotNull$iv8) {
            Effort it17 = (Effort) element$iv$iv$iv5;
            Double kcal = it17.getKcal();
            if (kcal != null) {
                $this$mapNotNull$iv = $this$mapNotNull$iv8;
                destination$iv$iv14.add(kcal);
            } else {
                $this$mapNotNull$iv = $this$mapNotNull$iv8;
            }
            $this$mapNotNull$iv8 = $this$mapNotNull$iv;
        }
        List list$iv$iv3 = (List) destination$iv$iv14;
        List<Effort> $this$map$iv2 = $this$groupBy$iv;
        Collection destination$iv$iv15 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv2, 10));
        for (Object item$iv$iv2 : $this$map$iv2) {
            Effort it18 = (Effort) item$iv$iv2;
            destination$iv$iv15.add(panels$day(it18, zone));
        }
        List days = CollectionsKt.distinct((List) destination$iv$iv15);
        List $this$groupBy$iv2 = days;
        int $i$f$groupBy = 0;
        Map destination$iv$iv16 = new LinkedHashMap();
        Iterable $this$groupByTo$iv$iv = $this$groupBy$iv2;
        for (Object element$iv$iv6 : $this$groupByTo$iv$iv) {
            Iterable $this$groupBy$iv3 = $this$groupBy$iv2;
            int $i$f$groupBy2 = $i$f$groupBy;
            LocalDate it19 = (LocalDate) element$iv$iv6;
            Iterable $this$groupByTo$iv$iv2 = $this$groupByTo$iv$iv;
            Object cad = key$iv$iv;
            List kcal2 = list$iv$iv3;
            LocalDate localDateMinusDays = it19.minusDays(it19.getDayOfWeek().getValue() - 1);
            Object value$iv$iv$iv3 = destination$iv$iv16.get(localDateMinusDays);
            if (value$iv$iv$iv3 == null) {
                answer$iv$iv$iv = new ArrayList();
                destination$iv$iv16.put(localDateMinusDays, answer$iv$iv$iv);
            } else {
                answer$iv$iv$iv = value$iv$iv$iv3;
            }
            List list$iv$iv4 = (List) answer$iv$iv$iv;
            list$iv$iv4.add(element$iv$iv6);
            $this$groupBy$iv2 = $this$groupBy$iv3;
            $i$f$groupBy = $i$f$groupBy2;
            $this$groupByTo$iv$iv = $this$groupByTo$iv$iv2;
            key$iv$iv = cad;
            list$iv$iv3 = kcal2;
        }
        Object cad2 = key$iv$iv;
        List kcal3 = list$iv$iv3;
        Map $this$filterValues$iv = groups;
        LinkedHashMap result$iv = new LinkedHashMap();
        for (Map.Entry entry$iv : $this$filterValues$iv.entrySet()) {
            Iterable rs = (List) entry$iv.getValue();
            Map groups2 = groups;
            Iterable $this$all$iv = rs;
            Map $this$filterValues$iv2 = $this$filterValues$iv;
            if (!($this$all$iv instanceof Collection) || !((Collection) $this$all$iv).isEmpty()) {
                Iterator it20 = $this$all$iv.iterator();
                while (true) {
                    if (!it20.hasNext()) {
                        z = true;
                        break;
                    }
                    Object element$iv2 = it20.next();
                    Effort it21 = (Effort) element$iv2;
                    if (!(it21.getMeters() != null)) {
                        z = false;
                        break;
                    }
                }
            } else {
                z = true;
            }
            if (z) {
                result$iv.put(entry$iv.getKey(), entry$iv.getValue());
                $this$filterValues$iv = $this$filterValues$iv2;
                groups = groups2;
            } else {
                $this$filterValues$iv = $this$filterValues$iv2;
                groups = groups2;
            }
        }
        Iterator it22 = result$iv.entrySet().iterator();
        if (it22.hasNext()) {
            next = it22.next();
            if (it22.hasNext()) {
                Map.Entry it23 = (Map.Entry) next;
                double dDoubleValue3 = 0.0d;
                for (Effort e : (Iterable) it23.getValue()) {
                    Double meters5 = e.getMeters();
                    Intrinsics.checkNotNull(meters5);
                    dDoubleValue3 += meters5.doubleValue();
                }
                double d = dDoubleValue3;
                while (true) {
                    Object next2 = it22.next();
                    Map.Entry it24 = (Map.Entry) next2;
                    double dDoubleValue4 = 0.0d;
                    for (Effort e2 : (Iterable) it24.getValue()) {
                        Double meters6 = e2.getMeters();
                        Intrinsics.checkNotNull(meters6);
                        dDoubleValue4 += meters6.doubleValue();
                    }
                    if (Double.compare(d, dDoubleValue4) < 0) {
                        d = dDoubleValue4;
                        next = next2;
                    }
                    if (!it22.hasNext()) {
                        break;
                    }
                    zone = zone;
                    vo = vo;
                }
            }
        } else {
            next = null;
        }
        Map.Entry bestMonth = (Map.Entry) next;
        long blue = ColorKt.Color(4286763007L);
        long mint = ColorKt.Color(4287819189L);
        long lilac = ColorKt.Color(4291734271L);
        RunMetricPanel[] runMetricPanelArr = new RunMetricPanel[8];
        long j = palette.get(1).unbox-impl();
        String strFmt = fmt(Double.valueOf(CollectionsKt.sumOfDouble(km)));
        ZoneId zone2 = zone;
        Pair[] pairArr = new Pair[3];
        List vo2 = vo;
        pairArr[0] = TuplesKt.to("Longest · km", fmt(CollectionsKt.maxOrNull(km)));
        pairArr[1] = TuplesKt.to("Per run · km", fmt(Double.valueOf(CollectionsKt.averageOfDouble(km))));
        if (monthly) {
            pair = TuplesKt.to("Runs", String.valueOf($this$groupBy$iv.size()));
            str = "—";
        } else {
            if (bestMonth == null || (it = (YearMonth) bestMonth.getKey()) == null) {
                str = "—";
            } else {
                str = "—";
                str2 = StringsKt.take(it.getMonth().name(), 3) + ' ' + it.getYear();
                if (str2 == null) {
                }
                pair = TuplesKt.to("Top month", str2);
            }
            str2 = str;
            pair = TuplesKt.to("Top month", str2);
        }
        pairArr[2] = pair;
        runMetricPanelArr[0] = new RunMetricPanel("DISTANCE", j, strFmt, "km · total", CollectionsKt.listOf(pairArr), recent, monthly ? "Daily km · day 1 at left" : "Monthly km · latest right", null);
        long j2 = palette.get(2).unbox-impl();
        double dDoubleValue5 = 0.0d;
        for (Effort it25 : timed) {
            Double seconds3 = it25.getSeconds();
            Intrinsics.checkNotNull(seconds3);
            dDoubleValue5 += seconds3.doubleValue();
        }
        double d2 = dDoubleValue5 * 1000;
        double dDoubleValue6 = 0.0d;
        for (Effort it26 : timed) {
            Double meters7 = it26.getMeters();
            Intrinsics.checkNotNull(meters7);
            dDoubleValue6 += meters7.doubleValue();
        }
        runMetricPanelArr[1] = new RunMetricPanel("PACE", j2, clock(Double.valueOf(d2 / dDoubleValue6)), "min/km · overall", CollectionsKt.listOf(new Pair[]{TuplesKt.to("Fastest run", clock(CollectionsKt.minOrNull(pace))), TuplesKt.to("Slowest run", clock(CollectionsKt.maxOrNull(pace))), TuplesKt.to("Runs timed", String.valueOf(pace.size()))}), null, null, 96, null);
        long jColor = ColorKt.Color(4294927999L);
        double dDoubleValue7 = 0.0d;
        for (Effort it27 : hr) {
            Double hr2 = it27.getHr();
            Intrinsics.checkNotNull(hr2);
            double dDoubleValue8 = hr2.doubleValue();
            Double seconds4 = it27.getSeconds();
            Intrinsics.checkNotNull(seconds4);
            dDoubleValue7 += dDoubleValue8 * seconds4.doubleValue();
        }
        double dDoubleValue9 = 0.0d;
        for (Effort it28 : hr) {
            Double seconds5 = it28.getSeconds();
            Intrinsics.checkNotNull(seconds5);
            dDoubleValue9 += seconds5.doubleValue();
        }
        String strFmt2 = fmt(Double.valueOf(dDoubleValue7 / dDoubleValue9));
        Pair[] pairArr2 = new Pair[2];
        List<Effort> $this$mapNotNull$iv9 = $this$groupBy$iv;
        Collection destination$iv$iv17 = new ArrayList();
        for (Object element$iv$iv$iv6 : $this$mapNotNull$iv9) {
            Effort it29 = (Effort) element$iv$iv$iv6;
            Double peak = it29.getPeak();
            if (peak != null) {
                destination$iv$iv17.add(peak);
            }
        }
        pairArr2[0] = TuplesKt.to("Peak bpm", fmt(CollectionsKt.maxOrNull((List) destination$iv$iv17)));
        Iterable $this$mapNotNull$iv10 = hr;
        Collection destination$iv$iv18 = new ArrayList();
        for (Object element$iv$iv$iv7 : $this$mapNotNull$iv10) {
            Effort it30 = (Effort) element$iv$iv$iv7;
            Double hr3 = it30.getHr();
            if (hr3 != null) {
                destination$iv$iv18.add(hr3);
            }
        }
        pairArr2[1] = TuplesKt.to("Lowest run avg", fmt(CollectionsKt.minOrNull((List) destination$iv$iv18)));
        runMetricPanelArr[2] = new RunMetricPanel("HEART RATE", jColor, strFmt2, "bpm · time weighted", CollectionsKt.listOf(pairArr2), null, null, 96, null);
        String strClock = clock(Double.valueOf(CollectionsKt.sumOfDouble(times)));
        Pair[] pairArr3 = new Pair[4];
        pairArr3[0] = TuplesKt.to("Per run", clock(Double.valueOf(CollectionsKt.averageOfDouble(times))));
        pairArr3[1] = TuplesKt.to("Longest", clock(CollectionsKt.maxOrNull(times)));
        pairArr3[2] = TuplesKt.to("Shortest", clock(CollectionsKt.minOrNull(times)));
        Iterable $this$count$iv = times;
        if (($this$count$iv instanceof Collection) && ((Collection) $this$count$iv).isEmpty()) {
            count$iv = 0;
        } else {
            count$iv = 0;
            for (Object element$iv3 : $this$count$iv) {
                double it31 = ((Number) element$iv3).doubleValue();
                if ((it31 >= 3600.0d) && (count$iv = count$iv + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        pairArr3[3] = TuplesKt.to("Over 1 hour", String.valueOf(count$iv));
        runMetricPanelArr[3] = new RunMetricPanel("RUN TIME", blue, strClock, "total time", CollectionsKt.listOf(pairArr3), null, null, 96, null);
        String strValueOf = String.valueOf(days.size());
        Pair[] pairArr4 = new Pair[3];
        pairArr4[0] = TuplesKt.to("Active weeks", String.valueOf(destination$iv$iv16.size()));
        Iterator it32 = destination$iv$iv16.values().iterator();
        if (it32.hasNext()) {
            List it33 = (List) it32.next();
            numValueOf = Integer.valueOf(it33.size());
            while (it32.hasNext()) {
                List it34 = (List) it32.next();
                Integer numValueOf3 = Integer.valueOf(it34.size());
                if (numValueOf.compareTo(numValueOf3) < 0) {
                    numValueOf = numValueOf3;
                }
            }
        } else {
            numValueOf = null;
        }
        Integer num = numValueOf;
        pairArr4[1] = TuplesKt.to("Best week · days", String.valueOf(num != null ? num.intValue() : 0));
        List $this$count$iv2 = days;
        if (($this$count$iv2 instanceof Collection) && $this$count$iv2.isEmpty()) {
            count$iv2 = 0;
        } else {
            count$iv2 = 0;
            for (Object element$iv4 : $this$count$iv2) {
                LocalDate it35 = (LocalDate) element$iv4;
                if (it35.getDayOfWeek().getValue() >= 6) {
                    count$iv2++;
                    if (count$iv2 < 0) {
                        CollectionsKt.throwCountOverflow();
                    }
                }
            }
        }
        pairArr4[2] = TuplesKt.to("Weekend days", String.valueOf(count$iv2));
        runMetricPanelArr[4] = new RunMetricPanel("FREQUENCY", mint, strValueOf, "days with runs", CollectionsKt.listOf(pairArr4), null, null, 96, null);
        Effort effort = (Effort) CollectionsKt.lastOrNull(vo2);
        String strFmt3 = fmt(effort != null ? effort.getVo() : null);
        Pair[] pairArr5 = new Pair[3];
        Effort effort2 = (Effort) CollectionsKt.lastOrNull(vo2);
        if (effort2 == null || (localDatePanels$day = panels$day(effort2, zone2)) == null || (string = localDatePanels$day.toString()) == null) {
            string = str;
        }
        pairArr5[0] = TuplesKt.to("Recorded", string);
        List $this$mapNotNull$iv11 = vo2;
        Collection destination$iv$iv19 = new ArrayList();
        for (Object element$iv$iv$iv8 : $this$mapNotNull$iv11) {
            Effort it36 = (Effort) element$iv$iv$iv8;
            Double vo3 = it36.getVo();
            if (vo3 != null) {
                destination$iv$iv = destination$iv$iv19;
                destination$iv$iv.add(vo3);
            } else {
                destination$iv$iv = destination$iv$iv19;
            }
            destination$iv$iv19 = destination$iv$iv;
        }
        pairArr5[1] = TuplesKt.to("Highest", fmt(CollectionsKt.maxOrNull((List) destination$iv$iv19)));
        Effort effort3 = (Effort) CollectionsKt.firstOrNull(vo2);
        pairArr5[2] = TuplesKt.to("First", fmt(effort3 != null ? effort3.getVo() : null));
        runMetricPanelArr[5] = new RunMetricPanel("VO₂ MAX", lilac, strFmt3, "ml/kg/min · latest", CollectionsKt.listOf(pairArr5), null, null, 96, null);
        runMetricPanelArr[6] = new RunMetricPanel("CADENCE", blue, fmt(Double.valueOf(CollectionsKt.averageOfDouble((Iterable) cad2))), "steps/min · run average", CollectionsKt.listOf(new Pair[]{TuplesKt.to("Best run avg", fmt(CollectionsKt.maxOrNull((Iterable) cad2))), TuplesKt.to("Lowest avg", fmt(CollectionsKt.minOrNull((Iterable) cad2)))}), null, null, 96, null);
        runMetricPanelArr[7] = new RunMetricPanel("ENERGY", palette.get(0).unbox-impl(), fmt(Double.valueOf(CollectionsKt.sumOfDouble(kcal3))), "kcal · total", CollectionsKt.listOf(new Pair[]{TuplesKt.to("Per run", fmt(Double.valueOf(CollectionsKt.averageOfDouble(kcal3)))), TuplesKt.to("Most in a run", fmt(CollectionsKt.maxOrNull(kcal3)))}), null, null, 96, null);
        return CollectionsKt.listOf(runMetricPanelArr);
    }

    private static final LocalDate panels$day(Effort $this$panels_u24day, ZoneId zone) {
        return $this$panels_u24day.getStart().atZone(zone).toLocalDate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:111:0x02a6  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x0301  */
    /* JADX WARN: Removed duplicated region for block: B:115:0x0324  */
    /* JADX WARN: Removed duplicated region for block: B:166:0x077c  */
    /* JADX WARN: Removed duplicated region for block: B:169:0x0826  */
    /* JADX WARN: Removed duplicated region for block: B:172:0x0832  */
    /* JADX WARN: Removed duplicated region for block: B:173:0x0836  */
    /* JADX WARN: Removed duplicated region for block: B:176:0x0865  */
    /* JADX WARN: Removed duplicated region for block: B:180:0x087b  */
    /* JADX WARN: Removed duplicated region for block: B:185:0x08c6  */
    /* JADX WARN: Removed duplicated region for block: B:213:0x0b90  */
    /* renamed from: Metrics-DQFIw2A, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m119MetricsDQFIw2A(final explorer.Consistency r111, final kotlin.jvm.functions.Function0<kotlin.Unit> r112, final java.util.List<explorer.Effort> r113, final java.util.List<java.time.YearMonth> r114, final java.util.Set<java.time.YearMonth> r115, final int r116, final boolean r117, final float r118, final boolean r119, final boolean r120, final float r121, androidx.compose.runtime.Composer r122, final int r123, final int r124) {
        /*
            Method dump skipped, instructions count: 3016
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.m119MetricsDQFIw2A(explorer.Consistency, kotlin.jvm.functions.Function0, java.util.List, java.util.List, java.util.Set, int, boolean, float, boolean, boolean, float, androidx.compose.runtime.Composer, int, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00b8  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final androidx.compose.ui.Modifier cardMotion(int r24, boolean r25, boolean r26, final float r27, androidx.compose.runtime.Composer r28, int r29) {
        /*
            Method dump skipped, instructions count: 366
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.cardMotion(int, boolean, boolean, float, androidx.compose.runtime.Composer, int):androidx.compose.ui.Modifier");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void StatCard(final RunMetricPanel p, final Modifier motion, Composer $composer, final int $changed) {
        Function0 factory$iv$iv$iv;
        Function0 factory$iv$iv$iv2;
        Iterable $this$mapNotNull$iv;
        Collection destination$iv$iv;
        int $i$f$mapNotNull;
        Composer $composer2 = $composer.startRestartGroup(1853484434);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changedInstance(p) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(motion) ? 32 : 16;
        }
        if (($dirty & 19) == 18 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1853484434, $dirty, -1, "explorer.StatCard (Year.kt:969)");
            }
            Modifier modifier$iv = PaddingKt.padding-VpY3zN4(BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth$default(motion, 0.0f, 1, (Object) null), ColorKt.Color(4279834908L), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(19))), Dp.constructor-impl(12), Dp.constructor-impl(16));
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer2, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            int $changed$iv$iv = (0 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv);
            Function0 factory$iv$iv$iv3 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv3;
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv3;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i2 = ((0 >> 6) & 112) | 6;
            m118LabelT042LqI(p.getTitle(), 17.0f, p.m89getTint0d7_KjU(), null, true, $composer2, 24624, 8);
            SpacerKt.Spacer(SizeKt.height-3ABfNKs(Modifier.Companion, Dp.constructor-impl(9)), $composer2, 6);
            m118LabelT042LqI(p.getValue(), p.getValue().length() > 6 ? 23.0f : 31.0f, Color.Companion.getWhite-0d7_KjU(), null, true, $composer2, 24960, 8);
            m118LabelT042LqI(p.getCaption(), 11.0f, 0L, null, false, $composer2, 48, 28);
            $composer2.startReplaceGroup(-1710142099);
            if (!p.getBars().isEmpty()) {
                Iterable $this$mapNotNull$iv2 = p.getBars();
                int $i$f$mapNotNull2 = 0;
                Collection destination$iv$iv2 = new ArrayList();
                Collection destination$iv$iv3 = destination$iv$iv2;
                for (Object element$iv$iv$iv : $this$mapNotNull$iv2) {
                    Double it = (Double) element$iv$iv$iv;
                    if (it != null) {
                        $this$mapNotNull$iv = $this$mapNotNull$iv2;
                        destination$iv$iv = destination$iv$iv3;
                        $i$f$mapNotNull = $i$f$mapNotNull2;
                        destination$iv$iv.add(it);
                    } else {
                        $this$mapNotNull$iv = $this$mapNotNull$iv2;
                        destination$iv$iv = destination$iv$iv3;
                        $i$f$mapNotNull = $i$f$mapNotNull2;
                    }
                    $i$f$mapNotNull2 = $i$f$mapNotNull;
                    destination$iv$iv3 = destination$iv$iv;
                    $this$mapNotNull$iv2 = $this$mapNotNull$iv;
                }
                Double dMaxOrNull = CollectionsKt.maxOrNull((List) destination$iv$iv3);
                double max = 1.0d;
                if (dMaxOrNull != null) {
                    max = RangesKt.coerceAtLeast(dMaxOrNull.doubleValue(), 1.0d);
                }
                Modifier modifier$iv$iv = PaddingKt.padding-VpY3zN4$default(SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(64)), 0.0f, Dp.constructor-impl(8), 1, (Object) null);
                Alignment.Vertical bottom = Alignment.Companion.getBottom();
                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(3));
                int $changed$iv = 438;
                ComposerKt.sourceInformationMarkerStart($composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicy$iv2 = RowKt.rowMeasurePolicy(horizontal, bottom, $composer2, ((438 >> 3) & 14) | ((438 >> 3) & 112));
                int $changed$iv$iv2 = (438 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
                CompositionLocalMap localMap$iv$iv2 = $composer2.getCurrentCompositionLocalMap();
                Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer2, modifier$iv$iv);
                Function0 factory$iv$iv$iv4 = ComposeUiNode.Companion.getConstructor();
                int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer2.startReusableNode();
                if ($composer2.getInserting()) {
                    factory$iv$iv$iv2 = factory$iv$iv$iv4;
                    $composer2.createNode(factory$iv$iv$iv2);
                } else {
                    factory$iv$iv$iv2 = factory$iv$iv$iv4;
                    $composer2.useNode();
                }
                Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer2);
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                    $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                    $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
                }
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
                int i3 = ($changed$iv$iv$iv2 >> 6) & 14;
                int i4 = 0;
                ComposerKt.sourceInformationMarkerStart($composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                int $changed2 = ((438 >> 6) & 112) | 6;
                RowScope $this$StatCard_u24lambda_u24180_u24lambda_u24179 = RowScopeInstance.INSTANCE;
                $composer2.startReplaceGroup(1923054274);
                Iterator<Double> it2 = p.getBars().iterator();
                while (it2.hasNext()) {
                    Double v = it2.next();
                    Iterator<Double> it3 = it2;
                    int $changed3 = $changed2;
                    int $changed$iv2 = $changed$iv;
                    BoxKt.Box(BackgroundKt.background-bw27NRU(SizeKt.fillMaxHeight(RowScope.weight$default($this$StatCard_u24lambda_u24180_u24lambda_u24179, Modifier.Companion, 1.0f, false, 2, (Object) null), RangesKt.coerceAtLeast((float) ((v != null ? v.doubleValue() : 0.0d) / max), 0.055f)), v == null ? Color.Companion.getDarkGray-0d7_KjU() : p.m89getTint0d7_KjU(), RoundedCornerShapeKt.getCircleShape()), $composer2, 0);
                    i4 = i4;
                    $changed$iv = $changed$iv2;
                    $changed2 = $changed3;
                    it2 = it3;
                }
                $composer2.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd($composer2);
                $composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                ComposerKt.sourceInformationMarkerEnd($composer2);
                m118LabelT042LqI(p.getChart(), 10.0f, 0L, null, false, $composer2, 48, 28);
            }
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(-1710124514);
            for (Pair<String, String> pair : p.getFacts()) {
                String name = (String) pair.component1();
                String value = (String) pair.component2();
                SpacerKt.Spacer(SizeKt.height-3ABfNKs(Modifier.Companion, Dp.constructor-impl(12)), $composer2, 6);
                BoxKt.Box(BackgroundKt.background-bw27NRU$default(SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(1)), ColorKt.Color(4281545528L), (Shape) null, 2, (Object) null), $composer2, 6);
                SpacerKt.Spacer(SizeKt.height-3ABfNKs(Modifier.Companion, Dp.constructor-impl(7)), $composer2, 6);
                m118LabelT042LqI(name, 11.0f, 0L, null, false, $composer2, 48, 28);
                m118LabelT042LqI(value, 15.0f, Color.Companion.getWhite-0d7_KjU(), null, false, $composer2, 432, 24);
            }
            $composer2.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.StatCard.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i5) {
                    YearKt.StatCard(p, motion, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final RunAim decodeAim(String line) throws NumberFormatException, UnsupportedEncodingException {
        List log;
        long time;
        Long longOrNull;
        List f = StringsKt.split$default(line, new char[]{'|'}, false, 0, 6, (Object) null);
        if (((CharSequence) f.get(6)).length() == 0) {
            log = CollectionsKt.emptyList();
        } else {
            Iterable $this$map$iv = StringsKt.split$default((CharSequence) f.get(6), new char[]{';'}, false, 0, 6, (Object) null);
            Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
            for (Object item$iv$iv : $this$map$iv) {
                String it = (String) item$iv$iv;
                destination$iv$iv.add(new GoalSample(Long.parseLong(StringsKt.substringBefore$default(it, ',', (String) null, 2, (Object) null)), Double.parseDouble(StringsKt.substringAfter$default(it, ',', (String) null, 2, (Object) null))));
            }
            log = (List) destination$iv$iv;
        }
        String strDecode = URLDecoder.decode((String) f.get(0), "UTF-8");
        Intrinsics.checkNotNullExpressionValue(strDecode, "decode(...)");
        int i = Integer.parseInt((String) f.get(1));
        double d = Double.parseDouble((String) f.get(2));
        int i2 = Integer.parseInt((String) f.get(3));
        double d2 = Double.parseDouble((String) f.get(4));
        String strDecode2 = URLDecoder.decode((String) f.get(5), "UTF-8");
        Intrinsics.checkNotNullExpressionValue(strDecode2, "decode(...)");
        String str = (String) CollectionsKt.getOrNull(f, 7);
        if (str == null || (longOrNull = StringsKt.toLongOrNull(str)) == null) {
            GoalSample goalSample = (GoalSample) CollectionsKt.firstOrNull(log);
            time = goalSample != null ? goalSample.getTime() : System.currentTimeMillis();
        } else {
            time = longOrNull.longValue();
        }
        return new RunAim(strDecode, i, d, i2, d2, strDecode2, log, time, Intrinsics.areEqual(CollectionsKt.getOrNull(f, 8), "true"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: GoalPlus-lPaDLhM, reason: not valid java name */
    public static final void m114GoalPluslPaDLhM(final float size, final String description, long tint, final Function0<Unit> function0, Composer $composer, final int $changed, final int i) {
        long j;
        long tint2;
        Composer $composer2 = $composer.startRestartGroup(22767119);
        int $dirty = $changed;
        if ((i & 1) != 0) {
            $dirty |= 6;
        } else if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(size) ? 4 : 2;
        }
        if ((i & 2) != 0) {
            $dirty |= 48;
        } else if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(description) ? 32 : 16;
        }
        int i2 = i & 4;
        if (i2 != 0) {
            $dirty |= 384;
            j = tint;
        } else if (($changed & 384) == 0) {
            j = tint;
            $dirty |= $composer2.changed(j) ? 256 : 128;
        } else {
            j = tint;
        }
        if ((i & 8) != 0) {
            $dirty |= 3072;
        } else if (($changed & 3072) == 0) {
            $dirty |= $composer2.changedInstance(function0) ? 2048 : 1024;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 1171) == 1170 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
            tint2 = j;
        } else {
            long tint3 = i2 != 0 ? Color.Companion.getWhite-0d7_KjU() : j;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(22767119, $dirty2, -1, "explorer.GoalPlus (Year.kt:1066)");
            }
            Modifier modifier = BackgroundKt.background-bw27NRU(SizeKt.size-3ABfNKs(Modifier.Companion, size), tint3, RoundedCornerShapeKt.getCircleShape());
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv = ($dirty2 & 112) == 32;
            Object it$iv = $composer2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = (Function1) new Function1<SemanticsPropertyReceiver, Unit>() { // from class: explorer.YearKt$GoalPlus$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((SemanticsPropertyReceiver) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(SemanticsPropertyReceiver $this$semantics) {
                        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
                        SemanticsPropertiesKt.setContentDescription($this$semantics, description);
                    }
                };
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            $composer2.endReplaceGroup();
            Modifier modifier2 = ClickableKt.clickable-XHw0xAI$default(SemanticsModifierKt.semantics$default(modifier, false, (Function1) it$iv, 1, (Object) null), false, (String) null, Role.box-impl(Role.Companion.getButton-o7Vup1c()), function0, 3, (Object) null);
            $composer2.startReplaceGroup(1849434622);
            Object it$iv2 = $composer2.rememberedValue();
            if (it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$GoalPlus$2$1
                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                        float r = 0.21f * Float.intBitsToFloat(bits$iv$iv$iv);
                        long v1$iv$iv = Float.floatToRawIntBits(r);
                        long v2$iv$iv = Float.floatToRawIntBits(0.0f);
                        long j2 = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                        long v1$iv$iv2 = Float.floatToRawIntBits(0.0f);
                        long v2$iv$iv2 = Float.floatToRawIntBits(r);
                        long j3 = Offset.constructor-impl((v1$iv$iv2 << 32) | (4294967295L & v2$iv$iv2));
                        DrawScope.drawLine-NGM6Ib0$default($this$Canvas, Color.Companion.getBlack-0d7_KjU(), Offset.minus-MK-Hz9U($this$Canvas.getCenter-F1C5BW0(), j2), Offset.plus-MK-Hz9U($this$Canvas.getCenter-F1C5BW0(), j2), r * 0.33f, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                        DrawScope.drawLine-NGM6Ib0$default($this$Canvas, Color.Companion.getBlack-0d7_KjU(), Offset.minus-MK-Hz9U($this$Canvas.getCenter-F1C5BW0(), j3), Offset.plus-MK-Hz9U($this$Canvas.getCenter-F1C5BW0(), j3), r * 0.33f, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                    }
                };
                $composer2.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifier2, (Function1) it$iv2, $composer2, 48);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            tint2 = tint3;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final long j2 = tint2;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$GoalPlus$3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i3) {
                    YearKt.m114GoalPluslPaDLhM(size, description, j2, function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1), i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: GoalShelf-942rkJo, reason: not valid java name */
    public static final void m115GoalShelf942rkJo(final GoalBook book, final List<Effort> list, final float width, final boolean active, final Function0<Float> function0, Composer $composer, final int $changed) {
        float f;
        int count;
        final MutableState grid$delegate;
        final MutableFloatState pull$delegate;
        CoroutineScope scope;
        MutableState grid$delegate2;
        Composer $composer2;
        float it;
        Function0 factory$iv$iv$iv;
        Composer $composer3 = $composer.startRestartGroup(5620997);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(book) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(list) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changed(width) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty |= $composer3.changed(active) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 16384 : 8192;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 9363) == 9362 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(5620997, $dirty2, -1, "explorer.GoalShelf (Year.kt:1081)");
            }
            CompositionLocal this_$iv = AndroidCompositionLocals_androidKt.getLocalView();
            ComposerKt.sourceInformationMarkerStart($composer3, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer3.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            View view = (View) objConsume;
            int count2 = book.getItems().size();
            $composer3.startReplaceGroup(1106816689);
            if (count2 == 0) {
                Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
                $composer3.startReplaceGroup(5004770);
                boolean invalid$iv = (57344 & $dirty2) == 16384;
                Object it$iv = $composer3.rememberedValue();
                if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                    Object value$iv = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$GoalShelf$1$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((GraphicsLayerScope) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                            Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                            $this$graphicsLayer.setAlpha(RangesKt.coerceIn(((Number) function0.invoke()).floatValue(), 0.0f, 1.0f));
                        }
                    };
                    $composer3.updateRememberedValue(value$iv);
                    it$iv = value$iv;
                }
                $composer3.endReplaceGroup();
                Modifier modifier$iv = GraphicsLayerModifierKt.graphicsLayer(modifierFillMaxSize$default, (Function1) it$iv);
                Alignment contentAlignment$iv = Alignment.Companion.getCenter();
                ComposerKt.sourceInformationMarkerStart($composer3, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy measurePolicy$iv = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
                int $changed$iv$iv = (48 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
                CompositionLocalMap localMap$iv$iv = $composer3.getCurrentCompositionLocalMap();
                Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer3, modifier$iv);
                Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
                int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer3.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer3.startReusableNode();
                if ($composer3.getInserting()) {
                    factory$iv$iv$iv = factory$iv$iv$iv2;
                    $composer3.createNode(factory$iv$iv$iv);
                } else {
                    factory$iv$iv$iv = factory$iv$iv$iv2;
                    $composer3.useNode();
                }
                Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer3);
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                    $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                    $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
                }
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
                int i = ($changed$iv$iv$iv >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer3, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScope boxScope = BoxScopeInstance.INSTANCE;
                int i2 = ((48 >> 6) & 112) | 6;
                $composer3.startReplaceGroup(-316989633);
                if (book.getPage() == null && active) {
                    float f2 = Dp.constructor-impl(114);
                    long j = palette.get(0).unbox-impl();
                    $composer3.startReplaceGroup(5004770);
                    boolean invalid$iv2 = $composer3.changedInstance(book);
                    Object it$iv2 = $composer3.rememberedValue();
                    if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                        Object value$iv2 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalShelf$2$1$1
                            {
                                super(0);
                            }

                            public /* bridge */ /* synthetic */ Object invoke() {
                                m160invoke();
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke, reason: collision with other method in class */
                            public final void m160invoke() {
                                book.open(-1);
                            }
                        };
                        $composer3.updateRememberedValue(value$iv2);
                        it$iv2 = value$iv2;
                    }
                    $composer3.endReplaceGroup();
                    m114GoalPluslPaDLhM(f2, "Create goal", j, (Function0) it$iv2, $composer3, 54, 0);
                }
                $composer3.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd($composer3);
                $composer3.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer3);
                ComposerKt.sourceInformationMarkerEnd($composer3);
                ComposerKt.sourceInformationMarkerEnd($composer3);
                $composer3.endReplaceGroup();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer3.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$GoalShelf$3
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(2);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer, int i3) {
                            YearKt.m115GoalShelf942rkJo(book, list, width, active, function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                        }
                    });
                    return;
                }
                return;
            }
            $composer3.endReplaceGroup();
            $composer3.startMovableGroup(1106837821, Integer.valueOf(count2));
            ComposerKt.sourceInformationMarkerStart($composer3, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart($composer3, -954203484, "CC(remember):Effects.kt#9igjgp");
            Object it$iv$iv = $composer3.rememberedValue();
            if (it$iv$iv == Composer.Companion.getEmpty()) {
                Object value$iv$iv = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, $composer3);
                $composer3.updateRememberedValue(value$iv$iv);
                it$iv$iv = value$iv$iv;
            }
            final CoroutineScope scope2 = (CoroutineScope) it$iv$iv;
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer3.startReplaceGroup(1849434622);
            Object it$iv3 = $composer3.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv3 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(value$iv3);
                it$iv3 = value$iv3;
            }
            MutableState grid$delegate3 = (MutableState) it$iv3;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv4 = $composer3.rememberedValue();
            if (it$iv4 == Composer.Companion.getEmpty()) {
                Object value$iv4 = PrimitiveSnapshotStateKt.mutableFloatStateOf(0.0f);
                $composer3.updateRememberedValue(value$iv4);
                it$iv4 = value$iv4;
            }
            MutableFloatState dx$delegate = (MutableFloatState) it$iv4;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv5 = $composer3.rememberedValue();
            if (it$iv5 == Composer.Companion.getEmpty()) {
                Object value$iv5 = PrimitiveSnapshotStateKt.mutableFloatStateOf(0.0f);
                $composer3.updateRememberedValue(value$iv5);
                it$iv5 = value$iv5;
            }
            MutableFloatState pull$delegate2 = (MutableFloatState) it$iv5;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv6 = $composer3.rememberedValue();
            if (it$iv6 == Composer.Companion.getEmpty()) {
                Object value$iv6 = SnapshotStateKt.mutableStateMapOf();
                $composer3.updateRememberedValue(value$iv6);
                it$iv6 = value$iv6;
            }
            SnapshotStateMap snapshotStateMap = (SnapshotStateMap) it$iv6;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv7 = $composer3.rememberedValue();
            if (it$iv7 == Composer.Companion.getEmpty()) {
                Object value$iv7 = PrimitiveSnapshotStateKt.mutableFloatStateOf(0.0f);
                $composer3.updateRememberedValue(value$iv7);
                it$iv7 = value$iv7;
            }
            MutableFloatState liftDepth$delegate = (MutableFloatState) it$iv7;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv8 = $composer3.rememberedValue();
            if (it$iv8 == Composer.Companion.getEmpty()) {
                f = 0.0f;
                Object value$iv8 = PrimitiveSnapshotStateKt.mutableFloatStateOf(0.0f);
                $composer3.updateRememberedValue(value$iv8);
                it$iv8 = value$iv8;
            } else {
                f = 0.0f;
            }
            MutableFloatState twist$delegate = (MutableFloatState) it$iv8;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv9 = $composer3.rememberedValue();
            if (it$iv9 == Composer.Companion.getEmpty()) {
                MutableState mutableStateMutableStateOf$default = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(mutableStateMutableStateOf$default);
                it$iv9 = mutableStateMutableStateOf$default;
            }
            MutableState landing$delegate = (MutableState) it$iv9;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv10 = $composer3.rememberedValue();
            if (it$iv10 == Composer.Companion.getEmpty()) {
                count = count2;
                ArrayList arrayList = new ArrayList(count);
                int $i$f$cache = 0;
                while ($i$f$cache < count) {
                    int index = $i$f$cache;
                    switch (((index - book.getFront()) + count) % count) {
                        case 0:
                            it = f;
                            break;
                        case 1:
                            it = 1.0f;
                            break;
                        default:
                            it = 0.4f;
                            break;
                    }
                    arrayList.add(PrimitiveSnapshotStateKt.mutableFloatStateOf(it));
                    $i$f$cache++;
                    it$iv10 = it$iv10;
                }
                ArrayList value$iv9 = arrayList;
                $composer3.updateRememberedValue(value$iv9);
                it$iv10 = value$iv9;
            } else {
                count = count2;
            }
            List shades = (List) it$iv10;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv11 = $composer3.rememberedValue();
            if (it$iv11 == Composer.Companion.getEmpty()) {
                MutableState mutableStateMutableStateOf$default2 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(mutableStateMutableStateOf$default2);
                it$iv11 = mutableStateMutableStateOf$default2;
            }
            MutableState xJob$delegate = (MutableState) it$iv11;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv12 = $composer3.rememberedValue();
            if (it$iv12 == Composer.Companion.getEmpty()) {
                MutableState mutableStateMutableStateOf$default3 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(mutableStateMutableStateOf$default3);
                it$iv12 = mutableStateMutableStateOf$default3;
            }
            final MutableState yJob$delegate = (MutableState) it$iv12;
            $composer3.endReplaceGroup();
            int count3 = count;
            State spread$delegate = AnimateAsStateKt.animateFloatAsState(GoalShelf_942rkJo$lambda$188(grid$delegate3) ? 1.0f : f, AnimationSpecKt.spring(0.57f, 162.0f, Float.valueOf(0.001f)), 0.0f, (String) null, (Function1) null, $composer3, 48, 28);
            int top = RangesKt.coerceIn(book.getFront(), 0, count3 - 1);
            boolean z = active && GoalShelf_942rkJo$lambda$188(grid$delegate3) && book.getPage() == null;
            $composer3.startReplaceGroup(-1224400529);
            boolean invalid$iv3 = $composer3.changedInstance(scope2);
            Object it$iv13 = $composer3.rememberedValue();
            if (invalid$iv3 || it$iv13 == Composer.Companion.getEmpty()) {
                grid$delegate = grid$delegate3;
                pull$delegate = pull$delegate2;
                Object value$iv10 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalShelf$4$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m161invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m161invoke() {
                        YearKt.GoalShelf_942rkJo$collapse(scope2, yJob$delegate, grid$delegate, pull$delegate);
                    }
                };
                $composer3.updateRememberedValue(value$iv10);
                it$iv13 = value$iv10;
            } else {
                grid$delegate = grid$delegate3;
                pull$delegate = pull$delegate2;
            }
            $composer3.endReplaceGroup();
            BackHandlerKt.BackHandler(z, (Function0) it$iv13, $composer3, 0, 0);
            Boolean boolValueOf = Boolean.valueOf(active);
            $composer3.startReplaceGroup(-1224400529);
            boolean invalid$iv4 = (($dirty2 & 7168) == 2048) | $composer3.changedInstance(scope2);
            Object value$iv11 = $composer3.rememberedValue();
            if (invalid$iv4 || value$iv11 == Composer.Companion.getEmpty()) {
                scope = scope2;
                grid$delegate2 = grid$delegate;
                value$iv11 = new YearKt$GoalShelf$5$1(active, scope, yJob$delegate, grid$delegate, pull$delegate, null);
                $composer3.updateRememberedValue(value$iv11);
            } else {
                scope = scope2;
                grid$delegate2 = grid$delegate;
            }
            $composer3.endReplaceGroup();
            EffectsKt.LaunchedEffect(boolValueOf, (Function2) value$iv11, $composer3, ($dirty2 >> 9) & 14);
            $composer2 = $composer3;
            BoxWithConstraintsKt.BoxWithConstraints(PaddingKt.padding-VpY3zN4$default(SizeKt.fillMaxHeight$default(SizeKt.width-3ABfNKs(Modifier.Companion, width), 0.0f, 1, (Object) null), Dp.constructor-impl(10), 0.0f, 2, (Object) null), Alignment.Companion.getCenter(), false, ComposableLambdaKt.rememberComposableLambda(1775773794, true, new YearKt$GoalShelf$6(active, count3, scope, book, view, spread$delegate, function0, dx$delegate, grid$delegate2, xJob$delegate, snapshotStateMap, landing$delegate, liftDepth$delegate, twist$delegate, pull$delegate, yJob$delegate, top, shades, list), $composer2, 54), $composer2, 3120, 4);
            $composer2.endMovableGroup();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup2 = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup2 != null) {
            scopeUpdateScopeEndRestartGroup2.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$GoalShelf$7
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i3) {
                    YearKt.m115GoalShelf942rkJo(book, list, width, active, function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean GoalShelf_942rkJo$lambda$188(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GoalShelf_942rkJo$lambda$189(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float GoalShelf_942rkJo$lambda$191(MutableFloatState $dx$delegate) {
        FloatState $this$getValue$iv = (FloatState) $dx$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float GoalShelf_942rkJo$lambda$194(MutableFloatState $pull$delegate) {
        FloatState $this$getValue$iv = (FloatState) $pull$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float GoalShelf_942rkJo$lambda$198(MutableFloatState $liftDepth$delegate) {
        FloatState $this$getValue$iv = (FloatState) $liftDepth$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float GoalShelf_942rkJo$lambda$201(MutableFloatState $twist$delegate) {
        FloatState $this$getValue$iv = (FloatState) $twist$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Job GoalShelf_942rkJo$lambda$204(MutableState<Job> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Job) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Job GoalShelf_942rkJo$lambda$210(MutableState<Job> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Job) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Job GoalShelf_942rkJo$lambda$213(MutableState<Job> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Job) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float GoalShelf_942rkJo$lambda$215(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GoalShelf_942rkJo$collapse(CoroutineScope scope, MutableState<Job> mutableState, MutableState<Boolean> mutableState2, MutableFloatState pull$delegate) {
        Job jobGoalShelf_942rkJo$lambda$213 = GoalShelf_942rkJo$lambda$213(mutableState);
        if (jobGoalShelf_942rkJo$lambda$213 != null) {
            Job.DefaultImpls.cancel$default(jobGoalShelf_942rkJo$lambda$213, (CancellationException) null, 1, (Object) null);
        }
        GoalShelf_942rkJo$lambda$189(mutableState2, false);
        mutableState.setValue(BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new YearKt$GoalShelf$collapse$1(pull$delegate, null), 3, (Object) null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: GoalWidget-TDGSqEk, reason: not valid java name */
    public static final void m116GoalWidgetTDGSqEk(final RunAim g, final List<Effort> list, final float side, Composer $composer, final int $changed) {
        Function0 factory$iv$iv$iv;
        Function0 factory$iv$iv$iv2;
        Function0 factory$iv$iv$iv3;
        String string;
        Function0 factory$iv$iv$iv4;
        Composer $composer2 = $composer.startRestartGroup(-648895093);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changedInstance(g) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changedInstance(list) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer2.changed(side) ? 256 : 128;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 147) == 146 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-648895093, $dirty2, -1, "explorer.GoalWidget (Year.kt:1301)");
            }
            $composer2.startReplaceGroup(-1633490746);
            boolean invalid$iv = $composer2.changed(g) | $composer2.changed(list);
            Object it$iv = $composer2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = g.measure(list);
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            List values = (List) it$iv;
            $composer2.endReplaceGroup();
            GoalSample best = g.best(values);
            double f = g.progress(values);
            final State fill$delegate = AnimateAsStateKt.animateFloatAsState((float) f, AnimationSpecKt.spring$default(0.8f, 140.0f, (Object) null, 4, (Object) null), 0.0f, (String) null, (Function1) null, $composer2, 48, 28);
            CompositionLocal this_$iv = CompositionLocalsKt.getLocalDensity();
            ComposerKt.sourceInformationMarkerStart($composer2, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer2.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            float size = side / ((Density) objConsume).getFontScale();
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            float other$iv = Dp.constructor-impl(side * 0.078f);
            Modifier modifier$iv$iv = PaddingKt.padding-3ABfNKs(modifierFillMaxSize$default, other$iv);
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer2, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            int $changed$iv$iv = (0 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv$iv);
            Function0 factory$iv$iv$iv5 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv5;
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv5;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            int i2 = ((0 >> 6) & 112) | 6;
            ColumnScope $this$GoalWidget_TDGSqEk_u24lambda_u24224 = ColumnScopeInstance.INSTANCE;
            Modifier modifier$iv = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getSpaceBetween();
            Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart($composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv2 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer2, ((438 >> 3) & 14) | ((438 >> 3) & 112));
            int $changed$iv$iv2 = (438 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv2 = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer2, modifier$iv);
            Function0 factory$iv$iv$iv6 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv2 = factory$iv$iv$iv6;
                $composer2.createNode(factory$iv$iv$iv2);
            } else {
                factory$iv$iv$iv2 = factory$iv$iv$iv6;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i4 = ((438 >> 6) & 112) | 6;
            m118LabelT042LqI(new StringBuilder().append((int) ((100 * f) + 1.0E-7d)).append('%').toString(), size * 0.166f, Color.Companion.getWhite-0d7_KjU(), null, true, $composer2, 24960, 8);
            Alignment.Horizontal horizontalAlignment$iv2 = Alignment.Companion.getEnd();
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Modifier modifier$iv$iv2 = Modifier.Companion;
            Arrangement.Vertical verticalArrangement$iv2 = Arrangement.INSTANCE.getTop();
            MeasurePolicy measurePolicy$iv3 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv2, horizontalAlignment$iv2, $composer2, ((384 >> 3) & 14) | ((384 >> 3) & 112));
            int $changed$iv$iv3 = (384 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv3 = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer2, modifier$iv$iv2);
            Function0 factory$iv$iv$iv7 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv3 = factory$iv$iv$iv7;
                $composer2.createNode(factory$iv$iv$iv3);
            } else {
                factory$iv$iv$iv3 = factory$iv$iv$iv7;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv3.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
                $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
                $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
            int i5 = ($changed$iv$iv$iv3 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i6 = ((384 >> 6) & 112) | 6;
            m118LabelT042LqI(g.getTitle(), size * 0.046f, g.m85getTint0d7_KjU(), null, true, $composer2, 24576, 8);
            $composer2.startReplaceGroup(1020278567);
            if (g.getSample()) {
                m118LabelT042LqI("SAMPLE", size * 0.031f, gray, null, false, $composer2, 390, 24);
            }
            $composer2.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            BasicTextKt.BasicText-RWo7tUw(g.getName(), (Modifier) null, new TextStyle(Color.Companion.getWhite-0d7_KjU(), TextUnitKt.getSp(0.064f * size), FontWeight.Companion.getBold(), (FontStyle) null, (FontSynthesis) null, (FontFamily) null, (String) null, 0L, (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, (TextDecoration) null, (Shadow) null, (DrawStyle) null, 0, 0, 0L, (TextIndent) null, (PlatformTextStyle) null, (LineHeightStyle) null, 0, 0, (TextMotion) null, 16777208, (DefaultConstructorMarker) null), (Function1) null, TextOverflow.Companion.getEllipsis-gIe3tQ8(), false, 1, 0, (ColorProducer) null, (TextAutoSize) null, $composer2, 1597440, 938);
            Modifier modifier = Modifier.Companion;
            float other$iv2 = Dp.constructor-impl(side * 0.018f);
            SpacerKt.Spacer(SizeKt.height-3ABfNKs(modifier, other$iv2), $composer2, 0);
            if (values.isEmpty()) {
                string = "Awaiting baseline  ·  " + g.show(g.getTarget()) + ' ' + g.getUnit();
            } else {
                StringBuilder sb = new StringBuilder();
                Intrinsics.checkNotNull(best);
                string = sb.append(g.show(best.getValue())).append("  /  ").append(g.show(g.getTarget())).append(' ').append(g.getUnit()).toString();
            }
            m118LabelT042LqI(string, size * 0.04f, Color.Companion.getLightGray-0d7_KjU(), null, false, $composer2, 384, 24);
            SpacerKt.Spacer(ColumnScope.weight$default($this$GoalWidget_TDGSqEk_u24lambda_u24224, Modifier.Companion, 1.0f, false, 2, (Object) null), $composer2, 0);
            Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            float other$iv3 = Dp.constructor-impl(side * 0.445f);
            Modifier modifier2 = SizeKt.height-3ABfNKs(modifierFillMaxWidth$default, other$iv3);
            $composer2.startReplaceGroup(-1633490746);
            boolean invalid$iv2 = $composer2.changed(fill$delegate) | $composer2.changedInstance(g);
            Object it$iv2 = $composer2.rememberedValue();
            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$GoalWidget$1$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        int i7;
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                        float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv) / 7.0f;
                        long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv2 = (int) (arg0$iv2 & 4294967295L);
                        float step = Math.min(fIntBitsToFloat, Float.intBitsToFloat(bits$iv$iv$iv2) / 4.0f);
                        float r = step * 0.477f;
                        int i8 = 0;
                        while (i8 < 28) {
                            long arg0$iv3 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv3 = (int) (arg0$iv3 >> 32);
                            float x$iv = ((Float.intBitsToFloat(bits$iv$iv$iv3) - (7 * step)) / 2) + (((i8 % 7) + 0.5f) * step);
                            long arg0$iv4 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv4 = (int) (arg0$iv4 & 4294967295L);
                            float y$iv = Float.intBitsToFloat(bits$iv$iv$iv4) - (((i8 / 7) + 0.5f) * step);
                            long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                            long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                            long j = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                            if (i8 < MathKt.roundToInt(YearKt.GoalWidget_TDGSqEk$lambda$219(fill$delegate) * 28)) {
                                i7 = i8;
                                DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, g.m85getTint0d7_KjU(), r, j, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                            } else {
                                i7 = i8;
                                long c = j;
                                int j2 = -3;
                                while (j2 < 4) {
                                    float h = j2 * 0.29f * r;
                                    float w = (float) Math.sqrt((r * r) - (h * h));
                                    float x$iv2 = h * 0.707f;
                                    float y$iv2 = h * 0.707f;
                                    long v1$iv$iv2 = Float.floatToRawIntBits(x$iv2);
                                    long v2$iv$iv2 = Float.floatToRawIntBits(y$iv2);
                                    long centerLine = Offset.plus-MK-Hz9U(c, Offset.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L)));
                                    float x$iv3 = w * 0.707f;
                                    float y$iv3 = (-w) * 0.707f;
                                    long v1$iv$iv3 = Float.floatToRawIntBits(x$iv3);
                                    long v2$iv$iv3 = Float.floatToRawIntBits(y$iv3);
                                    long j3 = Offset.constructor-impl((v1$iv$iv3 << 32) | (v2$iv$iv3 & 4294967295L));
                                    DrawScope.drawLine-NGM6Ib0$default($this$Canvas, ColorKt.Color(4292796130L), Offset.minus-MK-Hz9U(centerLine, j3), Offset.plus-MK-Hz9U(centerLine, j3), r * 0.14f, 0, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 496, (Object) null);
                                    j2++;
                                    c = c;
                                }
                            }
                            i8 = i7 + 1;
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifier2, (Function1) it$iv2, $composer2, 0);
            Modifier modifier3 = Modifier.Companion;
            float other$iv4 = Dp.constructor-impl(side * 0.027f);
            SpacerKt.Spacer(SizeKt.height-3ABfNKs(modifier3, other$iv4), $composer2, 0);
            Modifier modifierFillMaxWidth$default2 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            float other$iv5 = Dp.constructor-impl(side * 0.015f);
            Modifier modifier$iv2 = BackgroundKt.background-bw27NRU(SizeKt.height-3ABfNKs(modifierFillMaxWidth$default2, other$iv5), ColorKt.Color(4281940285L), RoundedCornerShapeKt.getCircleShape());
            ComposerKt.sourceInformationMarkerStart($composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            Alignment contentAlignment$iv = Alignment.Companion.getTopStart();
            MeasurePolicy measurePolicy$iv4 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
            int $changed$iv$iv4 = (0 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv4 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv4 = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv4 = ComposedModifierKt.materializeModifier($composer2, modifier$iv2);
            Function0 factory$iv$iv$iv8 = ComposeUiNode.Companion.getConstructor();
            int $i$f$Box = $changed$iv$iv4 << 6;
            int $changed$iv$iv$iv4 = ($i$f$Box & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv4 = factory$iv$iv$iv8;
                $composer2.createNode(factory$iv$iv$iv4);
            } else {
                factory$iv$iv$iv4 = factory$iv$iv$iv8;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv4 = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, measurePolicy$iv4, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, localMap$iv$iv4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv4.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv4.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv4))) {
                $this$Layout_u24lambda_u240$iv$iv4.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv4));
                $this$Layout_u24lambda_u240$iv$iv4.apply(Integer.valueOf(compositeKeyHash$iv$iv4), block$iv$iv$iv4);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, materialized$iv$iv4, ComposeUiNode.Companion.getSetModifier());
            int i7 = ($changed$iv$iv$iv4 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScope boxScope = BoxScopeInstance.INSTANCE;
            int i8 = ((0 >> 6) & 112) | 6;
            BoxKt.Box(BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth(SizeKt.fillMaxHeight$default(Modifier.Companion, 0.0f, 1, (Object) null), RangesKt.coerceIn(GoalWidget_TDGSqEk$lambda$219(fill$delegate), 0.0f, 1.0f)), g.m85getTint0d7_KjU(), RoundedCornerShapeKt.getCircleShape()), $composer2, 0);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$GoalWidget$2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i9) {
                    YearKt.m116GoalWidgetTDGSqEk(g, list, side, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float GoalWidget_TDGSqEk$lambda$219(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Double parseGoalTime(String raw) {
        int v;
        int i = 0;
        List<String> parts = StringsKt.split$default(StringsKt.trim(raw).toString(), new char[]{':'}, false, 0, 6, (Object) null);
        int size = parts.size();
        if (!(2 <= size && size < 4)) {
            return null;
        }
        int n = 0;
        for (String p : parts) {
            int i2 = i;
            i++;
            Integer intOrNull = StringsKt.toIntOrNull(p);
            if (intOrNull == null || (v = intOrNull.intValue()) < 0 || v > 999 || (i2 > 0 && v >= 60)) {
                return null;
            }
            n = (n * 60) + v;
        }
        return valid(Double.valueOf(n));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Double number(String raw) {
        Double doubleOrNull = StringsKt.toDoubleOrNull(StringsKt.replace$default(StringsKt.trim(raw).toString(), ',', '.', false, 4, (Object) null));
        if (doubleOrNull != null) {
            double it = doubleOrNull.doubleValue();
            if (((Math.abs(it) > Double.MAX_VALUE ? 1 : (Math.abs(it) == Double.MAX_VALUE ? 0 : -1)) <= 0) && it >= 0.0d && it <= 9999999.0d) {
                return doubleOrNull;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0241  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0243  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x0249  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x0260  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x02ca  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void GoalField(final java.lang.String r81, java.lang.String r82, final kotlin.jvm.functions.Function1<? super java.lang.String, kotlin.Unit> r83, androidx.compose.runtime.Composer r84, int r85) {
        /*
            Method dump skipped, instructions count: 734
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.GoalField(java.lang.String, java.lang.String, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GoalAction(final String name, final Function0<Unit> function0, Composer $composer, final int $changed) {
        Composer $composer2 = $composer.startRestartGroup(-498688088);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(name) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changedInstance(function0) ? 32 : 16;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 19) != 18 || !$composer2.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-498688088, $dirty2, -1, "explorer.GoalAction (Year.kt:1365)");
            }
            m118LabelT042LqI(name, 19.0f, Color.Companion.getBlack-0d7_KjU(), PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), palette.get(0).unbox-impl(), RoundedCornerShapeKt.getCircleShape()), false, (String) null, Role.box-impl(Role.Companion.getButton-o7Vup1c()), function0, 3, (Object) null), Dp.constructor-impl(15)), true, $composer2, ($dirty2 & 14) | 25008, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer2.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.GoalAction.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    YearKt.GoalAction(name, function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Choices(final List<String> list, final int selected, final Function1<? super Integer, Unit> function1, Composer $composer, final int $changed) {
        Function0 factory$iv$iv$iv;
        int compositeKeyHash$iv$iv;
        int i;
        long j;
        int $dirty;
        Composer $composer2 = $composer.startRestartGroup(-1141341436);
        int $dirty2 = $changed;
        if (($changed & 6) == 0) {
            $dirty2 |= $composer2.changedInstance(list) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty2 |= $composer2.changed(selected) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty2 |= $composer2.changedInstance(function1) ? 256 : 128;
        }
        if (($dirty2 & 147) == 146 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1141341436, $dirty2, -1, "explorer.Choices (Year.kt:1370)");
            }
            Modifier modifier$iv = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(7));
            int $changed$iv = 54;
            ComposerKt.sourceInformationMarkerStart($composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getTop();
            MeasurePolicy measurePolicy$iv = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer2, ((54 >> 3) & 14) | ((54 >> 3) & 112));
            int $changed$iv$iv = (54 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv);
            Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int $changed$iv2 = ($changed$iv$iv$iv >> 6) & 14;
            int i2 = 0;
            ComposerKt.sourceInformationMarkerStart($composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            int i3 = ((54 >> 6) & 112) | 6;
            RowScope $this$Choices_u24lambda_u24230 = RowScopeInstance.INSTANCE;
            $composer2.startReplaceGroup(-1519021378);
            List<String> $this$forEachIndexed$iv = list;
            int index$iv = 0;
            for (Object item$iv : $this$forEachIndexed$iv) {
                int index$iv2 = index$iv + 1;
                if (index$iv < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                String v = (String) item$iv;
                final int i4 = index$iv;
                Iterable $this$forEachIndexed$iv2 = $this$forEachIndexed$iv;
                Color.Companion companion = Color.Companion;
                long j2 = i4 == selected ? companion.getBlack-0d7_KjU() : companion.getWhite-0d7_KjU();
                int $changed$iv3 = $changed$iv2;
                Modifier modifierWeight$default = RowScope.weight$default($this$Choices_u24lambda_u24230, Modifier.Companion, 1.0f, false, 2, (Object) null);
                if (i4 == selected) {
                    compositeKeyHash$iv$iv = compositeKeyHash$iv$iv2;
                    i = i2;
                    j = palette.get(0).unbox-impl();
                } else {
                    compositeKeyHash$iv$iv = compositeKeyHash$iv$iv2;
                    i = i2;
                    j = surface;
                }
                int $changed$iv4 = $changed$iv;
                Modifier modifier = BackgroundKt.background-bw27NRU(modifierWeight$default, j, RoundedCornerShapeKt.getCircleShape());
                $composer2.startReplaceGroup(-1633490746);
                boolean invalid$iv = (($dirty2 & 896) == 256) | $composer2.changed(i4);
                Object it$iv = $composer2.rememberedValue();
                if (invalid$iv) {
                    $dirty = $dirty2;
                } else {
                    $dirty = $dirty2;
                    if (it$iv == Composer.Companion.getEmpty()) {
                    }
                    $composer2.endReplaceGroup();
                    m118LabelT042LqI(v, 16.0f, j2, PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(modifier, false, (String) null, (Role) null, (Function0) it$iv, 7, (Object) null), 0.0f, Dp.constructor-impl(13), 1, (Object) null), true, $composer2, 24624, 0);
                    $changed$iv = $changed$iv4;
                    index$iv = index$iv2;
                    $changed$iv2 = $changed$iv3;
                    $this$forEachIndexed$iv = $this$forEachIndexed$iv2;
                    compositeKeyHash$iv$iv2 = compositeKeyHash$iv$iv;
                    i2 = i;
                    $dirty2 = $dirty;
                }
                Object value$iv = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$Choices$1$1$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m146invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m146invoke() {
                        function1.invoke(Integer.valueOf(i4));
                    }
                };
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
                $composer2.endReplaceGroup();
                m118LabelT042LqI(v, 16.0f, j2, PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(modifier, false, (String) null, (Role) null, (Function0) it$iv, 7, (Object) null), 0.0f, Dp.constructor-impl(13), 1, (Object) null), true, $composer2, 24624, 0);
                $changed$iv = $changed$iv4;
                index$iv = index$iv2;
                $changed$iv2 = $changed$iv3;
                $this$forEachIndexed$iv = $this$forEachIndexed$iv2;
                compositeKeyHash$iv$iv2 = compositeKeyHash$iv$iv;
                i2 = i;
                $dirty2 = $dirty;
            }
            $composer2.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.Choices.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i5) {
                    YearKt.Choices(list, selected, function1, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:127:0x03be  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x03c1  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x03fd  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x040f  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x0424  */
    /* JADX WARN: Removed duplicated region for block: B:140:0x0489  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x0500  */
    /* JADX WARN: Removed duplicated region for block: B:152:0x050c  */
    /* JADX WARN: Removed duplicated region for block: B:153:0x050f  */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0512  */
    /* JADX WARN: Removed duplicated region for block: B:165:0x0561  */
    /* JADX WARN: Removed duplicated region for block: B:174:0x05df  */
    /* JADX WARN: Removed duplicated region for block: B:181:0x062a  */
    /* JADX WARN: Removed duplicated region for block: B:182:0x063a  */
    /* JADX WARN: Removed duplicated region for block: B:185:0x06d4  */
    /* JADX WARN: Removed duplicated region for block: B:188:0x06e0  */
    /* JADX WARN: Removed duplicated region for block: B:189:0x06e6  */
    /* JADX WARN: Removed duplicated region for block: B:200:0x07b2  */
    /* JADX WARN: Removed duplicated region for block: B:201:0x07c0  */
    /* JADX WARN: Removed duplicated region for block: B:204:0x07e5  */
    /* JADX WARN: Removed duplicated region for block: B:205:0x07ec  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x0854  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x0860  */
    /* JADX WARN: Removed duplicated region for block: B:212:0x0866  */
    /* JADX WARN: Removed duplicated region for block: B:223:0x090e  */
    /* JADX WARN: Removed duplicated region for block: B:224:0x0915  */
    /* JADX WARN: Removed duplicated region for block: B:227:0x0966  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x0985  */
    /* JADX WARN: Removed duplicated region for block: B:231:0x099b  */
    /* JADX WARN: Removed duplicated region for block: B:232:0x099d  */
    /* JADX WARN: Removed duplicated region for block: B:234:0x09a0  */
    /* JADX WARN: Removed duplicated region for block: B:237:0x09dd  */
    /* JADX WARN: Removed duplicated region for block: B:244:0x0a12  */
    /* JADX WARN: Removed duplicated region for block: B:247:0x0a90  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void SetupGoal(final explorer.GoalBook r86, final int r87, androidx.compose.runtime.Composer r88, final int r89) {
        /*
            Method dump skipped, instructions count: 2742
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.SetupGoal(explorer.GoalBook, int, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean SetupGoal$lambda$232(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void SetupGoal$lambda$233(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String SetupGoal$lambda$235(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int SetupGoal$lambda$238(MutableIntState $kind$delegate) {
        IntState $this$getValue$iv = (IntState) $kind$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int SetupGoal$lambda$241(MutableIntState $event$delegate) {
        IntState $this$getValue$iv = (IntState) $event$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String SetupGoal$lambda$244(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String SetupGoal$lambda$247(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String SetupGoal$lambda$250(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    private static final String SetupGoal$lambda$253(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GoalOverlay(final GoalBook goalBook, final List<Effort> list, Composer composer, final int i) {
        Object obj;
        Boolean bool;
        Animatable animatable;
        Composer composerStartRestartGroup = composer.startRestartGroup(1321775713);
        int i2 = i;
        if ((i & 6) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(goalBook) ? 4 : 2;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(list) ? 32 : 16;
        }
        int i3 = i2;
        if ((i3 & 19) == 18 && composerStartRestartGroup.getSkipping()) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1321775713, i3, -1, "explorer.GoalOverlay (Year.kt:1439)");
            }
            Integer page = goalBook.getPage();
            if (page == null) {
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$GoalOverlay$index$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(2);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                            invoke((Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i4) {
                            YearKt.GoalOverlay(goalBook, list, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                        }
                    });
                    return;
                }
                return;
            }
            int iIntValue = page.intValue();
            boolean z = iIntValue < 0 && goalBook.getItems().isEmpty();
            composerStartRestartGroup.startReplaceGroup(1849434622);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                Animatable animatableAnimatable$default = AnimatableKt.Animatable$default(z ? 0.0f : 0.78f, 0.0f, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(animatableAnimatable$default);
                objRememberedValue = animatableAnimatable$default;
            }
            Animatable animatable2 = (Animatable) objRememberedValue;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(1849434622);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                MutableIntState mutableIntStateMutableIntStateOf = SnapshotIntStateKt.mutableIntStateOf(goalBook.getManaging() ? 1 : 0);
                composerStartRestartGroup.updateRememberedValue(mutableIntStateMutableIntStateOf);
                objRememberedValue2 = mutableIntStateMutableIntStateOf;
            }
            MutableIntState mutableIntState = (MutableIntState) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(1849434622);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                MutableState mutableStateMutableStateOf$default = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(mutableStateMutableStateOf$default);
                objRememberedValue3 = mutableStateMutableStateOf$default;
            }
            final MutableState mutableState = (MutableState) objRememberedValue3;
            composerStartRestartGroup.endReplaceGroup();
            final boolean z2 = iIntValue >= 0 && !goalBook.getManaging();
            composerStartRestartGroup.startReplaceGroup(1849434622);
            Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                MutableState mutableStateMutableStateOf$default2 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(mutableStateMutableStateOf$default2);
                objRememberedValue4 = mutableStateMutableStateOf$default2;
            }
            final MutableState mutableState2 = (MutableState) objRememberedValue4;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(1849434622);
            Object objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                obj = null;
                Animatable animatableAnimatable$default2 = AnimatableKt.Animatable$default(z2 ? 0.0f : 1.0f, 0.0f, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(animatableAnimatable$default2);
                objRememberedValue5 = animatableAnimatable$default2;
            } else {
                obj = null;
            }
            Animatable animatable3 = (Animatable) objRememberedValue5;
            composerStartRestartGroup.endReplaceGroup();
            Boolean boolValueOf = Boolean.valueOf(GoalOverlay$lambda$274(mutableState2));
            composerStartRestartGroup.startReplaceGroup(-1224400529);
            boolean zChanged = composerStartRestartGroup.changed(z2) | composerStartRestartGroup.changedInstance(animatable3) | composerStartRestartGroup.changedInstance(goalBook);
            Object objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (zChanged || objRememberedValue6 == Composer.Companion.getEmpty()) {
                bool = boolValueOf;
                animatable = animatable3;
                objRememberedValue6 = new YearKt$GoalOverlay$1$1(z2, animatable3, goalBook, mutableState2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            } else {
                bool = boolValueOf;
                animatable = animatable3;
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(bool, (Function2) objRememberedValue6, composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(-1224400529);
            boolean zChanged2 = composerStartRestartGroup.changed(z2) | composerStartRestartGroup.changedInstance(goalBook);
            Object objRememberedValue7 = composerStartRestartGroup.rememberedValue();
            if (zChanged2 || objRememberedValue7 == Composer.Companion.getEmpty()) {
                Function0<Unit> function0 = new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m149invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m149invoke() {
                        YearKt.GoalOverlay$close(z2, goalBook, mutableState, mutableState2);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function0);
                objRememberedValue7 = function0;
            }
            composerStartRestartGroup.endReplaceGroup();
            BackHandlerKt.BackHandler(false, (Function0) objRememberedValue7, composerStartRestartGroup, 0, 1);
            Unit unit = Unit.INSTANCE;
            composerStartRestartGroup.startReplaceGroup(-1633490746);
            boolean zChanged3 = composerStartRestartGroup.changed(z) | composerStartRestartGroup.changedInstance(animatable2);
            Object objRememberedValue8 = composerStartRestartGroup.rememberedValue();
            if (zChanged3 || objRememberedValue8 == Composer.Companion.getEmpty()) {
                YearKt$GoalOverlay$3$1 yearKt$GoalOverlay$3$1 = new YearKt$GoalOverlay$3$1(z, animatable2, null);
                composerStartRestartGroup.updateRememberedValue(yearKt$GoalOverlay$3$1);
                objRememberedValue8 = yearKt$GoalOverlay$3$1;
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(unit, (Function2) objRememberedValue8, composerStartRestartGroup, 6);
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            Unit unit2 = Unit.INSTANCE;
            composerStartRestartGroup.startReplaceGroup(1849434622);
            Object objRememberedValue9 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue9 == Composer.Companion.getEmpty()) {
                YearKt$GoalOverlay$4$1 yearKt$GoalOverlay$4$1 = new PointerInputEventHandler() { // from class: explorer.YearKt$GoalOverlay$4$1
                    public final Object invoke(PointerInputScope $this$pointerInput, Continuation<? super Unit> continuation) {
                        Object objDetectTapGestures$default = TapGestureDetectorKt.detectTapGestures$default($this$pointerInput, (Function1) null, (Function1) null, (Function3) null, new Function1<Offset, Unit>() { // from class: explorer.YearKt$GoalOverlay$4$1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                                m150invokek4lQ0M(((Offset) p1).unbox-impl());
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke-k-4lQ0M, reason: not valid java name */
                            public final void m150invokek4lQ0M(long it) {
                            }
                        }, continuation, 7, (Object) null);
                        return objDetectTapGestures$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDetectTapGestures$default : Unit.INSTANCE;
                    }
                };
                composerStartRestartGroup.updateRememberedValue(yearKt$GoalOverlay$4$1);
                objRememberedValue9 = yearKt$GoalOverlay$4$1;
            }
            composerStartRestartGroup.endReplaceGroup();
            BoxWithConstraintsKt.BoxWithConstraints(WindowInsetsPaddingKt.windowInsetsPadding(SuspendingPointerInputFilterKt.pointerInput(modifierFillMaxSize$default, unit2, (PointerInputEventHandler) objRememberedValue9), WindowInsets_androidKt.getSafeDrawing(WindowInsets.Companion, composerStartRestartGroup, 6)), Alignment.Companion.getCenter(), false, ComposableLambdaKt.rememberComposableLambda(2118992715, true, new AnonymousClass5(z, animatable2, z2, goalBook, animatable, mutableState, mutableState2, iIntValue, list, mutableIntState), composerStartRestartGroup, 54), composerStartRestartGroup, 3120, 4);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup2 = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup2 != null) {
            scopeUpdateScopeEndRestartGroup2.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.GoalOverlay.6
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                    invoke((Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i4) {
                    YearKt.GoalOverlay(goalBook, list, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int GoalOverlay$lambda$268(MutableIntState $action$delegate) {
        IntState $this$getValue$iv = (IntState) $action$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean GoalOverlay$lambda$271(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GoalOverlay$lambda$272(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean GoalOverlay$lambda$274(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    private static final void GoalOverlay$lambda$275(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GoalOverlay$close(boolean detail, GoalBook $book, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2) {
        if (GoalOverlay$lambda$271(mutableState)) {
            GoalOverlay$lambda$272(mutableState, false);
        } else if (detail) {
            GoalOverlay$lambda$275(mutableState2, true);
        } else {
            $book.setPage(null);
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.YearKt$GoalOverlay$5, reason: invalid class name */
    static final class AnonymousClass5 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
        final /* synthetic */ MutableIntState $action$delegate;
        final /* synthetic */ GoalBook $book;
        final /* synthetic */ MutableState<Boolean> $closing$delegate;
        final /* synthetic */ boolean $create;
        final /* synthetic */ boolean $detail;
        final /* synthetic */ MutableState<Boolean> $entry$delegate;
        final /* synthetic */ int $index;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $motion;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $reveal;
        final /* synthetic */ List<Effort> $runs;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass5(boolean z, Animatable<Float, AnimationVector1D> animatable, boolean z2, GoalBook goalBook, Animatable<Float, AnimationVector1D> animatable2, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, int i, List<Effort> list, MutableIntState mutableIntState) {
            super(3);
            this.$create = z;
            this.$motion = animatable;
            this.$detail = z2;
            this.$book = goalBook;
            this.$reveal = animatable2;
            this.$entry$delegate = mutableState;
            this.$closing$delegate = mutableState2;
            this.$index = i;
            this.$runs = list;
            this.$action$delegate = mutableIntState;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final long invoke$lambda$4(MutableState<Offset> mutableState) {
            State $this$getValue$iv = (State) mutableState;
            return ((Offset) $this$getValue$iv.getValue()).unbox-impl();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invoke$lambda$5(MutableState<Offset> mutableState, long j) {
            Object value$iv = Offset.box-impl(j);
            mutableState.setValue(value$iv);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final String invoke$lambda$27$lambda$26$lambda$16(MutableState<String> mutableState) {
            State $this$getValue$iv = (State) mutableState;
            return (String) $this$getValue$iv.getValue();
        }

        private static final boolean invoke$lambda$27$lambda$26$lambda$19(MutableState<Boolean> mutableState) {
            State $this$getValue$iv = (State) mutableState;
            return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invoke$lambda$27$lambda$26$lambda$20(MutableState<Boolean> mutableState, boolean z) {
            Object value$iv = Boolean.valueOf(z);
            mutableState.setValue(value$iv);
        }

        public final void invoke(BoxWithConstraintsScope $this$BoxWithConstraints, Composer $composer, int $changed) {
            Function0 factory$iv$iv$iv;
            Function0 factory$iv$iv$iv2;
            Function0 factory$iv$iv$iv3;
            Composer $composer2;
            Composer $composer$iv;
            Function0 factory$iv$iv$iv4;
            Function0 factory$iv$iv$iv5;
            Function0 factory$iv$iv$iv6;
            Object value$iv;
            Intrinsics.checkNotNullParameter($this$BoxWithConstraints, "$this$BoxWithConstraints");
            int $dirty = $changed;
            if (($changed & 6) == 0) {
                $dirty |= $composer.changed($this$BoxWithConstraints) ? 4 : 2;
            }
            if (($dirty & 19) == 18 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(2118992715, $dirty, -1, "explorer.GoalOverlay.<anonymous> (Year.kt:1464)");
            }
            float arg0$iv = $this$BoxWithConstraints.getMaxHeight-D9Ej5fM();
            float arg0$iv2 = Dp.constructor-impl(arg0$iv * 0.25f);
            float minimumValue$iv = Dp.constructor-impl(116);
            float maximumValue$iv = Dp.constructor-impl(210);
            final float $this$coerceIn_u2d2z7ARbQ$iv = Dp.constructor-impl(RangesKt.coerceIn(arg0$iv2, minimumValue$iv, maximumValue$iv));
            $composer.startReplaceGroup(537503543);
            if (this.$create) {
                Modifier modifier = Modifier.Companion;
                $composer.startReplaceGroup(-1633490746);
                boolean invalid$iv = $composer.changedInstance(this.$motion) | $composer.changed($this$coerceIn_u2d2z7ARbQ$iv);
                final Animatable<Float, AnimationVector1D> animatable = this.$motion;
                Object it$iv = $composer.rememberedValue();
                if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                    Object value$iv2 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$GoalOverlay$5$1$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((GraphicsLayerScope) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                            Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                            float t = RangesKt.coerceIn(((Number) animatable.getValue()).floatValue() / 0.75f, 0.0f, 1.0f);
                            float f = 4;
                            float p = RangesKt.coerceAtLeast(((Number) animatable.getValue()).floatValue() - 0.75f, 0.0f) * f;
                            float u = t < 0.55f ? t / 0.55f : (t - 0.55f) / 0.45f;
                            float f2 = 1;
                            $this$graphicsLayer.setTranslationY((((-$this$graphicsLayer.toPx-0680j_4($this$coerceIn_u2d2z7ARbQ$iv)) / 2) - (((f * u) * (f2 - u)) * $this$graphicsLayer.toPx-0680j_4(t < 0.55f ? Dp.constructor-impl(72) : Dp.constructor-impl(44)))) * (f2 - p));
                            $this$graphicsLayer.setRotationZ(360 * t);
                            $this$graphicsLayer.setScaleX((12 * p * p) + f2);
                            $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
                            $this$graphicsLayer.setAlpha(RangesKt.coerceIn(f2 - (1.8f * p), 0.0f, 1.0f));
                        }
                    };
                    $composer.updateRememberedValue(value$iv2);
                    it$iv = value$iv2;
                }
                $composer.endReplaceGroup();
                Modifier modifier$iv = GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) it$iv);
                ComposerKt.sourceInformationMarkerStart($composer, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                Alignment contentAlignment$iv = Alignment.Companion.getTopStart();
                MeasurePolicy measurePolicy$iv = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
                int $changed$iv$iv = (0 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                CompositionLocalMap localMap$iv$iv = $composer.getCurrentCompositionLocalMap();
                Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer, modifier$iv);
                Function0 factory$iv$iv$iv7 = ComposeUiNode.Companion.getConstructor();
                int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer.startReusableNode();
                if ($composer.getInserting()) {
                    factory$iv$iv$iv6 = factory$iv$iv$iv7;
                    $composer.createNode(factory$iv$iv$iv6);
                } else {
                    factory$iv$iv$iv6 = factory$iv$iv$iv7;
                    $composer.useNode();
                }
                Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer);
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                    $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                    $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
                }
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
                int i = ($changed$iv$iv$iv >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScope boxScope = BoxScopeInstance.INSTANCE;
                int i2 = ((0 >> 6) & 112) | 6;
                float f = Dp.constructor-impl(114);
                long j = ((Color) YearKt.palette.get(0)).unbox-impl();
                $composer.startReplaceGroup(1849434622);
                Object it$iv2 = $composer.rememberedValue();
                if (it$iv2 == Composer.Companion.getEmpty()) {
                    value$iv = new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$2$1$1
                        public /* bridge */ /* synthetic */ Object invoke() {
                            m151invoke();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: collision with other method in class */
                        public final void m151invoke() {
                        }
                    };
                    $composer.updateRememberedValue(value$iv);
                } else {
                    value$iv = it$iv2;
                }
                $composer.endReplaceGroup();
                YearKt.m114GoalPluslPaDLhM(f, "Opening setup", j, (Function0) value$iv, $composer, 3126, 0);
                ComposerKt.sourceInformationMarkerEnd($composer);
                $composer.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
            }
            $composer.endReplaceGroup();
            $composer.startReplaceGroup(1849434622);
            Object it$iv3 = $composer.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv3 = SnapshotStateKt.mutableStateOf$default(Offset.box-impl(Offset.Companion.getZero-F1C5BW0()), (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer.updateRememberedValue(value$iv3);
                it$iv3 = value$iv3;
            }
            final MutableState panelOrigin$delegate = (MutableState) it$iv3;
            $composer.endReplaceGroup();
            if (((Number) this.$motion.getValue()).floatValue() >= 0.75f) {
                Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
                $composer.startReplaceGroup(5004770);
                Object it$iv4 = $composer.rememberedValue();
                if (it$iv4 == Composer.Companion.getEmpty()) {
                    Object value$iv4 = (Function1) new Function1<LayoutCoordinates, Unit>() { // from class: explorer.YearKt$GoalOverlay$5$3$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((LayoutCoordinates) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(LayoutCoordinates it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            YearKt.AnonymousClass5.invoke$lambda$5(panelOrigin$delegate, LayoutCoordinatesKt.positionInRoot(it));
                        }
                    };
                    $composer.updateRememberedValue(value$iv4);
                    it$iv4 = value$iv4;
                }
                $composer.endReplaceGroup();
                Modifier modifierOnGloballyPositioned = OnGloballyPositionedModifierKt.onGloballyPositioned(modifierFillMaxSize$default, (Function1) it$iv4);
                $composer.startReplaceGroup(-1224400529);
                boolean invalid$iv2 = $composer.changed(this.$detail) | $composer.changedInstance(this.$book) | $composer.changedInstance(this.$reveal) | $composer.changedInstance(this.$motion);
                final boolean z = this.$detail;
                final GoalBook goalBook = this.$book;
                final Animatable<Float, AnimationVector1D> animatable2 = this.$reveal;
                final Animatable<Float, AnimationVector1D> animatable3 = this.$motion;
                Object it$iv5 = $composer.rememberedValue();
                if (invalid$iv2 || it$iv5 == Composer.Companion.getEmpty()) {
                    Object value$iv5 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$GoalOverlay$5$4$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((GraphicsLayerScope) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                            Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                            if (z) {
                                $this$graphicsLayer.setShape(new GoalMask(Offset.minus-MK-Hz9U(goalBook.getOrigin(), YearKt.AnonymousClass5.invoke$lambda$4(panelOrigin$delegate)), ((Number) animatable2.getValue()).floatValue(), null));
                                $this$graphicsLayer.setClip(((Number) animatable2.getValue()).floatValue() < 1.0f);
                                $this$graphicsLayer.setAlpha(1.0f);
                            } else {
                                float f2 = (((Number) animatable3.getValue()).floatValue() - 0.75f) * 4;
                                $this$graphicsLayer.setAlpha(RangesKt.coerceIn(1.65f * f2, 0.0f, 1.0f));
                                $this$graphicsLayer.setScaleX(f2);
                                $this$graphicsLayer.setScaleY(f2);
                            }
                        }
                    };
                    $composer.updateRememberedValue(value$iv5);
                    it$iv5 = value$iv5;
                }
                $composer.endReplaceGroup();
                Modifier modifier$iv2 = WindowInsetsPadding_androidKt.imePadding(BackgroundKt.background-bw27NRU$default(GraphicsLayerModifierKt.graphicsLayer(modifierOnGloballyPositioned, (Function1) it$iv5), Color.Companion.getBlack-0d7_KjU(), (Shape) null, 2, (Object) null));
                Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getCenterHorizontally();
                final boolean z2 = this.$detail;
                final GoalBook goalBook2 = this.$book;
                final MutableState<Boolean> mutableState = this.$entry$delegate;
                final MutableState<Boolean> mutableState2 = this.$closing$delegate;
                final int i3 = this.$index;
                List<Effort> list = this.$runs;
                final Animatable<Float, AnimationVector1D> animatable4 = this.$reveal;
                final MutableIntState mutableIntState = this.$action$delegate;
                ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
                MeasurePolicy measurePolicy$iv2 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer, ((384 >> 3) & 14) | ((384 >> 3) & 112));
                int $changed$iv$iv2 = (384 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                CompositionLocalMap localMap$iv$iv2 = $composer.getCurrentCompositionLocalMap();
                Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer, modifier$iv2);
                Function0 factory$iv$iv$iv8 = ComposeUiNode.Companion.getConstructor();
                int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer.startReusableNode();
                if ($composer.getInserting()) {
                    factory$iv$iv$iv = factory$iv$iv$iv8;
                    $composer.createNode(factory$iv$iv$iv);
                } else {
                    factory$iv$iv$iv = factory$iv$iv$iv8;
                    $composer.useNode();
                }
                Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer);
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                    $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                    $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
                }
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
                int i4 = ($changed$iv$iv$iv2 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                int i5 = ((384 >> 6) & 112) | 6;
                ColumnScope $this$invoke_u24lambda_u2427 = ColumnScopeInstance.INSTANCE;
                Modifier modifier$iv$iv = PaddingKt.padding-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(15), 0.0f, 2, (Object) null);
                Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getSpaceBetween();
                Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getCenterVertically();
                ComposerKt.sourceInformationMarkerStart($composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicy$iv3 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer, ((438 >> 3) & 14) | ((438 >> 3) & 112));
                int $changed$iv$iv3 = (438 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                CompositionLocalMap localMap$iv$iv3 = $composer.getCurrentCompositionLocalMap();
                Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer, modifier$iv$iv);
                Function0 factory$iv$iv$iv9 = ComposeUiNode.Companion.getConstructor();
                int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer.startReusableNode();
                if ($composer.getInserting()) {
                    factory$iv$iv$iv2 = factory$iv$iv$iv9;
                    $composer.createNode(factory$iv$iv$iv2);
                } else {
                    factory$iv$iv$iv2 = factory$iv$iv$iv9;
                    $composer.useNode();
                }
                Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer);
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if ($this$Layout_u24lambda_u240$iv$iv3.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
                    $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
                    $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
                }
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
                int i6 = ($changed$iv$iv$iv3 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                RowScope rowScope = RowScopeInstance.INSTANCE;
                int i7 = ((438 >> 6) & 112) | 6;
                YearKt.m118LabelT042LqI("GOALS", 17.0f, YearKt.gray, null, true, $composer, 25014, 8);
                long j2 = Color.Companion.getWhite-0d7_KjU();
                Modifier modifier2 = SizeKt.size-3ABfNKs(Modifier.Companion, Dp.constructor-impl(48));
                $composer.startReplaceGroup(-1224400529);
                boolean invalid$iv3 = $composer.changed(z2) | $composer.changedInstance(goalBook2);
                Object it$iv6 = $composer.rememberedValue();
                if (invalid$iv3 || it$iv6 == Composer.Companion.getEmpty()) {
                    Object value$iv6 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$1$1$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(0);
                        }

                        public /* bridge */ /* synthetic */ Object invoke() {
                            m152invoke();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: collision with other method in class */
                        public final void m152invoke() {
                            YearKt.GoalOverlay$close(z2, goalBook2, mutableState, mutableState2);
                        }
                    };
                    $composer.updateRememberedValue(value$iv6);
                    it$iv6 = value$iv6;
                }
                $composer.endReplaceGroup();
                YearKt.m118LabelT042LqI("×", 26.0f, j2, PaddingKt.padding-qDBjuR0$default(ClickableKt.clickable-XHw0xAI$default(modifier2, false, (String) null, (Role) null, (Function0) it$iv6, 7, (Object) null), 0.0f, Dp.constructor-impl(7), 0.0f, 0.0f, 13, (Object) null), false, $composer, 438, 16);
                ComposerKt.sourceInformationMarkerEnd($composer);
                $composer.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                Modifier modifier$iv3 = ColumnScope.weight$default($this$invoke_u24lambda_u2427, SizeKt.width-3ABfNKs(Modifier.Companion, ComparisonsKt.minOf(Dp.box-impl($this$BoxWithConstraints.getMaxWidth-D9Ej5fM()), Dp.box-impl(Dp.constructor-impl(540))).unbox-impl()), 1.0f, false, 2, (Object) null);
                ComposerKt.sourceInformationMarkerStart($composer, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                Alignment contentAlignment$iv2 = Alignment.Companion.getTopStart();
                MeasurePolicy measurePolicy$iv4 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv2, false);
                int $changed$iv$iv4 = (0 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int compositeKeyHash$iv$iv4 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                CompositionLocalMap localMap$iv$iv4 = $composer.getCurrentCompositionLocalMap();
                Modifier materialized$iv$iv4 = ComposedModifierKt.materializeModifier($composer, modifier$iv3);
                Function0 factory$iv$iv$iv10 = ComposeUiNode.Companion.getConstructor();
                int $changed$iv$iv$iv4 = (($changed$iv$iv4 << 6) & 896) | 6;
                ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!($composer.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer.startReusableNode();
                if ($composer.getInserting()) {
                    factory$iv$iv$iv3 = factory$iv$iv$iv10;
                    $composer.createNode(factory$iv$iv$iv3);
                } else {
                    factory$iv$iv$iv3 = factory$iv$iv$iv10;
                    $composer.useNode();
                }
                Composer $this$Layout_u24lambda_u240$iv$iv4 = Updater.constructor-impl($composer);
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, measurePolicy$iv4, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, localMap$iv$iv4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 block$iv$iv$iv4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if ($this$Layout_u24lambda_u240$iv$iv4.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv4.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv4))) {
                    $this$Layout_u24lambda_u240$iv$iv4.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv4));
                    $this$Layout_u24lambda_u240$iv$iv4.apply(Integer.valueOf(compositeKeyHash$iv$iv4), block$iv$iv$iv4);
                }
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, materialized$iv$iv4, ComposeUiNode.Companion.getSetModifier());
                int i8 = ($changed$iv$iv$iv4 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScope boxScope2 = BoxScopeInstance.INSTANCE;
                int i9 = ((0 >> 6) & 112) | 6;
                if (i3 < 0 || YearKt.GoalOverlay$lambda$268(mutableIntState) == 2) {
                    $composer2 = $composer;
                    $composer$iv = $composer;
                    Composer $composer3 = $composer;
                    $composer3.startReplaceGroup(1093582194);
                    YearKt.SetupGoal(goalBook2, i3, $composer3, 0);
                    $composer3.endReplaceGroup();
                    ComposerKt.sourceInformationMarkerEnd($composer$iv);
                    $composer2.endNode();
                    ComposerKt.sourceInformationMarkerEnd($composer2);
                    ComposerKt.sourceInformationMarkerEnd($composer2);
                    ComposerKt.sourceInformationMarkerEnd($composer2);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    $composer.endNode();
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                } else {
                    if (YearKt.GoalOverlay$lambda$268(mutableIntState) != 0) {
                        $composer.startReplaceGroup(1093585067);
                        Modifier modifier$iv4 = PaddingKt.padding-3ABfNKs(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(24));
                        Arrangement.Vertical verticalArrangement$iv2 = Arrangement.INSTANCE.spacedBy-D5KLDUw(Dp.constructor-impl(18), Alignment.Companion.getCenterVertically());
                        Alignment.Horizontal horizontalAlignment$iv2 = Alignment.Companion.getCenterHorizontally();
                        $composer2 = $composer;
                        ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                        MeasurePolicy measurePolicy$iv5 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv2, horizontalAlignment$iv2, $composer, ((438 >> 3) & 14) | ((438 >> 3) & 112));
                        int $changed$iv$iv5 = (438 << 3) & 112;
                        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                        int compositeKeyHash$iv$iv5 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                        CompositionLocalMap localMap$iv$iv5 = $composer.getCurrentCompositionLocalMap();
                        Modifier materialized$iv$iv5 = ComposedModifierKt.materializeModifier($composer, modifier$iv4);
                        Function0 factory$iv$iv$iv11 = ComposeUiNode.Companion.getConstructor();
                        int $changed$iv$iv$iv5 = (($changed$iv$iv5 << 6) & 896) | 6;
                        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                        if (!($composer.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        $composer.startReusableNode();
                        if ($composer.getInserting()) {
                            factory$iv$iv$iv5 = factory$iv$iv$iv11;
                            $composer.createNode(factory$iv$iv$iv5);
                        } else {
                            factory$iv$iv$iv5 = factory$iv$iv$iv11;
                            $composer.useNode();
                        }
                        Composer $this$Layout_u24lambda_u240$iv$iv5 = Updater.constructor-impl($composer);
                        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, measurePolicy$iv5, ComposeUiNode.Companion.getSetMeasurePolicy());
                        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, localMap$iv$iv5, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                        Function2 block$iv$iv$iv5 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                        if ($this$Layout_u24lambda_u240$iv$iv5.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv5.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv5))) {
                            $this$Layout_u24lambda_u240$iv$iv5.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv5));
                            $this$Layout_u24lambda_u240$iv$iv5.apply(Integer.valueOf(compositeKeyHash$iv$iv5), block$iv$iv$iv5);
                        }
                        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, materialized$iv$iv5, ComposeUiNode.Companion.getSetModifier());
                        int i10 = ($changed$iv$iv$iv5 >> 6) & 14;
                        ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                        ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                        int i11 = ((438 >> 6) & 112) | 6;
                        YearKt.m118LabelT042LqI(goalBook2.getItems().get(i3).getName(), 32.0f, Color.Companion.getWhite-0d7_KjU(), null, true, $composer, 25008, 8);
                        if (YearKt.GoalOverlay$lambda$268(mutableIntState) == 1) {
                            $composer.startReplaceGroup(633980279);
                            $composer.startReplaceGroup(5004770);
                            Object it$iv7 = $composer.rememberedValue();
                            if (it$iv7 == Composer.Companion.getEmpty()) {
                                Object value$iv7 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$1$1$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke() {
                                        m153invoke();
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: collision with other method in class */
                                    public final void m153invoke() {
                                        mutableIntState.setIntValue(2);
                                    }
                                };
                                $composer.updateRememberedValue(value$iv7);
                                it$iv7 = value$iv7;
                            }
                            $composer.endReplaceGroup();
                            YearKt.GoalAction("EDIT GOAL", (Function0) it$iv7, $composer, 54);
                            long jColor = ColorKt.Color(4294926400L);
                            Modifier modifier3 = Modifier.Companion;
                            $composer.startReplaceGroup(5004770);
                            Object it$iv8 = $composer.rememberedValue();
                            if (it$iv8 == Composer.Companion.getEmpty()) {
                                Object value$iv8 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$1$2$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke() {
                                        m154invoke();
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: collision with other method in class */
                                    public final void m154invoke() {
                                        mutableIntState.setIntValue(3);
                                    }
                                };
                                $composer.updateRememberedValue(value$iv8);
                                it$iv8 = value$iv8;
                            }
                            $composer.endReplaceGroup();
                            YearKt.m118LabelT042LqI("DELETE GOAL", 19.0f, jColor, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier3, false, (String) null, (Role) null, (Function0) it$iv8, 7, (Object) null), Dp.constructor-impl(14)), true, $composer, 25014, 0);
                            $composer.endReplaceGroup();
                        } else {
                            $composer.startReplaceGroup(634195171);
                            YearKt.m118LabelT042LqI("Delete this goal and its entries? Your Samsung Health workouts will stay intact.", 15.0f, 0L, null, false, $composer, 54, 28);
                            $composer.startReplaceGroup(-1633490746);
                            boolean invalid$iv4 = $composer.changedInstance(goalBook2) | $composer.changed(i3);
                            Object it$iv9 = $composer.rememberedValue();
                            if (invalid$iv4 || it$iv9 == Composer.Companion.getEmpty()) {
                                Object value$iv9 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$1$3$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke() {
                                        m155invoke();
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: collision with other method in class */
                                    public final void m155invoke() {
                                        GoalBook goalBook3 = goalBook2;
                                        Iterable $this$filterIndexed$iv = goalBook2.getItems();
                                        int i12 = i3;
                                        Collection destination$iv$iv = new ArrayList();
                                        int index$iv$iv = 0;
                                        for (Object item$iv$iv$iv : $this$filterIndexed$iv) {
                                            int index$iv$iv$iv = index$iv$iv + 1;
                                            if (index$iv$iv < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            int i13 = index$iv$iv;
                                            int i14 = i13 != i12 ? 1 : 0;
                                            if (i14 != 0) {
                                                destination$iv$iv.add(item$iv$iv$iv);
                                            }
                                            index$iv$iv = index$iv$iv$iv;
                                        }
                                        goalBook3.save((List) destination$iv$iv);
                                        goalBook2.setFront(RangesKt.coerceAtMost(i3, Math.max(0, CollectionsKt.getLastIndex(goalBook2.getItems()))));
                                        goalBook2.setPage(null);
                                    }
                                };
                                $composer.updateRememberedValue(value$iv9);
                                it$iv9 = value$iv9;
                            }
                            $composer.endReplaceGroup();
                            YearKt.GoalAction("DELETE GOAL", (Function0) it$iv9, $composer, 6);
                            long j3 = Color.Companion.getWhite-0d7_KjU();
                            Modifier modifier4 = Modifier.Companion;
                            $composer.startReplaceGroup(-1224400529);
                            boolean invalid$iv5 = $composer.changed(z2) | $composer.changedInstance(goalBook2);
                            Object it$iv10 = $composer.rememberedValue();
                            if (invalid$iv5 || it$iv10 == Composer.Companion.getEmpty()) {
                                Object value$iv10 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$1$4$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke() {
                                        m156invoke();
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: collision with other method in class */
                                    public final void m156invoke() {
                                        YearKt.GoalOverlay$close(z2, goalBook2, mutableState, mutableState2);
                                    }
                                };
                                $composer.updateRememberedValue(value$iv10);
                                it$iv10 = value$iv10;
                            }
                            $composer.endReplaceGroup();
                            YearKt.m118LabelT042LqI("CANCEL", 18.0f, j3, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier4, false, (String) null, (Role) null, (Function0) it$iv10, 7, (Object) null), Dp.constructor-impl(14)), true, $composer, 25014, 0);
                            $composer.endReplaceGroup();
                        }
                        ComposerKt.sourceInformationMarkerEnd($composer);
                        $composer.endNode();
                        ComposerKt.sourceInformationMarkerEnd($composer);
                        ComposerKt.sourceInformationMarkerEnd($composer);
                        ComposerKt.sourceInformationMarkerEnd($composer);
                        $composer.endReplaceGroup();
                        $composer$iv = $composer;
                    } else {
                        $composer2 = $composer;
                        if (YearKt.GoalOverlay$lambda$271(mutableState)) {
                            $composer.startReplaceGroup(-457509810);
                            final RunAim g = goalBook2.getItems().get(i3);
                            $composer.startReplaceGroup(1849434622);
                            Object it$iv11 = $composer.rememberedValue();
                            if (it$iv11 == Composer.Companion.getEmpty()) {
                                Object value$iv11 = SnapshotStateKt.mutableStateOf$default("", (SnapshotMutationPolicy) null, 2, (Object) null);
                                $composer.updateRememberedValue(value$iv11);
                                it$iv11 = value$iv11;
                            }
                            final MutableState raw$delegate = (MutableState) it$iv11;
                            $composer.endReplaceGroup();
                            $composer.startReplaceGroup(1849434622);
                            Object it$iv12 = $composer.rememberedValue();
                            if (it$iv12 == Composer.Companion.getEmpty()) {
                                Object value$iv12 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                $composer.updateRememberedValue(value$iv12);
                                it$iv12 = value$iv12;
                            }
                            final MutableState invalid$delegate = (MutableState) it$iv12;
                            $composer.endReplaceGroup();
                            Modifier modifier$iv5 = PaddingKt.padding-3ABfNKs(ScrollKt.verticalScroll$default(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), ScrollKt.rememberScrollState(0, $composer, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null), Dp.constructor-impl(22));
                            Arrangement.Vertical verticalArrangement$iv3 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(18));
                            ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                            Alignment.Horizontal horizontalAlignment$iv3 = Alignment.Companion.getStart();
                            MeasurePolicy measurePolicy$iv6 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv3, horizontalAlignment$iv3, $composer, ((48 >> 3) & 14) | ((48 >> 3) & 112));
                            int $changed$iv$iv6 = (48 << 3) & 112;
                            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                            int compositeKeyHash$iv$iv6 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                            CompositionLocalMap localMap$iv$iv6 = $composer.getCurrentCompositionLocalMap();
                            Modifier materialized$iv$iv6 = ComposedModifierKt.materializeModifier($composer, modifier$iv5);
                            Function0 factory$iv$iv$iv12 = ComposeUiNode.Companion.getConstructor();
                            int $changed$iv$iv$iv6 = (($changed$iv$iv6 << 6) & 896) | 6;
                            $composer$iv = $composer;
                            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                            if (!($composer.getApplier() instanceof Applier)) {
                                ComposablesKt.invalidApplier();
                            }
                            $composer.startReusableNode();
                            if ($composer.getInserting()) {
                                factory$iv$iv$iv4 = factory$iv$iv$iv12;
                                $composer.createNode(factory$iv$iv$iv4);
                            } else {
                                factory$iv$iv$iv4 = factory$iv$iv$iv12;
                                $composer.useNode();
                            }
                            Composer $this$Layout_u24lambda_u240$iv$iv6 = Updater.constructor-impl($composer);
                            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv6, measurePolicy$iv6, ComposeUiNode.Companion.getSetMeasurePolicy());
                            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv6, localMap$iv$iv6, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                            Function2 block$iv$iv$iv6 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                            if ($this$Layout_u24lambda_u240$iv$iv6.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv6.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv6))) {
                                $this$Layout_u24lambda_u240$iv$iv6.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv6));
                                $this$Layout_u24lambda_u240$iv$iv6.apply(Integer.valueOf(compositeKeyHash$iv$iv6), block$iv$iv$iv6);
                            }
                            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv6, materialized$iv$iv6, ComposeUiNode.Companion.getSetModifier());
                            int i12 = ($changed$iv$iv$iv6 >> 6) & 14;
                            ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                            ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                            int i13 = ((48 >> 6) & 112) | 6;
                            YearKt.m118LabelT042LqI(g.getName(), 32.0f, Color.Companion.getWhite-0d7_KjU(), null, true, $composer, 25008, 8);
                            String str = "New measurement " + g.getUnit();
                            String strInvoke$lambda$27$lambda$26$lambda$16 = invoke$lambda$27$lambda$26$lambda$16(raw$delegate);
                            $composer.startReplaceGroup(5004770);
                            Object value$iv13 = $composer.rememberedValue();
                            if (value$iv13 == Composer.Companion.getEmpty()) {
                                value$iv13 = (Function1) new Function1<String, Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$2$1$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(1);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                                        invoke((String) p1);
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(String it) {
                                        Intrinsics.checkNotNullParameter(it, "it");
                                        raw$delegate.setValue(it);
                                    }
                                };
                                $composer.updateRememberedValue(value$iv13);
                            }
                            $composer.endReplaceGroup();
                            YearKt.GoalField(str, strInvoke$lambda$27$lambda$26$lambda$16, (Function1) value$iv13, $composer, 384);
                            $composer.startReplaceGroup(-1702541758);
                            if (invoke$lambda$27$lambda$26$lambda$19(invalid$delegate)) {
                                YearKt.m118LabelT042LqI("Enter a valid measurement.", 14.0f, ((Color) YearKt.palette.get(2)).unbox-impl(), null, false, $composer, 54, 24);
                            }
                            $composer.endReplaceGroup();
                            $composer.startReplaceGroup(-1224400529);
                            boolean invalid$iv6 = $composer.changedInstance(goalBook2) | $composer.changed(i3) | $composer.changedInstance(g);
                            Object it$iv13 = $composer.rememberedValue();
                            if (invalid$iv6 || it$iv13 == Composer.Companion.getEmpty()) {
                                Object value$iv14 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$2$2$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke() {
                                        m157invoke();
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: collision with other method in class */
                                    public final void m157invoke() {
                                        Collection destination$iv$iv;
                                        RunAim runAim;
                                        RunAim runAimCopy;
                                        Double n = YearKt.number(YearKt.AnonymousClass5.invoke$lambda$27$lambda$26$lambda$16(raw$delegate));
                                        if (n == null) {
                                            YearKt.AnonymousClass5.invoke$lambda$27$lambda$26$lambda$20(invalid$delegate, true);
                                            return;
                                        }
                                        GoalBook goalBook3 = goalBook2;
                                        Iterable $this$mapIndexed$iv = goalBook2.getItems();
                                        int i14 = i3;
                                        RunAim runAim2 = g;
                                        Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
                                        Collection destination$iv$iv3 = destination$iv$iv2;
                                        int index$iv$iv = 0;
                                        for (Object item$iv$iv : $this$mapIndexed$iv) {
                                            int index$iv$iv2 = index$iv$iv + 1;
                                            if (index$iv$iv < 0) {
                                                CollectionsKt.throwIndexOverflow();
                                            }
                                            RunAim item = (RunAim) item$iv$iv;
                                            int i15 = index$iv$iv;
                                            if (i15 != i14) {
                                                destination$iv$iv = destination$iv$iv3;
                                                runAim = runAim2;
                                                runAimCopy = item;
                                            } else {
                                                RunAim runAim3 = runAim2;
                                                destination$iv$iv = destination$iv$iv3;
                                                runAim = runAim2;
                                                runAimCopy = runAim3.copy((447 & 1) != 0 ? runAim3.name : null, (447 & 2) != 0 ? runAim3.kind : 0, (447 & 4) != 0 ? runAim3.target : 0.0d, (447 & 8) != 0 ? runAim3.event : 0, (447 & 16) != 0 ? runAim3.start : 0.0d, (447 & 32) != 0 ? runAim3.unit : null, (447 & 64) != 0 ? runAim3.log : CollectionsKt.plus(runAim2.getLog(), new GoalSample(System.currentTimeMillis(), n.doubleValue())), (447 & 128) != 0 ? runAim3.created : 0L, (447 & 256) != 0 ? runAim3.sample : false);
                                            }
                                            Collection destination$iv$iv4 = destination$iv$iv;
                                            destination$iv$iv4.add(runAimCopy);
                                            destination$iv$iv3 = destination$iv$iv4;
                                            index$iv$iv = index$iv$iv2;
                                            runAim2 = runAim;
                                        }
                                        goalBook3.save((List) destination$iv$iv3);
                                        YearKt.GoalOverlay$lambda$272(mutableState, false);
                                    }
                                };
                                $composer.updateRememberedValue(value$iv14);
                                it$iv13 = value$iv14;
                            }
                            $composer.endReplaceGroup();
                            YearKt.GoalAction("SAVE ENTRY", (Function0) it$iv13, $composer, 6);
                            ComposerKt.sourceInformationMarkerEnd($composer);
                            $composer.endNode();
                            ComposerKt.sourceInformationMarkerEnd($composer);
                            ComposerKt.sourceInformationMarkerEnd($composer);
                            ComposerKt.sourceInformationMarkerEnd($composer);
                            $composer.endReplaceGroup();
                        } else {
                            $composer$iv = $composer;
                            $composer.startReplaceGroup(1093651994);
                            RunAim runAim = goalBook2.getItems().get(i3);
                            $composer.startReplaceGroup(5004770);
                            boolean invalid$iv7 = $composer.changedInstance(animatable4);
                            Object it$iv14 = $composer.rememberedValue();
                            if (invalid$iv7 || it$iv14 == Composer.Companion.getEmpty()) {
                                Object value$iv15 = (Function0) new Function0<Float>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$3$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    /* renamed from: invoke, reason: merged with bridge method [inline-methods] */
                                    public final Float m158invoke() {
                                        return (Float) animatable4.getValue();
                                    }
                                };
                                $composer.updateRememberedValue(value$iv15);
                                it$iv14 = value$iv15;
                            }
                            Function0 function0 = (Function0) it$iv14;
                            $composer.endReplaceGroup();
                            $composer.startReplaceGroup(5004770);
                            Object it$iv15 = $composer.rememberedValue();
                            if (it$iv15 == Composer.Companion.getEmpty()) {
                                Object value$iv16 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$GoalOverlay$5$5$2$4$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke() {
                                        m159invoke();
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: collision with other method in class */
                                    public final void m159invoke() {
                                        YearKt.GoalOverlay$lambda$272(mutableState, true);
                                    }
                                };
                                $composer.updateRememberedValue(value$iv16);
                                it$iv15 = value$iv16;
                            }
                            $composer.endReplaceGroup();
                            YearKt.GoalDetail(runAim, list, function0, (Function0) it$iv15, $composer, 3072);
                            $composer.endReplaceGroup();
                        }
                    }
                    ComposerKt.sourceInformationMarkerEnd($composer$iv);
                    $composer2.endNode();
                    ComposerKt.sourceInformationMarkerEnd($composer2);
                    ComposerKt.sourceInformationMarkerEnd($composer2);
                    ComposerKt.sourceInformationMarkerEnd($composer2);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    $composer.endNode();
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                }
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String stamp(GoalSample r) {
        return Instant.ofEpochMilli(r.getTime()).atZone(ZoneId.systemDefault()).toLocalDate().format(DateTimeFormatter.ofPattern("MMM d, yyyy", Locale.US));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Modifier revealPart(Modifier $this$revealPart, final Function0<Float> function0, final float delay) {
        return GraphicsLayerModifierKt.graphicsLayer($this$revealPart, new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt.revealPart.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                invoke((GraphicsLayerScope) p1);
                return Unit.INSTANCE;
            }

            public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                float t = RangesKt.coerceIn((((Number) function0.invoke()).floatValue() - delay) / (1.0f - delay), 0.0f, 1.0f);
                float u = 1.0f - t;
                float pop = ((-u) * u * u * 2.5f) + 1.0f + (1.5f * u * u);
                $this$graphicsLayer.setAlpha(RangesKt.coerceAtMost(2.3f * t, 1.0f));
                $this$graphicsLayer.setScaleX((0.22f * pop) + 0.78f);
                $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
                $this$graphicsLayer.setTranslationY((1 - pop) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(72)));
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void GoalDetail(final RunAim g, final List<Effort> list, final Function0<Float> function0, final Function0<Unit> function02, Composer $composer, final int $changed) {
        String strShow;
        String subtitle;
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(1876340644);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(g) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(list) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty |= $composer3.changedInstance(function02) ? 2048 : 1024;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 1171) != 1170 || !$composer3.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1876340644, $dirty2, -1, "explorer.GoalDetail (Year.kt:1554)");
            }
            $composer3.startReplaceGroup(-1633490746);
            boolean invalid$iv = $composer3.changed(g) | $composer3.changed(list);
            Object it$iv = $composer3.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = g.measure(list);
                $composer3.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            List history = (List) it$iv;
            $composer3.endReplaceGroup();
            GoalSample best = g.best(history);
            double fraction = g.progress(history);
            if (best == null || (strShow = g.show(best.getValue())) == null) {
                strShow = "—";
            }
            String value = strShow;
            double gap = Math.abs(g.getTarget() - (best != null ? best.getValue() : 0.0d));
            if (history.isEmpty()) {
                subtitle = "AWAITING BASELINE";
            } else if (history.size() == 1 && g.getKind() != 2) {
                subtitle = "BASELINE SET";
            } else if (fraction >= 1.0d) {
                subtitle = "GOAL REACHED";
            } else if (best == null && g.getKind() == 1) {
                subtitle = "NO " + events.get(g.getEvent()) + " FINISH YET";
            } else {
                StringBuilder sbAppend = new StringBuilder().append(g.show(gap)).append(' ');
                String upperCase = g.getUnit().toUpperCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                subtitle = sbAppend.append(upperCase).append(" TO GOAL").toString();
            }
            $composer2 = $composer3;
            BoxWithConstraintsKt.BoxWithConstraints(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), (Alignment) null, false, ComposableLambdaKt.rememberComposableLambda(1969016826, true, new C00301(value, g, function0, best, subtitle, fraction, history, function02), $composer3, 54), $composer2, 3078, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.GoalDetail.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    YearKt.GoalDetail(g, list, function0, function02, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.YearKt$GoalDetail$1, reason: invalid class name and case insensitive filesystem */
    static final class C00301 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
        final /* synthetic */ Function0<Unit> $add;
        final /* synthetic */ GoalSample $best;
        final /* synthetic */ double $fraction;
        final /* synthetic */ RunAim $g;
        final /* synthetic */ List<GoalSample> $history;
        final /* synthetic */ Function0<Float> $progress;
        final /* synthetic */ String $subtitle;
        final /* synthetic */ String $value;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00301(String str, RunAim runAim, Function0<Float> function0, GoalSample goalSample, String str2, double d, List<GoalSample> list, Function0<Unit> function02) {
            super(3);
            this.$value = str;
            this.$g = runAim;
            this.$progress = function0;
            this.$best = goalSample;
            this.$subtitle = str2;
            this.$fraction = d;
            this.$history = list;
            this.$add = function02;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final float invoke$lambda$10$level(double low, double high, double n) {
            return (((float) ((n - low) / (high - low))) * 0.64f) + 0.22f;
        }

        public final void invoke(BoxWithConstraintsScope $this$BoxWithConstraints, Composer $composer, int $changed) {
            Function0 factory$iv$iv$iv;
            String upperCase;
            String str;
            RunAim runAim;
            Composer $composer$iv;
            Double dValueOf;
            RunAim runAim2;
            Double dValueOf2;
            Function0 factory$iv$iv$iv2;
            Object value$iv;
            String str2;
            Function0 factory$iv$iv$iv3;
            String str3;
            GoalSample it;
            GoalSample it2;
            Function0 factory$iv$iv$iv4;
            Intrinsics.checkNotNullParameter($this$BoxWithConstraints, "$this$BoxWithConstraints");
            int $dirty = $changed;
            if (($changed & 6) == 0) {
                $dirty |= $composer.changed($this$BoxWithConstraints) ? 4 : 2;
            }
            if (($dirty & 19) == 18 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1969016826, $dirty, -1, "explorer.GoalDetail.<anonymous> (Year.kt:1568)");
            }
            float fMin = Math.min(($this$BoxWithConstraints.getMaxWidth-D9Ej5fM() * 1.44f) / Math.max(4, this.$value.length()), $this$BoxWithConstraints.getMaxHeight-D9Ej5fM() * 0.21f);
            CompositionLocal this_$iv = CompositionLocalsKt.getLocalDensity();
            ComposerKt.sourceInformationMarkerStart($composer, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer);
            float font = fMin / ((Density) objConsume).getFontScale();
            Dp dp = Dp.box-impl(Dp.constructor-impl(225));
            float arg0$iv = $this$BoxWithConstraints.getMaxHeight-D9Ej5fM();
            float chartHeight = ComparisonsKt.maxOf(dp, Dp.box-impl(Dp.constructor-impl(arg0$iv * 0.46f))).unbox-impl();
            Modifier modifier$iv = PaddingKt.padding-VpY3zN4$default(ScrollKt.verticalScroll$default(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), ScrollKt.rememberScrollState(0, $composer, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null), Dp.constructor-impl(12), 0.0f, 2, (Object) null);
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getCenterHorizontally();
            RunAim runAim3 = this.$g;
            Function0<Float> function0 = this.$progress;
            GoalSample it3 = this.$best;
            String str4 = this.$value;
            String str5 = this.$subtitle;
            double d = this.$fraction;
            List<GoalSample> list = this.$history;
            Function0<Unit> function02 = this.$add;
            ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer, ((384 >> 3) & 14) | ((384 >> 3) & 112));
            int $changed$iv$iv = (384 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap localMap$iv$iv = $composer.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer, modifier$iv);
            Function0 factory$iv$iv$iv5 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv5;
                $composer.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv5;
                $composer.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            Composer $composer$iv2 = $composer;
            ComposerKt.sourceInformationMarkerStart($composer$iv2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i2 = ((384 >> 6) & 112) | 6;
            YearKt.m118LabelT042LqI(runAim3.getName(), 27.0f, Color.Companion.getWhite-0d7_KjU(), YearKt.revealPart(Modifier.Companion, function0, 0.13f), true, $composer$iv2, 25008, 0);
            StringBuilder sbAppend = new StringBuilder().append(runAim3.getTitle()).append("   ·   ");
            if (runAim3.getSample()) {
                upperCase = "SAMPLE";
            } else {
                if (it3 != null) {
                    String strStamp = YearKt.stamp(it3);
                    Intrinsics.checkNotNullExpressionValue(strStamp, "access$stamp(...)");
                    upperCase = strStamp.toUpperCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                    if (upperCase == null) {
                    }
                }
                upperCase = "AWAITING DATA";
            }
            YearKt.m118LabelT042LqI(sbAppend.append(upperCase).toString(), 15.0f, YearKt.gray, YearKt.revealPart(Modifier.Companion, function0, 0.15f), true, $composer$iv2, 25008, 0);
            SpacerKt.Spacer(SizeKt.height-3ABfNKs(Modifier.Companion, Dp.constructor-impl(8)), $composer$iv2, 6);
            YearKt.m118LabelT042LqI(str4, font, Color.Companion.getWhite-0d7_KjU(), YearKt.revealPart(Modifier.Companion, function0, 0.18f), true, $composer$iv2, 24960, 0);
            YearKt.m118LabelT042LqI(str5, 25.0f, ((Color) YearKt.palette.get(0)).unbox-impl(), YearKt.revealPart(Modifier.Companion, function0, 0.29f), true, $composer$iv2, 24624, 0);
            StringBuilder sbAppend2 = new StringBuilder().append((int) (d * 100)).append("%   ·   ");
            switch (runAim3.getKind()) {
                case 0:
                    str = "Longest single run";
                    break;
                case 1:
                    str = "Best qualifying full-run time";
                    break;
                default:
                    str = "Latest measurement";
                    break;
            }
            YearKt.m118LabelT042LqI(sbAppend2.append(str).toString(), 13.0f, YearKt.gray, YearKt.revealPart(Modifier.Companion, function0, 0.3f), false, $composer$iv2, 432, 16);
            GoalSample it4 = (GoalSample) CollectionsKt.firstOrNull(list);
            $composer$iv2.startReplaceGroup(-1082169916);
            if (it4 == null) {
                runAim = runAim3;
            } else {
                runAim = runAim3;
                YearKt.m118LabelT042LqI("Baseline " + runAim.show(it4.getValue()) + ' ' + runAim.getUnit(), 13.0f, YearKt.gray, PaddingKt.padding-qDBjuR0$default(YearKt.revealPart(Modifier.Companion, function0, 0.3f), 0.0f, Dp.constructor-impl(4), 0.0f, 0.0f, 13, (Object) null), false, $composer$iv2, 432, 16);
                Unit unit = Unit.INSTANCE;
                Unit unit2 = Unit.INSTANCE;
            }
            $composer$iv2.endReplaceGroup();
            SpacerKt.Spacer(SizeKt.height-3ABfNKs(Modifier.Companion, Dp.constructor-impl(12)), $composer$iv2, 6);
            final List points = list.subList(Math.max(0, list.size() - 13), list.size());
            double target = runAim.getTarget();
            Iterator<T> it5 = points.iterator();
            if (it5.hasNext()) {
                double value = ((GoalSample) it5.next()).getValue();
                while (it5.hasNext()) {
                    value = Math.max(value, ((GoalSample) it5.next()).getValue());
                    $composer$iv2 = $composer$iv2;
                }
                $composer$iv = $composer$iv2;
                dValueOf = Double.valueOf(value);
            } else {
                $composer$iv = $composer$iv2;
                dValueOf = null;
            }
            final double high = Math.max(target, Math.max(dValueOf != null ? dValueOf.doubleValue() : 0.0d, 0.001d));
            double target2 = runAim.getTarget();
            Iterator<T> it6 = points.iterator();
            if (it6.hasNext()) {
                double value2 = ((GoalSample) it6.next()).getValue();
                while (it6.hasNext()) {
                    value2 = Math.min(value2, ((GoalSample) it6.next()).getValue());
                    runAim = runAim;
                }
                runAim2 = runAim;
                dValueOf2 = Double.valueOf(value2);
            } else {
                runAim2 = runAim;
                dValueOf2 = null;
            }
            final double low = Math.min(target2, dValueOf2 != null ? dValueOf2.doubleValue() : 0.0d) * 0.86d;
            Modifier modifier$iv2 = YearKt.revealPart(SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), chartHeight), function0, 0.34f);
            ComposerKt.sourceInformationMarkerStart($composer$iv2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            Alignment contentAlignment$iv = Alignment.Companion.getTopStart();
            MeasurePolicy measurePolicy$iv2 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
            int $changed$iv$iv2 = (0 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer$iv2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer$iv2, 0);
            CompositionLocalMap localMap$iv$iv2 = $composer$iv2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer$iv2, modifier$iv2);
            Function0 factory$iv$iv$iv6 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer$iv2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer$iv2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer$iv2.startReusableNode();
            if ($composer$iv2.getInserting()) {
                factory$iv$iv$iv2 = factory$iv$iv$iv6;
                $composer$iv2.createNode(factory$iv$iv$iv2);
            } else {
                factory$iv$iv$iv2 = factory$iv$iv$iv6;
                $composer$iv2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer$iv2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer$iv2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            int i4 = ((0 >> 6) & 112) | 6;
            BoxScope $this$invoke_u24lambda_u2410_u24lambda_u246 = BoxScopeInstance.INSTANCE;
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer$iv2.startReplaceGroup(-1224400529);
            final RunAim runAim4 = runAim2;
            boolean invalid$iv = $composer$iv2.changedInstance(points) | $composer$iv2.changed(low) | $composer$iv2.changed(high) | $composer$iv2.changedInstance(runAim4);
            Object it$iv = $composer$iv2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                value$iv = new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$GoalDetail$1$1$3$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        int xCurrent;
                        int i5;
                        float fIntBitsToFloat;
                        float fInvoke$lambda$10$level;
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv2 >> 32);
                        float step = Float.intBitsToFloat(bits$iv$iv$iv) / 13.0f;
                        int xCurrent2 = points.isEmpty() ? -1 : Math.max(6, points.size() - 1);
                        if (xCurrent2 >= 0) {
                            long jColor = ColorKt.Color(4280624423L);
                            float x$iv = xCurrent2 * step;
                            long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                            long v2$iv$iv = Float.floatToRawIntBits(0.0f);
                            long j = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                            long arg0$iv3 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv2 = (int) (arg0$iv3 & 4294967295L);
                            float height$iv = Float.intBitsToFloat(bits$iv$iv$iv2);
                            long v1$iv$iv2 = Float.floatToRawIntBits(step);
                            long v2$iv$iv2 = Float.floatToRawIntBits(height$iv);
                            xCurrent = xCurrent2;
                            i5 = 1;
                            DrawScope.drawRect-n-J9OG0$default($this$Canvas, jColor, j, Size.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                        } else {
                            xCurrent = xCurrent2;
                            i5 = 1;
                        }
                        int i6 = 0;
                        while (i6 < 13) {
                            int xCurrent3 = xCurrent;
                            int j2 = (points.size() - i5) - (xCurrent3 - i6);
                            GoalSample pt = (GoalSample) CollectionsKt.getOrNull(points, j2);
                            long ink = pt == null ? YearKt.surface : i6 == xCurrent3 ? Color.Companion.getWhite-0d7_KjU() : ColorKt.lerp-jxsXWHM(((Color) YearKt.palette.get(0)).unbox-impl(), ((Color) YearKt.palette.get(2)).unbox-impl(), j2 / Math.max(i5, points.size() - i5));
                            long arg0$iv4 = $this$Canvas.getSize-NH-jbRc();
                            if (pt == null) {
                                int bits$iv$iv$iv3 = (int) (arg0$iv4 & 4294967295L);
                                fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv3);
                                fInvoke$lambda$10$level = 0.035f;
                            } else {
                                int bits$iv$iv$iv4 = (int) (arg0$iv4 & 4294967295L);
                                fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv4);
                                fInvoke$lambda$10$level = YearKt.C00301.invoke$lambda$10$level(low, high, pt.getValue());
                            }
                            float h = fIntBitsToFloat * fInvoke$lambda$10$level;
                            Brush.Companion companion = Brush.Companion;
                            Color[] colorArr = new Color[3];
                            colorArr[0] = Color.box-impl(ink);
                            colorArr[i5] = Color.box-impl(Color.copy-wmQWz5c$default(ink, 0.75f, 0.0f, 0.0f, 0.0f, 14, (Object) null));
                            colorArr[2] = Color.box-impl(Color.copy-wmQWz5c$default(ink, 0.06f, 0.0f, 0.0f, 0.0f, 14, (Object) null));
                            List listListOf = CollectionsKt.listOf(colorArr);
                            long arg0$iv5 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv5 = (int) (arg0$iv5 & 4294967295L);
                            float fIntBitsToFloat2 = Float.intBitsToFloat(bits$iv$iv$iv5) - h;
                            long arg0$iv6 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv6 = (int) (arg0$iv6 & 4294967295L);
                            Brush brush = Brush.Companion.verticalGradient-8A-3gB4$default(companion, listListOf, fIntBitsToFloat2, Float.intBitsToFloat(bits$iv$iv$iv6), 0, 8, (Object) null);
                            float x$iv2 = i6 * step;
                            long arg0$iv7 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv7 = (int) (arg0$iv7 & 4294967295L);
                            float y$iv = Float.intBitsToFloat(bits$iv$iv$iv7) - h;
                            long v1$iv$iv3 = Float.floatToRawIntBits(x$iv2);
                            long v2$iv$iv3 = Float.floatToRawIntBits(y$iv);
                            long j3 = Offset.constructor-impl((v1$iv$iv3 << 32) | (v2$iv$iv3 & 4294967295L));
                            float width$iv = step + 0.4f;
                            long v1$iv$iv4 = Float.floatToRawIntBits(width$iv);
                            long v2$iv$iv4 = Float.floatToRawIntBits(h);
                            DrawScope.drawRect-AsUm42w$default($this$Canvas, brush, j3, Size.constructor-impl((v1$iv$iv4 << 32) | (v2$iv$iv4 & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                            i6++;
                            xCurrent = xCurrent3;
                        }
                        int xCurrent4 = xCurrent;
                        long arg0$iv8 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv8 = (int) (arg0$iv8 & 4294967295L);
                        float y = Float.intBitsToFloat(bits$iv$iv$iv8) * (i5 - YearKt.C00301.invoke$lambda$10$level(low, high, runAim4.getTarget()));
                        int i7 = 0;
                        while (i7 < 32) {
                            int i8 = i7;
                            long arg0$iv9 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv9 = (int) (arg0$iv9 >> 32);
                            float x = (i8 * Float.intBitsToFloat(bits$iv$iv$iv9)) / 32;
                            long j4 = Color.copy-wmQWz5c$default(Color.Companion.getWhite-0d7_KjU(), 0.8f, 0.0f, 0.0f, 0.0f, 14, (Object) null);
                            long v1$iv$iv5 = Float.floatToRawIntBits(x);
                            long v2$iv$iv5 = Float.floatToRawIntBits(y);
                            long j5 = Offset.constructor-impl((v1$iv$iv5 << 32) | (v2$iv$iv5 & 4294967295L));
                            long arg0$iv10 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv10 = (int) (arg0$iv10 >> 32);
                            float x$iv3 = x + (Float.intBitsToFloat(bits$iv$iv$iv10) / 60);
                            long v1$iv$iv6 = Float.floatToRawIntBits(x$iv3);
                            long v2$iv$iv6 = Float.floatToRawIntBits(y);
                            DrawScope.drawLine-NGM6Ib0$default($this$Canvas, j4, j5, Offset.constructor-impl((v1$iv$iv6 << 32) | (v2$iv$iv6 & 4294967295L)), $this$Canvas.toPx-0680j_4(Dp.constructor-impl(1)), 0, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 496, (Object) null);
                            i7++;
                            xCurrent4 = xCurrent4;
                        }
                    }
                };
                $composer$iv2.updateRememberedValue(value$iv);
            } else {
                value$iv = it$iv;
            }
            $composer$iv2.endReplaceGroup();
            CanvasKt.Canvas(modifierFillMaxSize$default, (Function1) value$iv, $composer$iv2, 6);
            String str6 = "Goal " + runAim4.show(runAim4.getTarget()) + ' ' + runAim4.getUnit();
            long j = Color.Companion.getBlack-0d7_KjU();
            Modifier modifierAlign = $this$invoke_u24lambda_u2410_u24lambda_u246.align(Modifier.Companion, Alignment.Companion.getTopCenter());
            float other$iv = 1 - invoke$lambda$10$level(low, high, runAim4.getTarget());
            float arg0$iv2 = Dp.constructor-impl(chartHeight * other$iv);
            float other$iv2 = Dp.constructor-impl(12);
            YearKt.m118LabelT042LqI(str6, 12.0f, j, PaddingKt.padding-VpY3zN4(BackgroundKt.background-bw27NRU(OffsetKt.offset-VpY3zN4$default(modifierAlign, 0.0f, Dp.constructor-impl(arg0$iv2 - other$iv2), 1, (Object) null), Color.Companion.getWhite-0d7_KjU(), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(5))), Dp.constructor-impl(9), Dp.constructor-impl(5)), false, $composer$iv2, 432, 16);
            $composer$iv2.startReplaceGroup(324101794);
            if (runAim4.getKind() != 2 || runAim4.getSample()) {
                str2 = "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp";
            } else {
                Modifier modifier$iv$iv = PaddingKt.padding-qDBjuR0$default($this$invoke_u24lambda_u2410_u24lambda_u246.align(Modifier.Companion, Alignment.Companion.getBottomCenter()), 0.0f, 0.0f, 0.0f, Dp.constructor-impl(2), 7, (Object) null);
                ComposerKt.sourceInformationMarkerStart($composer$iv2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                Alignment contentAlignment$iv2 = Alignment.Companion.getTopStart();
                MeasurePolicy measurePolicy$iv3 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv2, false);
                int $changed$iv$iv3 = (0 << 3) & 112;
                ComposerKt.sourceInformationMarkerStart($composer$iv2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer$iv2, 0);
                CompositionLocalMap localMap$iv$iv3 = $composer$iv2.getCurrentCompositionLocalMap();
                Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer$iv2, modifier$iv$iv);
                Function0 factory$iv$iv$iv7 = ComposeUiNode.Companion.getConstructor();
                int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
                str2 = "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp";
                ComposerKt.sourceInformationMarkerStart($composer$iv2, -692256719, str2);
                if (!($composer$iv2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                $composer$iv2.startReusableNode();
                if ($composer$iv2.getInserting()) {
                    factory$iv$iv$iv4 = factory$iv$iv$iv7;
                    $composer$iv2.createNode(factory$iv$iv$iv4);
                } else {
                    factory$iv$iv$iv4 = factory$iv$iv$iv7;
                    $composer$iv2.useNode();
                }
                Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer$iv2);
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if ($this$Layout_u24lambda_u240$iv$iv3.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
                    $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
                    $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
                }
                Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
                int i5 = ($changed$iv$iv$iv3 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer$iv2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScope boxScope = BoxScopeInstance.INSTANCE;
                int i6 = ((0 >> 6) & 112) | 6;
                YearKt.m114GoalPluslPaDLhM(Dp.constructor-impl(65), "Add measurement", 0L, function02, $composer$iv2, 54, 4);
                ComposerKt.sourceInformationMarkerEnd($composer$iv2);
                $composer$iv2.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer$iv2);
                ComposerKt.sourceInformationMarkerEnd($composer$iv2);
                ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            }
            $composer$iv2.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            $composer$iv2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            Modifier modifier$iv3 = PaddingKt.padding-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0.0f, Dp.constructor-impl(10), 1, (Object) null);
            Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getSpaceBetween();
            ComposerKt.sourceInformationMarkerStart($composer$iv2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getTop();
            MeasurePolicy measurePolicy$iv4 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer$iv2, ((54 >> 3) & 14) | ((54 >> 3) & 112));
            int $changed$iv$iv4 = (54 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer$iv2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv4 = ComposablesKt.getCurrentCompositeKeyHash($composer$iv2, 0);
            CompositionLocalMap localMap$iv$iv4 = $composer$iv2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv4 = ComposedModifierKt.materializeModifier($composer$iv2, modifier$iv3);
            Function0 factory$iv$iv$iv8 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv4 = (($changed$iv$iv4 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer$iv2, -692256719, str2);
            if (!($composer$iv2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer$iv2.startReusableNode();
            if ($composer$iv2.getInserting()) {
                factory$iv$iv$iv3 = factory$iv$iv$iv8;
                $composer$iv2.createNode(factory$iv$iv$iv3);
            } else {
                factory$iv$iv$iv3 = factory$iv$iv$iv8;
                $composer$iv2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv4 = Updater.constructor-impl($composer$iv2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, measurePolicy$iv4, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, localMap$iv$iv4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv4.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv4.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv4))) {
                $this$Layout_u24lambda_u240$iv$iv4.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv4));
                $this$Layout_u24lambda_u240$iv$iv4.apply(Integer.valueOf(compositeKeyHash$iv$iv4), block$iv$iv$iv4);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, materialized$iv$iv4, ComposeUiNode.Companion.getSetModifier());
            int i7 = ($changed$iv$iv$iv4 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer$iv2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i8 = ((54 >> 6) & 112) | 6;
            $composer$iv2.startReplaceGroup(-2003352219);
            if (runAim4.getSample() || points.size() <= 1 || (it2 = (GoalSample) CollectionsKt.firstOrNull(points)) == null) {
                str3 = "access$stamp(...)";
            } else {
                String strStamp2 = YearKt.stamp(it2);
                str3 = "access$stamp(...)";
                Intrinsics.checkNotNullExpressionValue(strStamp2, str3);
                YearKt.m118LabelT042LqI(strStamp2, 11.0f, 0L, null, false, $composer$iv2, 48, 28);
                Unit unit3 = Unit.INSTANCE;
                Unit unit4 = Unit.INSTANCE;
            }
            $composer$iv2.endReplaceGroup();
            $composer$iv2.startReplaceGroup(-2003349101);
            if (!runAim4.getSample() && (it = (GoalSample) CollectionsKt.lastOrNull(points)) != null) {
                String strStamp3 = YearKt.stamp(it);
                Intrinsics.checkNotNullExpressionValue(strStamp3, str3);
                YearKt.m118LabelT042LqI(strStamp3, 11.0f, 0L, null, false, $composer$iv2, 48, 28);
                Unit unit5 = Unit.INSTANCE;
                Unit unit6 = Unit.INSTANCE;
            }
            $composer$iv2.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            $composer$iv2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            ComposerKt.sourceInformationMarkerEnd($composer$iv2);
            ComposerKt.sourceInformationMarkerEnd($composer$iv);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GoalTrend trend(RunAim $this$trend, List<GoalSample> list, long today) {
        int i;
        Iterable $this$map$iv;
        double value;
        LinkedHashMap daily = new LinkedHashMap();
        ZoneId zone = ZoneId.systemDefault();
        double record = 0.0d;
        Iterator<T> it = list.iterator();
        int i2 = 0;
        while (true) {
            i = 1;
            if (!it.hasNext()) {
                break;
            }
            int i3 = i2;
            i2++;
            GoalSample s = (GoalSample) it.next();
            long day = $this$trend.getSample() ? i3 : Instant.ofEpochMilli(s.getTime()).atZone(zone).toLocalDate().toEpochDay();
            if (i3 == 0 || $this$trend.getKind() == 2) {
                value = s.getValue();
            } else {
                value = $this$trend.getKind() == 0 ? Math.max(record, s.getValue()) : Math.min(record, s.getValue());
            }
            record = value;
            daily.put(Long.valueOf(day), Double.valueOf(record));
        }
        Set setKeySet = daily.keySet();
        Intrinsics.checkNotNullExpressionValue(setKeySet, "<get-keys>(...)");
        List days = CollectionsKt.toList(setKeySet);
        GoalSample goalSample = (GoalSample) CollectionsKt.firstOrNull(list);
        double base = goalSample != null ? goalSample.getValue() : $this$trend.getTarget();
        double span = $this$trend.getTarget() - base;
        Iterable iterableValues = daily.values();
        Intrinsics.checkNotNullExpressionValue(iterableValues, "<get-values>(...)");
        Iterable $this$map$iv2 = iterableValues;
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv2, 10));
        Iterable $this$mapTo$iv$iv = $this$map$iv2;
        Iterator it2 = $this$mapTo$iv$iv.iterator();
        while (true) {
            Iterable $this$mapTo$iv$iv2 = $this$mapTo$iv$iv;
            double dMin = 0.0d;
            if (!it2.hasNext()) {
                break;
            }
            Object item$iv$iv = it2.next();
            Double it3 = (Double) item$iv$iv;
            if ((span == 0.0d ? i : 0) != 0) {
                $this$map$iv = $this$map$iv2;
            } else if (($this$trend.getKind() != 0 || span >= 0.0d) && ($this$trend.getKind() != i || span <= 0.0d)) {
                $this$map$iv = $this$map$iv2;
                dMin = Math.min(1.0d, (it3.doubleValue() - base) / span);
            } else {
                $this$map$iv = $this$map$iv2;
            }
            destination$iv$iv.add(Double.valueOf(dMin));
            $this$mapTo$iv$iv = $this$mapTo$iv$iv2;
            $this$map$iv2 = $this$map$iv;
            i = 1;
        }
        List scores = (List) destination$iv$iv;
        if ($this$trend.getSample()) {
            return trend$result$default(days, scores, "Sample entries have no real dates.", null, 8, null);
        }
        if ($this$trend.progress(list) >= 1.0d) {
            return trend$result$default(days, scores, "Goal reached", null, 8, null);
        }
        if (days.isEmpty()) {
            return trend$result$default(days, scores, "Waiting for your first qualifying run.", null, 8, null);
        }
        if ((span == 0.0d) || (($this$trend.getKind() == 0 && span < 0.0d) || ($this$trend.getKind() == 1 && span > 0.0d))) {
            return trend$result$default(days, scores, "Repeat your baseline to confirm the goal.", null, 8, null);
        }
        int start = Math.max(0, days.size() - 10);
        long duration = ((Number) CollectionsKt.last(days)).longValue() - ((Number) days.get(start)).longValue();
        if (days.size() < 3 || duration < 7) {
            return trend$result$default(days, scores, "Log progress on at least 3 days spanning a week.", null, 8, null);
        }
        Object objLast = CollectionsKt.last(days);
        Intrinsics.checkNotNullExpressionValue(objLast, "last(...)");
        if (today - ((Number) objLast).longValue() > 30) {
            return trend$result$default(days, scores, "Log a recent result to refresh your forecast.", null, 8, null);
        }
        int n = days.size() - start;
        int size = days.size();
        double xx = 0.0d;
        double xy = 0.0d;
        double xx2 = 0.0d;
        double xy2 = 0.0d;
        for (int i4 = start; i4 < size; i4++) {
            double t = ((Number) days.get(i4)).longValue() - ((Number) days.get(start)).longValue();
            xx2 += t;
            xy2 += ((Number) scores.get(i4)).doubleValue();
            xx += t * t;
            xy += ((Number) scores.get(i4)).doubleValue() * t;
        }
        double slope = ((n * xy) - (xx2 * xy2)) / ((n * xx) - (xx2 * xx2));
        if (slope <= 0.0d) {
            return trend$result$default(days, scores, "No upward trend in recent progress.", null, 8, null);
        }
        double remaining = Math.ceil((1 - ((Number) CollectionsKt.last(scores)).doubleValue()) / slope);
        if (remaining > 730.0d) {
            return trend$result$default(days, scores, "The estimate extends beyond two years.", null, 8, null);
        }
        long eta = ((Number) CollectionsKt.last(days)).longValue() + ((long) remaining);
        return eta <= today ? trend$result$default(days, scores, "A new result will help update the estimate.", null, 8, null) : trend$result(days, scores, "Projected at your pace over the last " + n + " active days.", Long.valueOf(eta));
    }

    private static final GoalTrend trend$result(List<Long> list, List<Double> list2, String reason, Long date) {
        return new GoalTrend(list, list2, date, reason);
    }

    static /* synthetic */ GoalTrend trend$result$default(List list, List list2, String str, Long l, int i, Object obj) {
        if ((i & 8) != 0) {
            l = null;
        }
        return trend$result(list, list2, str, l);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: GoalInsights-TDGSqEk, reason: not valid java name */
    public static final void m113GoalInsightsTDGSqEk(final GoalBook book, final List<Effort> list, final float width, Composer $composer, final int $changed) {
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(1897529728);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(book) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(list) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changed(width) ? 256 : 128;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 147) != 146 || !$composer3.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1897529728, $dirty2, -1, "explorer.GoalInsights (Year.kt:1660)");
            }
            int iCoerceIn = RangesKt.coerceIn(book.getFront(), 0, CollectionsKt.getLastIndex(book.getItems()));
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv = $composer3.changedInstance(book);
            Object it$iv = $composer3.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = (Function0) new Function0<Integer>() { // from class: explorer.YearKt$GoalInsights$pager$1$1
                    {
                        super(0);
                    }

                    /* renamed from: invoke, reason: merged with bridge method [inline-methods] */
                    public final Integer m148invoke() {
                        return Integer.valueOf(book.getItems().size());
                    }
                };
                $composer3.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            $composer3.endReplaceGroup();
            PagerState pager = PagerStateKt.rememberPagerState(iCoerceIn, 0.0f, (Function0) it$iv, $composer3, 0, 2);
            CompositionLocal this_$iv = AndroidCompositionLocals_androidKt.getLocalView();
            ComposerKt.sourceInformationMarkerStart($composer3, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer3.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            View view = (View) objConsume;
            Integer numValueOf = Integer.valueOf(pager.getSettledPage());
            $composer3.startReplaceGroup(-1746271574);
            boolean invalid$iv2 = $composer3.changedInstance(book) | $composer3.changed(pager) | $composer3.changedInstance(view);
            Object it$iv2 = $composer3.rememberedValue();
            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = (Function2) new YearKt$GoalInsights$1$1(book, pager, view, null);
                $composer3.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            $composer3.endReplaceGroup();
            EffectsKt.LaunchedEffect(numValueOf, (Function2) it$iv2, $composer3, 0);
            $composer2 = $composer3;
            PagerKt.HorizontalPager--8jOkeI(pager, SizeKt.fillMaxHeight$default(SizeKt.width-3ABfNKs(Modifier.Companion, width), 0.0f, 1, (Object) null), (PaddingValues) null, (PageSize) null, 0, 0.0f, (Alignment.Vertical) null, (TargetedFlingBehavior) null, false, false, (Function1) null, (NestedScrollConnection) null, (SnapPosition) null, (OverscrollEffect) null, ComposableLambdaKt.rememberComposableLambda(-1055703073, true, new Function4<PagerScope, Integer, Composer, Integer, Unit>() { // from class: explorer.YearKt$GoalInsights$2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(4);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
                    invoke((PagerScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
                    return Unit.INSTANCE;
                }

                /* JADX WARN: Removed duplicated region for block: B:116:0x07eb  */
                /* JADX WARN: Removed duplicated region for block: B:118:0x0809  */
                /* JADX WARN: Removed duplicated region for block: B:124:0x0858  */
                /* JADX WARN: Removed duplicated region for block: B:128:0x0899  */
                /* JADX WARN: Removed duplicated region for block: B:131:0x08b8  */
                /* JADX WARN: Removed duplicated region for block: B:132:0x08bb  */
                /* JADX WARN: Removed duplicated region for block: B:135:0x08d5  */
                /* JADX WARN: Removed duplicated region for block: B:136:0x08d8  */
                /* JADX WARN: Removed duplicated region for block: B:140:0x0902  */
                /* JADX WARN: Removed duplicated region for block: B:177:0x0c5e  */
                /* JADX WARN: Removed duplicated region for block: B:183:? A[RETURN, SYNTHETIC] */
                /* JADX WARN: Removed duplicated region for block: B:37:0x0224  */
                /* JADX WARN: Removed duplicated region for block: B:38:0x022b  */
                /* JADX WARN: Removed duplicated region for block: B:41:0x0263  */
                /* JADX WARN: Removed duplicated region for block: B:42:0x0266  */
                /* JADX WARN: Removed duplicated region for block: B:45:0x0272  */
                /* JADX WARN: Removed duplicated region for block: B:48:0x0355  */
                /* JADX WARN: Removed duplicated region for block: B:51:0x0361  */
                /* JADX WARN: Removed duplicated region for block: B:52:0x0367  */
                /* JADX WARN: Removed duplicated region for block: B:55:0x039a  */
                /* JADX WARN: Removed duplicated region for block: B:59:0x03b0  */
                /* JADX WARN: Removed duplicated region for block: B:63:0x047c  */
                /* JADX WARN: Removed duplicated region for block: B:66:0x0488  */
                /* JADX WARN: Removed duplicated region for block: B:67:0x048e  */
                /* JADX WARN: Removed duplicated region for block: B:70:0x04c1  */
                /* JADX WARN: Removed duplicated region for block: B:74:0x04d7 A[ADDED_TO_REGION] */
                /* JADX WARN: Removed duplicated region for block: B:78:0x05e2  */
                /* JADX WARN: Removed duplicated region for block: B:82:0x05ff  */
                /* JADX WARN: Removed duplicated region for block: B:85:0x0648  */
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct add '--show-bad-code' argument
                */
                public final void invoke(androidx.compose.foundation.pager.PagerScope r115, int r116, androidx.compose.runtime.Composer r117, int r118) {
                    /*
                        Method dump skipped, instructions count: 3170
                        To view this dump add '--comments-level debug' option
                    */
                    throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$GoalInsights$2.invoke(androidx.compose.foundation.pager.PagerScope, int, androidx.compose.runtime.Composer, int):void");
                }

                private static final String invoke$date(long day) {
                    return LocalDate.ofEpochDay(day).format(DateTimeFormatter.ofPattern("MMM d, yy", Locale.US));
                }

                private static final String invoke$value(RunAim g, GoalSample s) {
                    return s == null ? "—" : g.show(s.getValue());
                }
            }, $composer3, 54), $composer2, 0, 24576, 16380);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$GoalInsights$3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    YearKt.m113GoalInsightsTDGSqEk(book, list, width, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String kmText(double km) {
        return BigDecimal.valueOf(km).setScale(3, RoundingMode.HALF_UP).stripTrailingZeros().toPlainString();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static final WeekSession readSession(String raw, String legacy) {
        List fields;
        int i = 0;
        if (raw != null) {
            if (StringsKt.startsWith$default(raw, "km/", false, 2, (Object) null)) {
                List fields2 = StringsKt.split$default(raw, new String[]{"/"}, false, 4, 2, (Object) null);
                return new WeekSession(Integer.parseInt((String) fields2.get(1)), 0, (String) fields2.get(3), Double.parseDouble((String) fields2.get(2)), null, false, null, null, 240, null);
            }
            List parts = StringsKt.split$default(raw, new String[]{"/"}, false, 3, 2, (Object) null);
            if (parts.size() == 3) {
                return new WeekSession(RangesKt.coerceIn(Integer.parseInt((String) parts.get(0)), 0, CollectionsKt.getLastIndex(training)), Integer.parseInt((String) parts.get(1)), (String) parts.get(2), 0.0d, null, false, null, null, 248, null);
            }
        }
        if (legacy == null || (fields = StringsKt.split$default(legacy, new String[]{"/"}, false, 4, 2, (Object) null)) == null) {
            return new WeekSession(0, 0, null, 0.0d, null, false, null, null, 255, null);
        }
        String str = (String) CollectionsKt.first(fields);
        switch (str.hashCode()) {
            case 2546:
                if (str.equals("PB")) {
                    i = 7;
                    break;
                }
                break;
            case 82539:
                if (str.equals("Run")) {
                    i = 10;
                    break;
                }
                break;
            case 2539249:
                if (str.equals("Race")) {
                    i = 8;
                    break;
                }
                break;
            case 1855960161:
                if (str.equals("Strength")) {
                    i = 9;
                    break;
                }
                break;
        }
        int type = i;
        return new WeekSession(type, 0, StringsKt.trim(CollectionsKt.joinToString$default(CollectionsKt.drop(fields, 2), " · ", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null)).toString(), 0.0d, null, false, null, null, 248, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String weekSummary(List<WeekSession> list) {
        int count$iv;
        List<WeekSession> $this$count$iv = list;
        if (($this$count$iv instanceof Collection) && $this$count$iv.isEmpty()) {
            count$iv = 0;
        } else {
            count$iv = 0;
            for (Object element$iv : $this$count$iv) {
                WeekSession it = (WeekSession) element$iv;
                WeekSession it2 = it.getType() != 0 ? 1 : null;
                if (it2 != null && (count$iv = count$iv + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        int count = count$iv;
        double distance = 0.0d;
        for (WeekSession it3 : list) {
            distance += it3.getDistance();
        }
        double km = distance;
        int minutes = 0;
        for (WeekSession it4 : list) {
            minutes += (!it4.getRun() || it4.getType() == 10 || it4.getDistance() <= 0.0d) ? it4.getMinutes() : 0;
        }
        int minutes2 = minutes;
        return count + ' ' + (count == 1 ? "SESSION" : "SESSIONS") + "   ·   " + kmText(km) + " KM · " + minutes2 + " MIN";
    }

    static /* synthetic */ void ticketWave$default(DrawScope drawScope, float f, float f2, boolean z, float f3, float f4, boolean z2, int i, Object obj) {
        float fIntBitsToFloat;
        float fIntBitsToFloat2;
        if ((i & 8) != 0) {
            long arg0$iv = drawScope.getSize-NH-jbRc();
            int bits$iv$iv$iv = (int) (arg0$iv >> 32);
            fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv);
        } else {
            fIntBitsToFloat = f3;
        }
        if ((i & 16) != 0) {
            long arg0$iv2 = drawScope.getSize-NH-jbRc();
            int bits$iv$iv$iv2 = (int) (4294967295L & arg0$iv2);
            fIntBitsToFloat2 = Float.intBitsToFloat(bits$iv$iv$iv2);
        } else {
            fIntBitsToFloat2 = f4;
        }
        ticketWave(drawScope, f, f2, z, fIntBitsToFloat, fIntBitsToFloat2, (i & 32) != 0 ? false : z2);
    }

    private static final void ticketWave(DrawScope $this$ticketWave, float hold, float elapsed, boolean undo, float w, float h, boolean race) {
        float fGlassEase;
        float v;
        int color;
        if (w <= 0.0f || h <= 0.0f) {
            return;
        }
        float t = hold > 0.0f ? 0.0f : undo ? 0.18f * elapsed : elapsed;
        if (race) {
            fGlassEase = glassEase(elapsed / 0.055f) * (1.0f - glassEase((elapsed - 0.69f) / 0.26f));
        } else {
            fGlassEase = hold > 0.0f ? hold : 1.0f - elapsed;
        }
        float energy = fGlassEase;
        float step = race ? 12.0f : Math.max($this$ticketWave.toPx-0680j_4(Dp.constructor-impl(4)), (float) Math.sqrt((w * h) / 3200.0f));
        float front = race ? ((2.64f * t) + 0.035f) - ((0.99f * t) * t) : ((1.0f - ((float) Math.pow(1.0f - Math.min(1.0f, 1.95f * t), 2))) * 1.4f) + 0.12f;
        float radius = race ? (91.0f * w) / 720.0f : Math.min($this$ticketWave.toPx-0680j_4(Dp.constructor-impl(19)), h * 0.5f);
        long j = Color.Companion.getBlack-0d7_KjU();
        long v1$iv$iv = Float.floatToRawIntBits(w);
        long v2$iv$iv = Float.floatToRawIntBits(h);
        float f = 1.0f;
        DrawScope.drawRect-n-J9OG0$default($this$ticketWave, j, 0L, Size.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L)), energy * 0.54f, (DrawStyle) null, (ColorFilter) null, 0, 114, (Object) null);
        Canvas canvas = AndroidCanvas_androidKt.getNativeCanvas($this$ticketWave.getDrawContext().getCanvas());
        Paint paint = new Paint(1);
        int row = 0;
        int i = (int) (h / step);
        if (0 > i) {
            return;
        }
        while (true) {
            float y = h - ((row + 0.5f) * step);
            float v2 = f - (y / h);
            int col = 0;
            int i2 = (int) (w / step);
            if (0 <= i2) {
                while (true) {
                    float x = (col + 0.5f + ((row % 2) * 0.5f)) * step;
                    float u = ((2 * x) / w) - f;
                    float dx = Math.max(0.0f, radius - Math.min(x, w - x));
                    float dy = Math.max(0.0f, radius - Math.min(y, h - y));
                    float edge = Math.min(Math.min(x, w - x), Math.min(y, h - y));
                    float inset = (dx <= 0.0f || dy <= 0.0f) ? edge : radius - ((float) Math.sqrt((dx * dx) + (dy * dy)));
                    if (inset >= 0.0f) {
                        float noise = ((((row * 71) + (col * 43)) + ((row * col) * 7)) % 97) / 97.0f;
                        float distance = ((float) Math.sqrt((u * u) + (v2 * v2))) + (((float) Math.sin((10.0f * u) + (6.0f * t))) * 0.055f) + (0.07f * noise);
                        float wave = Math.max(0.0f, 1.0f - (Math.abs(distance - front) / 0.39f));
                        float distance2 = 1.0f - (inset / (((5.0f * energy) + 1.3f) * step));
                        float rim = Math.max(0.0f, distance2) * Math.min(1.0f, 3.0f * t);
                        float gather = race ? 0.0f : Math.max(0.0f, 1.0f - (v2 / ((0.46f * energy) + 0.16f))) * Math.max(0.0f, 1.0f - (8 * t));
                        float light = Math.max(Math.max(wave * wave, rim * rim), gather) * energy;
                        if (light >= 0.015f) {
                            float hue = (((float) Math.sin((((5 * u) + (3 * v2)) - (7 * t)) + (4 * hold))) * 0.5f) + 0.5f;
                            if (hue < 0.5f) {
                                v = v2;
                                color = android.graphics.Color.rgb(255, ((int) (340 * hue)) + 65, 48);
                            } else {
                                v = v2;
                                color = android.graphics.Color.rgb(255, (int) (235 - (320 * (hue - 0.5f))), ((int) ((hue - 0.5f) * 370)) + 48);
                            }
                            paint.setColor(color);
                            paint.setAlpha((int) (60 * light));
                            canvas.drawCircle(x, y, 0.98f * step, paint);
                            paint.setAlpha((int) (Math.min(1.0f, light * (noise + 1.3f)) * 255));
                            canvas.drawCircle(x, y, ((0.31f * light) + 0.12f + (0.09f * noise)) * step, paint);
                            if (light > 0.36f) {
                                paint.setColor(-1);
                                paint.setAlpha((int) (225 * light));
                                canvas.drawCircle(x, y, 0.21f * step, paint);
                            }
                        } else {
                            v = v2;
                        }
                    } else {
                        v = v2;
                    }
                    if (col == i2) {
                        break;
                    }
                    col++;
                    f = 1.0f;
                    v2 = v;
                }
            }
            if (row == i) {
                return;
            }
            row++;
            f = 1.0f;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void raceWave(DrawScope $this$raceWave, float w, float h, float phase) {
        if (phase <= 0.0f || phase >= 0.95f) {
            return;
        }
        Canvas c = AndroidCanvas_androidKt.getNativeCanvas($this$raceWave.getDrawContext().getCanvas());
        c.save();
        c.scale(w / 720.0f, h / 900.0f);
        Path $this$raceWave_u24lambda_u24289 = new Path();
        $this$raceWave_u24lambda_u24289.addRoundRect(new RectF(0.0f, 0.0f, 720.0f, 900.0f), 91.0f, 91.0f, Path.Direction.CW);
        c.clipPath($this$raceWave_u24lambda_u24289);
        ticketWave($this$raceWave, 0.0f, phase, false, 720.0f, 900.0f, true);
        c.restore();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:290:0x056c  */
    /* JADX WARN: Removed duplicated region for block: B:291:0x0571  */
    /* JADX WARN: Removed duplicated region for block: B:294:0x0624  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void WeeklyPlan(final explorer.Consistency r54, final java.time.LocalDate r55, final java.time.LocalDate r56, final java.util.List<explorer.WeekSession> r57, final explorer.Program r58, final boolean r59, final boolean r60, final explorer.TrainingBounds r61, final androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r62, final java.util.List<androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D>> r63, final boolean r64, final boolean r65, final androidx.compose.foundation.pager.PagerState r66, final java.time.LocalDate r67, final explorer.Program r68, final int r69, final java.util.List<explorer.BreakDays> r70, final kotlin.jvm.functions.Function2<? super java.time.LocalDate, ? super java.lang.Boolean, kotlin.Unit> r71, final kotlin.jvm.functions.Function0<kotlin.Unit> r72, final java.util.Map<java.time.YearMonth, ? extends java.util.Map<java.time.LocalDate, ? extends java.util.List<explorer.SessionRef>>> r73, final kotlin.jvm.functions.Function1<? super explorer.WeeklyRecord, kotlin.Unit> r74, final kotlin.jvm.functions.Function1<? super java.time.LocalDate, ? extends java.util.List<explorer.WeekSession>> r75, final kotlin.jvm.functions.Function1<? super java.lang.Boolean, kotlin.Unit> r76, final kotlin.jvm.functions.Function1<? super explorer.DayEdit, kotlin.Unit> r77, final kotlin.jvm.functions.Function1<? super java.util.List<explorer.WeekSession>, kotlin.Unit> r78, androidx.compose.runtime.Composer r79, final int r80, final int r81, final int r82) {
        /*
            Method dump skipped, instructions count: 1661
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.WeeklyPlan(explorer.Consistency, java.time.LocalDate, java.time.LocalDate, java.util.List, explorer.Program, boolean, boolean, explorer.TrainingBounds, androidx.compose.animation.core.Animatable, java.util.List, boolean, boolean, androidx.compose.foundation.pager.PagerState, java.time.LocalDate, explorer.Program, int, java.util.List, kotlin.jvm.functions.Function2, kotlin.jvm.functions.Function0, java.util.Map, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int, int, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<WeekSession> WeeklyPlan$lambda$292(MutableState<List<WeekSession>> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (List) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float WeeklyPlan$lambda$295(MutableFloatState $jump$delegate) {
        FloatState $this$getValue$iv = (FloatState) $jump$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean WeeklyPlan$lambda$298(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void WeeklyPlan$lambda$299(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int WeeklyPlan$lambda$301(MutableIntState $source$delegate) {
        IntState $this$getValue$iv = (IntState) $source$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Modifier WeeklyPlan$weekLabel(Modifier $this$WeeklyPlan_u24weekLabel, final PagerState $pager, final Animatable<Float, AnimationVector1D> animatable) {
        return GraphicsLayerModifierKt.graphicsLayer($this$WeeklyPlan_u24weekLabel, new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$WeeklyPlan$weekLabel$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                invoke((GraphicsLayerScope) p1);
                return Unit.INSTANCE;
            }

            public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                float travel = RangesKt.coerceIn(Math.abs(($pager.getCurrentPage() - $pager.getSettledPage()) + $pager.getCurrentPageOffsetFraction()), 0.0f, 1.0f);
                float f = ((Number) animatable.getValue()).floatValue() * (1.0f - travel);
                $this$graphicsLayer.setAlpha(RangesKt.coerceIn(1.4f * f, 0.0f, 1.0f));
                $this$graphicsLayer.setTranslationY((1.0f - f) * (-10.0f) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(1)));
                $this$graphicsLayer.setScaleX((0.16f * f) + 0.84f);
                $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float WeeklyPlan$lambda$309(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.YearKt$WeeklyPlan$4, reason: invalid class name and case insensitive filesystem */
    static final class C00604 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
        final /* synthetic */ LocalDate $anchor;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $arrival;
        final /* synthetic */ TrainingBounds $bounds;
        final /* synthetic */ List<BreakDays> $breaks;
        final /* synthetic */ SharedPreferences $completion;
        final /* synthetic */ boolean $currentWeek;
        final /* synthetic */ Function1<DayEdit, Unit> $detail;
        final /* synthetic */ MutableState<List<WeekSession>> $draft$delegate;
        final /* synthetic */ Function1<Boolean, Unit> $edit;
        final /* synthetic */ boolean $editing;
        final /* synthetic */ DateTimeFormatter $fmt;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $fold;
        final /* synthetic */ MutableFloatState $jump$delegate;
        final /* synthetic */ Function0<Unit> $marked;
        final /* synthetic */ boolean $mirrorWeek;
        final /* synthetic */ LocalDate $monday;
        final /* synthetic */ State<Float> $morph$delegate;
        final /* synthetic */ Function1<WeeklyRecord, Unit> $openRecord;
        final /* synthetic */ PagerState $pager;
        final /* synthetic */ boolean $planned;
        final /* synthetic */ boolean $posterMode;
        final /* synthetic */ Program $program;
        final /* synthetic */ Function1<LocalDate, List<WeekSession>> $readWeek;
        final /* synthetic */ Map<YearMonth, Map<LocalDate, List<SessionRef>>> $recordings;
        final /* synthetic */ Function2<LocalDate, Boolean, Unit> $recover;
        final /* synthetic */ int $revision;
        final /* synthetic */ Program $running;
        final /* synthetic */ Function1<List<WeekSession>, Unit> $save;
        final /* synthetic */ List<WeekSession> $saved;
        final /* synthetic */ MutableState<Boolean> $saving$delegate;
        final /* synthetic */ CoroutineScope $scope;
        final /* synthetic */ MutableIntState $source$delegate;
        final /* synthetic */ Consistency $stats;
        final /* synthetic */ List<Animatable<Float, AnimationVector1D>> $tickets;
        final /* synthetic */ LocalDate $today;
        final /* synthetic */ View $view;
        final /* synthetic */ boolean $visible;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C00604(PagerState pagerState, boolean z, boolean z2, List<Animatable<Float, AnimationVector1D>> list, Animatable<Float, AnimationVector1D> animatable, boolean z3, Consistency consistency, List<BreakDays> list2, LocalDate localDate, Function2<? super LocalDate, ? super Boolean, Unit> function2, boolean z4, LocalDate localDate2, Function1<? super Boolean, Unit> function1, State<Float> state, View view, CoroutineScope coroutineScope, Function1<? super List<WeekSession>, Unit> function12, Animatable<Float, AnimationVector1D> animatable2, DateTimeFormatter dateTimeFormatter, boolean z5, Program program, MutableIntState mutableIntState, MutableState<Boolean> mutableState, MutableFloatState mutableFloatState, MutableState<List<WeekSession>> mutableState2, LocalDate localDate3, Program program2, int i, boolean z6, Map<YearMonth, ? extends Map<LocalDate, ? extends List<SessionRef>>> map, Function0<Unit> function0, Function1<? super WeeklyRecord, Unit> function13, Function1<? super LocalDate, ? extends List<WeekSession>> function14, TrainingBounds trainingBounds, SharedPreferences sharedPreferences, List<WeekSession> list3, Function1<? super DayEdit, Unit> function15) {
            super(3);
            this.$pager = pagerState;
            this.$visible = z;
            this.$editing = z2;
            this.$tickets = list;
            this.$fold = animatable;
            this.$mirrorWeek = z3;
            this.$stats = consistency;
            this.$breaks = list2;
            this.$today = localDate;
            this.$recover = function2;
            this.$currentWeek = z4;
            this.$monday = localDate2;
            this.$edit = function1;
            this.$morph$delegate = state;
            this.$view = view;
            this.$scope = coroutineScope;
            this.$save = function12;
            this.$arrival = animatable2;
            this.$fmt = dateTimeFormatter;
            this.$planned = z5;
            this.$program = program;
            this.$source$delegate = mutableIntState;
            this.$saving$delegate = mutableState;
            this.$jump$delegate = mutableFloatState;
            this.$draft$delegate = mutableState2;
            this.$anchor = localDate3;
            this.$running = program2;
            this.$revision = i;
            this.$posterMode = z6;
            this.$recordings = map;
            this.$marked = function0;
            this.$openRecord = function13;
            this.$readWeek = function14;
            this.$bounds = trainingBounds;
            this.$completion = sharedPreferences;
            this.$saved = list3;
            this.$detail = function15;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Modifier invoke$glideTicket(Modifier $this$invoke_u24glideTicket, final List<Animatable<Float, AnimationVector1D>> list, final Animatable<Float, AnimationVector1D> animatable, final boolean $mirrorWeek, final float inset, final int index) {
            return GraphicsLayerModifierKt.graphicsLayer($this$invoke_u24glideTicket, new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$glideTicket$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                    invoke((GraphicsLayerScope) p1);
                    return Unit.INSTANCE;
                }

                public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                    Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                    Animatable motion = list.get(index);
                    float gap = 1.0f - ((Number) motion.getValue()).floatValue();
                    if (index == 0) {
                        long arg0$iv = $this$graphicsLayer.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (4294967295L & arg0$iv);
                        $this$graphicsLayer.setTranslationY((-Float.intBitsToFloat(bits$iv$iv$iv)) * ((1.35f * gap) + YearKt.glassEase(((Number) animatable.getValue()).floatValue() / 0.25f)));
                        $this$graphicsLayer.setScaleX((0.07f * gap) + 1.0f);
                        $this$graphicsLayer.setScaleY(1.0f - (0.12f * gap));
                        $this$graphicsLayer.setAlpha(RangesKt.coerceIn(((Number) motion.getValue()).floatValue() * 3.0f, 0.0f, 1.0f));
                        return;
                    }
                    float direction = $mirrorWeek ? 1.0f : -1.0f;
                    long arg0$iv2 = $this$graphicsLayer.getSize-NH-jbRc();
                    int bits$iv$iv$iv2 = (int) (arg0$iv2 >> 32);
                    float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv2) * 1.16f;
                    long arg0$iv3 = $this$graphicsLayer.getSize-NH-jbRc();
                    int bits$iv$iv$iv3 = (int) (arg0$iv3 >> 32);
                    $this$graphicsLayer.setTranslationX(Math.max(fIntBitsToFloat, Float.intBitsToFloat(bits$iv$iv$iv3) + $this$graphicsLayer.toPx-0680j_4(inset) + $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(10))) * direction * gap);
                    $this$graphicsLayer.setTranslationY((index - 3.5f) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(5)) * gap);
                    float lean = index % 2 == 0 ? 1.0f : -1.0f;
                    $this$graphicsLayer.setRotationZ((-direction) * lean * ((4.0f * gap) + (RangesKt.coerceIn(((Number) motion.getVelocity()).floatValue(), -8.0f, 8.0f) * 0.45f)));
                    $this$graphicsLayer.setAlpha(RangesKt.coerceIn(((Number) motion.getValue()).floatValue() * 3.0f, 0.0f, 1.0f));
                }
            });
        }

        public final void invoke(BoxWithConstraintsScope $this$BoxWithConstraints, Composer $composer, int $changed) {
            Function0 factory$iv$iv$iv;
            Function0 factory$iv$iv$iv2;
            Function0 factory$iv$iv$iv3;
            Function0 factory$iv$iv$iv4;
            final LocalDate localDate;
            DateTimeFormatter dateTimeFormatter;
            String hint;
            DateTimeFormatter dateTimeFormatter2;
            List<BreakDays> list;
            final Function1<Boolean, Unit> function1;
            final MutableFloatState mutableFloatState;
            Function0 factory$iv$iv$iv5;
            Intrinsics.checkNotNullParameter($this$BoxWithConstraints, "$this$BoxWithConstraints");
            int $dirty = $changed;
            if (($changed & 6) == 0) {
                $dirty |= $composer.changed($this$BoxWithConstraints) ? 4 : 2;
            }
            if (($dirty & 19) == 18 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1044141890, $dirty, -1, "explorer.WeeklyPlan.<anonymous> (Year.kt:1959)");
            }
            float arg0$iv = Dp.constructor-impl(14);
            float arg0$iv2 = $this$BoxWithConstraints.getMaxWidth-D9Ej5fM();
            float other$iv = Dp.constructor-impl(520);
            float arg0$iv3 = Dp.constructor-impl(arg0$iv2 - other$iv);
            float minimumValue$iv = Dp.constructor-impl(0);
            float $this$coerceAtLeast_u2dYgX7TsA$iv = Dp.constructor-impl(RangesKt.coerceAtLeast(arg0$iv3, minimumValue$iv));
            float arg0$iv4 = Dp.constructor-impl($this$coerceAtLeast_u2dYgX7TsA$iv / 2);
            float arg0$iv5 = Dp.constructor-impl(arg0$iv + arg0$iv4);
            float arg0$iv6 = $this$BoxWithConstraints.getMaxHeight-D9Ej5fM();
            float other$iv2 = Dp.constructor-impl(62);
            float available = Dp.constructor-impl(arg0$iv6 - other$iv2);
            CompositionLocal this_$iv = CompositionLocalsKt.getLocalDensity();
            ComposerKt.sourceInformationMarkerStart($composer, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer);
            Density density = (Density) objConsume;
            PagerState pagerState = this.$pager;
            boolean z = this.$visible;
            final boolean z2 = this.$editing;
            List<Animatable<Float, AnimationVector1D>> list2 = this.$tickets;
            Animatable<Float, AnimationVector1D> animatable = this.$fold;
            boolean z3 = this.$mirrorWeek;
            Consistency consistency = this.$stats;
            List<BreakDays> list3 = this.$breaks;
            final LocalDate localDate2 = this.$today;
            final Function2<LocalDate, Boolean, Unit> function2 = this.$recover;
            final boolean z4 = this.$currentWeek;
            LocalDate localDate3 = this.$monday;
            Function1<Boolean, Unit> function12 = this.$edit;
            final State<Float> state = this.$morph$delegate;
            final View view = this.$view;
            final CoroutineScope coroutineScope = this.$scope;
            final Function1<List<WeekSession>, Unit> function13 = this.$save;
            Animatable<Float, AnimationVector1D> animatable2 = this.$arrival;
            DateTimeFormatter dateTimeFormatter3 = this.$fmt;
            boolean z5 = this.$planned;
            Program program = this.$program;
            MutableIntState mutableIntState = this.$source$delegate;
            final MutableState<Boolean> mutableState = this.$saving$delegate;
            MutableFloatState mutableFloatState2 = this.$jump$delegate;
            final MutableState<List<WeekSession>> mutableState2 = this.$draft$delegate;
            LocalDate localDate4 = this.$anchor;
            Program program2 = this.$running;
            int i = this.$revision;
            boolean z6 = this.$posterMode;
            Map<YearMonth, Map<LocalDate, List<SessionRef>>> map = this.$recordings;
            Function0<Unit> function0 = this.$marked;
            Function1<WeeklyRecord, Unit> function14 = this.$openRecord;
            Function1<LocalDate, List<WeekSession>> function15 = this.$readWeek;
            TrainingBounds trainingBounds = this.$bounds;
            SharedPreferences sharedPreferences = this.$completion;
            List<WeekSession> list4 = this.$saved;
            Function1<DayEdit, Unit> function16 = this.$detail;
            ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Modifier modifier$iv = Modifier.Companion;
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            int $changed$iv$iv = (0 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap localMap$iv$iv = $composer.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer, modifier$iv);
            Function0 factory$iv$iv$iv6 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv6;
                $composer.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv6;
                $composer.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i2 = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i3 = ((0 >> 6) & 112) | 6;
            Modifier modifier$iv2 = PaddingKt.padding-VpY3zN4$default(invoke$glideTicket(PaddingKt.padding-VpY3zN4$default(SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(62)), arg0$iv5, 0.0f, 2, (Object) null), list2, animatable, z3, arg0$iv5, 0), Dp.constructor-impl(6), 0.0f, 2, (Object) null);
            Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart($composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getStart();
            MeasurePolicy measurePolicy$iv2 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer, ((384 >> 3) & 14) | ((384 >> 3) & 112));
            int $changed$iv$iv2 = (384 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap localMap$iv$iv2 = $composer.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer, modifier$iv2);
            Function0 factory$iv$iv$iv7 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                factory$iv$iv$iv2 = factory$iv$iv$iv7;
                $composer.createNode(factory$iv$iv$iv2);
            } else {
                factory$iv$iv$iv2 = factory$iv$iv$iv7;
                $composer.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
            int i4 = ($changed$iv$iv$iv2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            int i5 = ((384 >> 6) & 112) | 6;
            RowScope $this$invoke_u24lambda_u2410_u24lambda_u249 = RowScopeInstance.INSTANCE;
            Modifier modifier$iv3 = YearKt.WeeklyPlan$weekLabel(RowScope.weight$default($this$invoke_u24lambda_u2410_u24lambda_u249, Modifier.Companion, 1.0f, false, 2, (Object) null), pagerState, animatable2);
            ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Arrangement.Vertical verticalArrangement$iv2 = Arrangement.INSTANCE.getTop();
            Alignment.Horizontal horizontalAlignment$iv2 = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv3 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv2, horizontalAlignment$iv2, $composer, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            int $changed$iv$iv3 = (0 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap localMap$iv$iv3 = $composer.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer, modifier$iv3);
            Function0 factory$iv$iv$iv8 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                factory$iv$iv$iv3 = factory$iv$iv$iv8;
                $composer.createNode(factory$iv$iv$iv3);
            } else {
                factory$iv$iv$iv3 = factory$iv$iv$iv8;
                $composer.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv3.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
                $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
                $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
            int i6 = ($changed$iv$iv$iv3 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
            int i7 = ((0 >> 6) & 112) | 6;
            Alignment.Vertical verticalAlignment$iv2 = Alignment.Companion.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart($composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier modifier$iv$iv = Modifier.Companion;
            Arrangement.Horizontal horizontalArrangement$iv2 = Arrangement.INSTANCE.getStart();
            MeasurePolicy measurePolicy$iv4 = RowKt.rowMeasurePolicy(horizontalArrangement$iv2, verticalAlignment$iv2, $composer, ((384 >> 3) & 14) | ((384 >> 3) & 112));
            int $changed$iv$iv4 = (384 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv4 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap localMap$iv$iv4 = $composer.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv4 = ComposedModifierKt.materializeModifier($composer, modifier$iv$iv);
            Function0 factory$iv$iv$iv9 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv4 = (($changed$iv$iv4 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                factory$iv$iv$iv4 = factory$iv$iv$iv9;
                $composer.createNode(factory$iv$iv$iv4);
            } else {
                factory$iv$iv$iv4 = factory$iv$iv$iv9;
                $composer.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv4 = Updater.constructor-impl($composer);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, measurePolicy$iv4, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, localMap$iv$iv4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv4.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv4.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv4))) {
                $this$Layout_u24lambda_u240$iv$iv4.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv4));
                $this$Layout_u24lambda_u240$iv$iv4.apply(Integer.valueOf(compositeKeyHash$iv$iv4), block$iv$iv$iv4);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, materialized$iv$iv4, ComposeUiNode.Companion.getSetModifier());
            int i8 = ($changed$iv$iv$iv4 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i9 = ((384 >> 6) & 112) | 6;
            YearKt.m118LabelT042LqI(z4 ? "THIS WEEK" : "WEEK OF", 18.0f, Color.Companion.getWhite-0d7_KjU(), null, true, $composer, 25008, 8);
            $composer.startReplaceGroup(1219119371);
            if (program != null) {
                BasicTextKt.BasicText-RWo7tUw(program.getName(), PaddingKt.padding-VpY3zN4(BackgroundKt.background-bw27NRU(PaddingKt.padding-qDBjuR0$default(Modifier.Companion, Dp.constructor-impl(6), 0.0f, 0.0f, 0.0f, 14, (Object) null), YearKt.surface, RoundedCornerShapeKt.getCircleShape()), Dp.constructor-impl(7), Dp.constructor-impl(4)), new TextStyle(((Color) YearKt.palette.get(0)).unbox-impl(), TextUnitKt.getSp(12), FontWeight.Companion.getBold(), (FontStyle) null, (FontSynthesis) null, (FontFamily) null, (String) null, 0L, (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, (TextDecoration) null, (Shadow) null, (DrawStyle) null, 0, 0, 0L, (TextIndent) null, (PlatformTextStyle) null, (LineHeightStyle) null, 0, 0, (TextMotion) null, 16777208, (DefaultConstructorMarker) null), (Function1) null, TextOverflow.Companion.getEllipsis-gIe3tQ8(), false, 1, 0, (ColorProducer) null, (TextAutoSize) null, $composer, 1597440, 936);
            }
            $composer.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            if (z2) {
                localDate = localDate3;
                dateTimeFormatter = dateTimeFormatter3;
                hint = !z5 ? "Tap to cycle · Hold to edit" : YearKt.WeeklyPlan$lambda$301(mutableIntState) < 0 ? "Choose a day" : "Tap another day to swap";
            } else {
                localDate = localDate3;
                dateTimeFormatter = dateTimeFormatter3;
                hint = localDate.format(dateTimeFormatter) + " – " + localDate.plusDays(6L).format(dateTimeFormatter);
            }
            YearKt.m118LabelT042LqI(hint, 11.0f, 0L, null, false, $composer, 48, 28);
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.startReplaceGroup(1907018695);
            if (z2) {
                dateTimeFormatter2 = dateTimeFormatter;
                list = list3;
            } else {
                int now = consistency.getNow();
                list = list3;
                boolean z7 = YearKt.pause(list, localDate2) != null;
                $composer.startReplaceGroup(-1224400529);
                boolean invalid$iv = $composer.changed(function2) | $composer.changed(z4) | $composer.changedInstance(localDate2) | $composer.changedInstance(localDate);
                dateTimeFormatter2 = dateTimeFormatter;
                Object value$iv = $composer.rememberedValue();
                if (invalid$iv || value$iv == Composer.Companion.getEmpty()) {
                    value$iv = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$1$2$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(0);
                        }

                        public /* bridge */ /* synthetic */ Object invoke() {
                            m262invoke();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: collision with other method in class */
                        public final void m262invoke() {
                            function2.invoke(z4 ? localDate2 : localDate, false);
                        }
                    };
                    $composer.updateRememberedValue(value$iv);
                }
                $composer.endReplaceGroup();
                YearKt.StreakChip(now, z7, (Function0) value$iv, $composer, 0);
            }
            $composer.endReplaceGroup();
            $composer.startReplaceGroup(1907022827);
            if (z2) {
                long j = Color.Companion.getWhite-0d7_KjU();
                Modifier modifier = Modifier.Companion;
                boolean z8 = (!z || YearKt.WeeklyPlan$lambda$298(mutableState) || pagerState.isScrollInProgress()) ? false : true;
                $composer.startReplaceGroup(5004770);
                function1 = function12;
                boolean invalid$iv2 = $composer.changed(function1);
                Object it$iv = $composer.rememberedValue();
                if (invalid$iv2 || it$iv == Composer.Companion.getEmpty()) {
                    Object value$iv2 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$1$3$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(0);
                        }

                        public /* bridge */ /* synthetic */ Object invoke() {
                            m263invoke();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: collision with other method in class */
                        public final void m263invoke() {
                            function1.invoke(false);
                        }
                    };
                    $composer.updateRememberedValue(value$iv2);
                    it$iv = value$iv2;
                }
                $composer.endReplaceGroup();
                YearKt.m118LabelT042LqI("Cancel", 13.0f, j, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier, z8, (String) null, (Role) null, (Function0) it$iv, 6, (Object) null), Dp.constructor-impl(10)), false, $composer, 438, 16);
            } else {
                function1 = function12;
            }
            $composer.endReplaceGroup();
            Modifier modifier2 = Modifier.Companion;
            float $this$dp$iv = 112 - (68 * YearKt.WeeklyPlan$lambda$309(state));
            Modifier modifier3 = SizeKt.height-3ABfNKs(SizeKt.width-3ABfNKs(modifier2, Dp.constructor-impl($this$dp$iv)), Dp.constructor-impl(44));
            $composer.startReplaceGroup(-1633490746);
            boolean invalid$iv3 = $composer.changed(state);
            Object it$iv2 = $composer.rememberedValue();
            if (invalid$iv3 || it$iv2 == Composer.Companion.getEmpty()) {
                mutableFloatState = mutableFloatState2;
                Object value$iv3 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$1$4$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((GraphicsLayerScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        $this$graphicsLayer.setTranslationY((-YearKt.WeeklyPlan$lambda$295(mutableFloatState)) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(1)));
                        $this$graphicsLayer.setScaleX(Math.max(0.0f, YearKt.WeeklyPlan$lambda$309(state) - 1.0f) + 1.0f);
                    }
                };
                $composer.updateRememberedValue(value$iv3);
                it$iv2 = value$iv3;
            } else {
                mutableFloatState = mutableFloatState2;
            }
            $composer.endReplaceGroup();
            Modifier modifier4 = BackgroundKt.background-bw27NRU(GraphicsLayerModifierKt.graphicsLayer(modifier3, (Function1) it$iv2), ColorKt.Color(4294958886L), RoundedCornerShapeKt.getCircleShape());
            boolean z9 = (!z || YearKt.WeeklyPlan$lambda$298(mutableState) || pagerState.isScrollInProgress()) ? false : true;
            $composer.startReplaceGroup(-1224400529);
            boolean invalid$iv4 = $composer.changedInstance(view) | $composer.changed(z2) | $composer.changed(function1) | $composer.changedInstance(coroutineScope) | $composer.changed(function13);
            Object it$iv3 = $composer.rememberedValue();
            if (invalid$iv4 || it$iv3 == Composer.Companion.getEmpty()) {
                final Function1<Boolean, Unit> function17 = function1;
                final MutableFloatState mutableFloatState3 = mutableFloatState;
                Object value$iv4 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$1$5$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m264invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m264invoke() {
                        YearKt.actionTap(view);
                        if (z2) {
                            YearKt.WeeklyPlan$lambda$299(mutableState, true);
                            BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(function13, mutableFloatState3, mutableState2, mutableState, null), 3, (Object) null);
                        } else {
                            function17.invoke(true);
                        }
                    }

                    /* compiled from: Year.kt */
                    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                    @DebugMetadata(c = "explorer.YearKt$WeeklyPlan$4$1$1$5$1$1", f = "Year.kt", i = {}, l = {2011, 2013}, m = "invokeSuspend", n = {}, s = {})
                    /* renamed from: explorer.YearKt$WeeklyPlan$4$1$1$5$1$1, reason: invalid class name */
                    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                        final /* synthetic */ MutableState<List<WeekSession>> $draft$delegate;
                        final /* synthetic */ MutableFloatState $jump$delegate;
                        final /* synthetic */ Function1<List<WeekSession>, Unit> $save;
                        final /* synthetic */ MutableState<Boolean> $saving$delegate;
                        int label;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        AnonymousClass1(Function1<? super List<WeekSession>, Unit> function1, MutableFloatState mutableFloatState, MutableState<List<WeekSession>> mutableState, MutableState<Boolean> mutableState2, Continuation<? super AnonymousClass1> continuation) {
                            super(2, continuation);
                            this.$save = function1;
                            this.$jump$delegate = mutableFloatState;
                            this.$draft$delegate = mutableState;
                            this.$saving$delegate = mutableState2;
                        }

                        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                            return new AnonymousClass1(this.$save, this.$jump$delegate, this.$draft$delegate, this.$saving$delegate, continuation);
                        }

                        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
                        }

                        /* JADX WARN: Removed duplicated region for block: B:13:0x004c A[RETURN] */
                        /*
                            Code decompiled incorrectly, please refer to instructions dump.
                            To view partially-correct add '--show-bad-code' argument
                        */
                        public final java.lang.Object invokeSuspend(java.lang.Object r6) {
                            /*
                                r5 = this;
                                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                                int r1 = r5.label
                                switch(r1) {
                                    case 0: goto L19;
                                    case 1: goto L15;
                                    case 2: goto L11;
                                    default: goto L9;
                                }
                            L9:
                                java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
                                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                                r6.<init>(r0)
                                throw r6
                            L11:
                                kotlin.ResultKt.throwOnFailure(r6)
                                goto L4d
                            L15:
                                kotlin.ResultKt.throwOnFailure(r6)
                                goto L2f
                            L19:
                                kotlin.ResultKt.throwOnFailure(r6)
                                androidx.compose.runtime.MutableFloatState r1 = r5.$jump$delegate
                                r2 = r5
                                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                                r3 = 1
                                r5.label = r3
                                r3 = 1102577664(0x41b80000, float:23.0)
                                r4 = 250(0xfa, float:3.5E-43)
                                java.lang.Object r1 = invokeSuspend$hop(r1, r3, r4, r2)
                                if (r1 != r0) goto L2f
                                return r0
                            L2f:
                                kotlin.jvm.functions.Function1<java.util.List<explorer.WeekSession>, kotlin.Unit> r1 = r5.$save
                                androidx.compose.runtime.MutableState<java.util.List<explorer.WeekSession>> r2 = r5.$draft$delegate
                                java.util.List r2 = explorer.YearKt.access$WeeklyPlan$lambda$292(r2)
                                r1.invoke(r2)
                                androidx.compose.runtime.MutableFloatState r1 = r5.$jump$delegate
                                r2 = r5
                                kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                                r3 = 2
                                r5.label = r3
                                r3 = 1092616192(0x41200000, float:10.0)
                                r4 = 175(0xaf, float:2.45E-43)
                                java.lang.Object r1 = invokeSuspend$hop(r1, r3, r4, r2)
                                if (r1 != r0) goto L4d
                                return r0
                            L4d:
                                androidx.compose.runtime.MutableState<java.lang.Boolean> r0 = r5.$saving$delegate
                                r1 = 0
                                explorer.YearKt.access$WeeklyPlan$lambda$299(r0, r1)
                                kotlin.Unit r0 = kotlin.Unit.INSTANCE
                                return r0
                            */
                            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$1$5$1.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Object invokeSuspend$hop(final MutableFloatState jump$delegate, final float h, int ms, Continuation<? super Unit> continuation) {
                            Object objAnimate = SuspendAnimationKt.animate(0.0f, 1.0f, 0.0f, AnimationSpecKt.tween$default(ms, 0, EasingKt.getLinearEasing(), 2, (Object) null), 
                            /*  JADX ERROR: Method code generation error
                                jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x001b: INVOKE (r0v3 'objAnimate' java.lang.Object) = 
                                  (0.0f float)
                                  (1.0f float)
                                  (0.0f float)
                                  (wrap:androidx.compose.animation.core.AnimationSpec:0x0007: INVOKE 
                                  (r9v0 'ms' int A[D('ms' int)])
                                  (0 int)
                                  (wrap:androidx.compose.animation.core.Easing:0x0000: INVOKE  STATIC call: androidx.compose.animation.core.EasingKt.getLinearEasing():androidx.compose.animation.core.Easing A[WRAPPED] (LINE:2009))
                                  (2 int)
                                  (wrap:java.lang.Object:?: CAST (java.lang.Object) (null java.lang.Object))
                                 STATIC call: androidx.compose.animation.core.AnimationSpecKt.tween$default(int, int, androidx.compose.animation.core.Easing, int, java.lang.Object):androidx.compose.animation.core.TweenSpec A[WRAPPED] (LINE:2009))
                                  (wrap:kotlin.jvm.functions.Function2<java.lang.Float, java.lang.Float, kotlin.Unit>:0x0010: CONSTRUCTOR 
                                  (r8v0 'h' float A[D('h' float), DONT_INLINE])
                                  (r7v0 'jump$delegate' androidx.compose.runtime.MutableFloatState A[D('jump$delegate' androidx.compose.runtime.MutableFloatState), DONT_INLINE])
                                 A[MD:(float, androidx.compose.runtime.MutableFloatState):void (m), WRAPPED] call: explorer.YearKt$WeeklyPlan$4$1$1$5$1$1$hop$2.<init>(float, androidx.compose.runtime.MutableFloatState):void type: CONSTRUCTOR)
                                  (r10v0 'continuation' kotlin.coroutines.Continuation<? super kotlin.Unit> A[D('$completion' kotlin.coroutines.Continuation)])
                                 STATIC call: androidx.compose.animation.core.SuspendAnimationKt.animate(float, float, float, androidx.compose.animation.core.AnimationSpec, kotlin.jvm.functions.Function2, kotlin.coroutines.Continuation):java.lang.Object A[DECLARE_VAR] (LINE:2009) in method: explorer.YearKt$WeeklyPlan$4$1$1$5$1.1.invokeSuspend$hop(androidx.compose.runtime.MutableFloatState, float, int, kotlin.coroutines.Continuation<? super kotlin.Unit>):java.lang.Object, file: /tmp/classes6.dex
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:298)
                                	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:277)
                                	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:410)
                                	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:335)
                                	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:301)
                                	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
                                	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
                                	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
                                	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
                                Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: explorer.YearKt$WeeklyPlan$4$1$1$5$1$1$hop$2, state: NOT_LOADED
                                	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:304)
                                	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                	at jadx.core.codegen.InsnGen.addWrappedArg(InsnGen.java:145)
                                	at jadx.core.codegen.InsnGen.addArg(InsnGen.java:121)
                                	at jadx.core.codegen.InsnGen.addArg(InsnGen.java:108)
                                	at jadx.core.codegen.InsnGen.generateMethodArguments(InsnGen.java:1143)
                                	at jadx.core.codegen.InsnGen.makeInvoke(InsnGen.java:910)
                                	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:422)
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                	... 15 more
                                */
                            /*
                                androidx.compose.animation.core.Easing r0 = androidx.compose.animation.core.EasingKt.getLinearEasing()
                                r1 = 2
                                r2 = 0
                                r3 = 0
                                androidx.compose.animation.core.TweenSpec r0 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r9, r3, r0, r1, r2)
                                r4 = r0
                                androidx.compose.animation.core.AnimationSpec r4 = (androidx.compose.animation.core.AnimationSpec) r4
                                explorer.YearKt$WeeklyPlan$4$1$1$5$1$1$hop$2 r0 = new explorer.YearKt$WeeklyPlan$4$1$1$5$1$1$hop$2
                                r0.<init>(r8, r7)
                                r5 = r0
                                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5
                                r1 = 0
                                r2 = 1065353216(0x3f800000, float:1.0)
                                r3 = 0
                                r6 = r10
                                java.lang.Object r0 = androidx.compose.animation.core.SuspendAnimationKt.animate(r1, r2, r3, r4, r5, r6)
                                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                                if (r0 != r1) goto L26
                                return r0
                            L26:
                                kotlin.Unit r0 = kotlin.Unit.INSTANCE
                                return r0
                            */
                            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$1$5$1.AnonymousClass1.invokeSuspend$hop(androidx.compose.runtime.MutableFloatState, float, int, kotlin.coroutines.Continuation):java.lang.Object");
                        }
                    }
                };
                $composer.updateRememberedValue(value$iv4);
                it$iv3 = value$iv4;
            }
            $composer.endReplaceGroup();
            Modifier modifier$iv4 = ClickableKt.clickable-XHw0xAI$default(modifier4, z9, (String) null, (Role) null, (Function0) it$iv3, 6, (Object) null);
            Alignment contentAlignment$iv = Alignment.Companion.getCenter();
            ComposerKt.sourceInformationMarkerStart($composer, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv5 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
            int $changed$iv$iv5 = (48 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv5 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap localMap$iv$iv5 = $composer.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv5 = ComposedModifierKt.materializeModifier($composer, modifier$iv4);
            Function0 factory$iv$iv$iv10 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv5 = (($changed$iv$iv5 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                factory$iv$iv$iv5 = factory$iv$iv$iv10;
                $composer.createNode(factory$iv$iv$iv5);
            } else {
                factory$iv$iv$iv5 = factory$iv$iv$iv10;
                $composer.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv5 = Updater.constructor-impl($composer);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, measurePolicy$iv5, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, localMap$iv$iv5, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv5 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv5.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv5.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv5))) {
                $this$Layout_u24lambda_u240$iv$iv5.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv5));
                $this$Layout_u24lambda_u240$iv$iv5.apply(Integer.valueOf(compositeKeyHash$iv$iv5), block$iv$iv$iv5);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, materialized$iv$iv5, ComposeUiNode.Companion.getSetModifier());
            int i10 = ($changed$iv$iv$iv5 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScope boxScope = BoxScopeInstance.INSTANCE;
            int i11 = ((48 >> 6) & 112) | 6;
            if (YearKt.WeeklyPlan$lambda$309(state) > 0.58f) {
                $composer.startReplaceGroup(-1056226602);
                Modifier modifier5 = SizeKt.size-3ABfNKs(Modifier.Companion, Dp.constructor-impl(24));
                $composer.startReplaceGroup(1849434622);
                Object it$iv4 = $composer.rememberedValue();
                if (it$iv4 == Composer.Companion.getEmpty()) {
                    Object value$iv5 = (Function1) new Function1<SemanticsPropertyReceiver, Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$1$6$1$1
                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((SemanticsPropertyReceiver) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(SemanticsPropertyReceiver $this$semantics) {
                            Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
                            SemanticsPropertiesKt.setContentDescription($this$semantics, "Save week");
                        }
                    };
                    $composer.updateRememberedValue(value$iv5);
                    it$iv4 = value$iv5;
                }
                $composer.endReplaceGroup();
                Modifier modifierSemantics$default = SemanticsModifierKt.semantics$default(modifier5, false, (Function1) it$iv4, 1, (Object) null);
                $composer.startReplaceGroup(1849434622);
                Object it$iv5 = $composer.rememberedValue();
                if (it$iv5 == Composer.Companion.getEmpty()) {
                    Object value$iv6 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$1$6$2$1
                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((DrawScope) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(DrawScope $this$Canvas) {
                            Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                            long arg0$iv7 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv = (int) (arg0$iv7 >> 32);
                            float x$iv = Float.intBitsToFloat(bits$iv$iv$iv) * 0.41f;
                            long arg0$iv8 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv2 = (int) (arg0$iv8 & 4294967295L);
                            float y$iv = Float.intBitsToFloat(bits$iv$iv$iv2) * 0.73f;
                            long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                            long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                            long mid = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                            long j2 = Color.Companion.getBlack-0d7_KjU();
                            long arg0$iv9 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv3 = (int) (arg0$iv9 >> 32);
                            float x$iv2 = Float.intBitsToFloat(bits$iv$iv$iv3) * 0.14f;
                            long arg0$iv10 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv4 = (int) (arg0$iv10 & 4294967295L);
                            float y$iv2 = Float.intBitsToFloat(bits$iv$iv$iv4) * 0.47f;
                            long v1$iv$iv2 = Float.floatToRawIntBits(x$iv2);
                            long v2$iv$iv2 = Float.floatToRawIntBits(y$iv2);
                            DrawScope.drawLine-NGM6Ib0$default($this$Canvas, j2, Offset.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L)), mid, $this$Canvas.toPx-0680j_4(Dp.constructor-impl(3)), StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                            long j3 = Color.Companion.getBlack-0d7_KjU();
                            long arg0$iv11 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv5 = (int) (arg0$iv11 >> 32);
                            float x$iv3 = Float.intBitsToFloat(bits$iv$iv$iv5) * 0.86f;
                            long arg0$iv12 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv6 = (int) (arg0$iv12 & 4294967295L);
                            float y$iv3 = Float.intBitsToFloat(bits$iv$iv$iv6) * 0.26f;
                            long v1$iv$iv3 = Float.floatToRawIntBits(x$iv3);
                            long v2$iv$iv3 = Float.floatToRawIntBits(y$iv3);
                            DrawScope.drawLine-NGM6Ib0$default($this$Canvas, j3, mid, Offset.constructor-impl((v1$iv$iv3 << 32) | (v2$iv$iv3 & 4294967295L)), $this$Canvas.toPx-0680j_4(Dp.constructor-impl(3)), StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                        }
                    };
                    $composer.updateRememberedValue(value$iv6);
                    it$iv5 = value$iv6;
                }
                $composer.endReplaceGroup();
                CanvasKt.Canvas(modifierSemantics$default, (Function1) it$iv5, $composer, 48);
                $composer.endReplaceGroup();
            } else {
                $composer.startReplaceGroup(-1056213675);
                YearKt.m118LabelT042LqI(z5 ? "RESCHEDULE" : "MODIFY", 16.0f, Color.Companion.getBlack-0d7_KjU(), YearKt.WeeklyPlan$weekLabel(Modifier.Companion, pagerState, animatable2), true, $composer, 25008, 0);
                $composer.endReplaceGroup();
            }
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            PagerKt.HorizontalPager--8jOkeI(pagerState, SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), (PaddingValues) null, (PageSize) null, 0, 0.0f, (Alignment.Vertical) null, (TargetedFlingBehavior) null, (!z || z2 || YearKt.WeeklyPlan$lambda$298(mutableState)) ? false : true, false, (Function1) null, (NestedScrollConnection) null, (SnapPosition) null, (OverscrollEffect) null, ComposableLambdaKt.rememberComposableLambda(646476213, true, new YearKt$WeeklyPlan$4$1$2(localDate4, pagerState, program2, i, z2, z6, localDate2, map, list, z, function0, function2, function14, density, available, arg0$iv5, function15, mutableState2, list2, animatable, z3, trainingBounds, sharedPreferences, mutableIntState, view, z5, list4, function16, function13, mutableState, dateTimeFormatter2), $composer, 54), $composer, 48, 24576, 16124);
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:127:0x033e, code lost:
    
        throw new java.lang.IllegalStateException(("Unknown exercise field: " + r7).toString());
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x0174, code lost:
    
        throw new java.lang.IllegalStateException(("Unexpected interval field: " + r7).toString());
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue
    java.lang.NullPointerException: Cannot invoke "java.util.List.iterator()" because the return value of "jadx.core.dex.visitors.regions.SwitchOverStringVisitor$SwitchData.getNewCases()" is null
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:109)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:66)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:77)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:82)
     */
    /* JADX WARN: Removed duplicated region for block: B:153:0x037c  */
    /* JADX WARN: Removed duplicated region for block: B:224:0x04b3  */
    /* JADX WARN: Removed duplicated region for block: B:226:0x04b6  */
    /* JADX WARN: Removed duplicated region for block: B:227:0x04b8  */
    /* JADX WARN: Removed duplicated region for block: B:293:0x06c4  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final explorer.Program parseProgram(java.lang.String r42, java.time.LocalDate r43) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 1954
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.parseProgram(java.lang.String, java.time.LocalDate):explorer.Program");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Uri getPickedFile() {
        State $this$getValue$iv = pickedFile$delegate;
        return (Uri) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setPickedFile(Uri uri) {
        MutableState $this$setValue$iv = pickedFile$delegate;
        $this$setValue$iv.setValue(uri);
    }

    public static final void receivePlan(Intent intent) {
        Intrinsics.checkNotNullParameter(intent, "intent");
        setPickedFile(intent.getData());
    }

    static /* synthetic */ Pair planProgress$default(Program program, LocalDate localDate, Map map, Map map2, List list, int i, Object obj) {
        if ((i & 16) != 0) {
            list = CollectionsKt.emptyList();
        }
        return planProgress(program, localDate, map, map2, list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Pair<Integer, Integer> planProgress(Program plan, LocalDate today, Map<String, ?> map, Map<YearMonth, ? extends Map<LocalDate, ? extends List<SessionRef>>> map2, List<BreakDays> list) {
        int total;
        boolean z;
        int total2 = 0;
        int completed = 0;
        int length = plan.getLength();
        for (Map.Entry<Integer, WeekSession> entry : plan.getDays().entrySet()) {
            int offset = entry.getKey().intValue();
            WeekSession work = entry.getValue();
            if ((offset >= 0 && offset < length) && work.getType() != 0) {
                LocalDate date = plan.getStart().plusDays(offset);
                Intrinsics.checkNotNull(date);
                if (pause(list, date) == null) {
                    int total3 = total2 + 1;
                    if (date.compareTo((ChronoLocalDate) today) <= 0) {
                        if (Intrinsics.areEqual(map.get(date.toString()), true)) {
                            total = total3;
                        } else {
                            Map<LocalDate, ? extends List<SessionRef>> map3 = map2.get(YearMonth.from(date));
                            Iterable iterableEmptyList = map3 != null ? (List) map3.get(date) : null;
                            if (iterableEmptyList == null) {
                                iterableEmptyList = CollectionsKt.emptyList();
                            }
                            Iterable $this$any$iv = iterableEmptyList;
                            if (!($this$any$iv instanceof Collection) || !((Collection) $this$any$iv).isEmpty()) {
                                Iterator it = $this$any$iv.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        Object element$iv = it.next();
                                        SessionRef it2 = (SessionRef) element$iv;
                                        total = total3;
                                        if (matchesWeek(work.getType(), it2.getType(), it2.getTitle())) {
                                            z = true;
                                            break;
                                        }
                                        total3 = total;
                                    } else {
                                        total = total3;
                                        z = false;
                                        break;
                                    }
                                }
                            } else {
                                total = total3;
                                z = false;
                            }
                            if (z) {
                            }
                        }
                        completed++;
                        total2 = total;
                    } else {
                        total = total3;
                    }
                    total2 = total;
                }
            }
        }
        return TuplesKt.to(Integer.valueOf(completed), Integer.valueOf(total2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:121:0x028d  */
    /* JADX WARN: Removed duplicated region for block: B:125:0x0308  */
    /* JADX WARN: Removed duplicated region for block: B:129:0x033f  */
    /* JADX WARN: Removed duplicated region for block: B:130:0x0352  */
    /* JADX WARN: Removed duplicated region for block: B:133:0x036d  */
    /* JADX WARN: Removed duplicated region for block: B:134:0x036f  */
    /* JADX WARN: Removed duplicated region for block: B:145:0x044f  */
    /* JADX WARN: Removed duplicated region for block: B:148:0x045b  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x0461  */
    /* JADX WARN: Removed duplicated region for block: B:152:0x0494  */
    /* JADX WARN: Removed duplicated region for block: B:156:0x04aa  */
    /* JADX WARN: Removed duplicated region for block: B:160:0x0513  */
    /* JADX WARN: Removed duplicated region for block: B:161:0x0515  */
    /* JADX WARN: Removed duplicated region for block: B:164:0x0520  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x052c A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:172:0x05b3  */
    /* JADX WARN: Removed duplicated region for block: B:175:0x05bf  */
    /* JADX WARN: Removed duplicated region for block: B:176:0x05c5  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x05f8  */
    /* JADX WARN: Removed duplicated region for block: B:183:0x060e A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:188:0x06a7  */
    /* JADX WARN: Removed duplicated region for block: B:348:0x0dfe  */
    /* JADX WARN: Removed duplicated region for block: B:349:0x0e00  */
    /* JADX WARN: Removed duplicated region for block: B:352:0x0e13  */
    /* JADX WARN: Removed duplicated region for block: B:356:0x0e23  */
    /* JADX WARN: Removed duplicated region for block: B:361:0x0e8b  */
    /* JADX WARN: Removed duplicated region for block: B:394:0x0fc7  */
    /* JADX WARN: Removed duplicated region for block: B:397:0x0fcd  */
    /* JADX WARN: Removed duplicated region for block: B:398:0x0fd0  */
    /* JADX WARN: Removed duplicated region for block: B:403:0x10d9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void PlanLibrary(final java.util.List<explorer.BreakDays> r117, final java.time.LocalDate r118, final java.util.Map<java.time.YearMonth, ? extends java.util.Map<java.time.LocalDate, ? extends java.util.List<explorer.SessionRef>>> r119, final java.util.List<explorer.Program> r120, final int r121, final int r122, final kotlin.jvm.functions.Function1<? super java.lang.Integer, kotlin.Unit> r123, final kotlin.jvm.functions.Function1<? super java.lang.Integer, kotlin.Unit> r124, final kotlin.jvm.functions.Function0<kotlin.Unit> r125, androidx.compose.runtime.Composer r126, final int r127) {
        /*
            Method dump skipped, instructions count: 4359
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.PlanLibrary(java.util.List, java.time.LocalDate, java.util.Map, java.util.List, int, int, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int PlanLibrary$lambda$321(MutableIntState $focus$delegate) {
        IntState $this$getValue$iv = (IntState) $focus$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Bitmap PlanLibrary$lambda$327(MutableState<Bitmap> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Bitmap) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float PlanLibrary$lambda$331(MutableFloatState $drag$delegate) {
        FloatState $this$getValue$iv = (FloatState) $drag$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:197:0x0889  */
    /* JADX WARN: Removed duplicated region for block: B:198:0x089d  */
    /* JADX WARN: Removed duplicated region for block: B:205:0x0969  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x0a89  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x0a95  */
    /* JADX WARN: Removed duplicated region for block: B:212:0x0a9b  */
    /* JADX WARN: Removed duplicated region for block: B:231:0x0c35  */
    /* JADX WARN: Removed duplicated region for block: B:235:0x0c71  */
    /* JADX WARN: Removed duplicated region for block: B:236:0x0c85  */
    /* JADX WARN: Removed duplicated region for block: B:239:0x0cff  */
    /* JADX WARN: Removed duplicated region for block: B:242:0x0d0b  */
    /* JADX WARN: Removed duplicated region for block: B:243:0x0d11  */
    /* JADX WARN: Removed duplicated region for block: B:254:0x0df6  */
    /* JADX WARN: Removed duplicated region for block: B:255:0x0df8  */
    /* JADX WARN: Removed duplicated region for block: B:257:0x0dfb  */
    /* JADX WARN: Removed duplicated region for block: B:260:0x0ecf  */
    /* JADX WARN: Removed duplicated region for block: B:263:0x0edb  */
    /* JADX WARN: Removed duplicated region for block: B:264:0x0edf  */
    /* JADX WARN: Removed duplicated region for block: B:275:0x1013  */
    /* JADX WARN: Removed duplicated region for block: B:278:0x101f  */
    /* JADX WARN: Removed duplicated region for block: B:279:0x1025  */
    /* JADX WARN: Removed duplicated region for block: B:290:0x10f2  */
    /* JADX WARN: Removed duplicated region for block: B:291:0x1108  */
    /* JADX WARN: Removed duplicated region for block: B:294:0x1167  */
    /* JADX WARN: Removed duplicated region for block: B:295:0x117f  */
    /* JADX WARN: Removed duplicated region for block: B:298:0x11cc  */
    /* JADX WARN: Removed duplicated region for block: B:302:0x1230  */
    /* JADX WARN: Removed duplicated region for block: B:337:0x1405  */
    /* JADX WARN: Removed duplicated region for block: B:340:0x1441  */
    /* JADX WARN: Removed duplicated region for block: B:341:0x1455  */
    /* JADX WARN: Removed duplicated region for block: B:344:0x153b  */
    /* JADX WARN: Removed duplicated region for block: B:347:0x1547  */
    /* JADX WARN: Removed duplicated region for block: B:348:0x154d  */
    /* JADX WARN: Removed duplicated region for block: B:368:0x16af  */
    /* JADX WARN: Removed duplicated region for block: B:474:0x1e16  */
    /* JADX WARN: Removed duplicated region for block: B:546:0x2461  */
    /* JADX WARN: Removed duplicated region for block: B:549:0x2471  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void ProgramEditor(final explorer.Program r180, final java.time.LocalDate r181, final java.util.List<explorer.BreakDays> r182, final java.lang.String r183, final kotlin.jvm.functions.Function1<? super explorer.Program, java.lang.String> r184, final kotlin.jvm.functions.Function0<kotlin.Unit> r185, final kotlin.jvm.functions.Function1<? super explorer.Program, kotlin.Unit> r186, androidx.compose.runtime.Composer r187, final int r188) {
        /*
            Method dump skipped, instructions count: 9366
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.ProgramEditor(explorer.Program, java.time.LocalDate, java.util.List, java.lang.String, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function0, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ProgramEditor$lambda$357(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ProgramEditor$lambda$358(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ProgramEditor$lambda$360(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ProgramEditor$lambda$361(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Program ProgramEditor$lambda$363(MutableState<Program> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Program) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int ProgramEditor$lambda$366(MutableIntState $week$delegate) {
        IntState $this$getValue$iv = (IntState) $week$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int ProgramEditor$lambda$369(MutableIntState $day$delegate) {
        IntState $this$getValue$iv = (IntState) $day$delegate;
        return $this$getValue$iv.getIntValue();
    }

    private static final String ProgramEditor$lambda$372(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ProgramEditor$lambda$375(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ProgramEditor$lambda$376(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ProgramEditor$lambda$379(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ProgramEditor$lambda$380(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ProgramEditor$lambda$382(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    private static final void ProgramEditor$lambda$383(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Program ProgramEditor$lambda$385(MutableState<Program> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Program) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ProgramEditor$leave(MutableState<Boolean> mutableState, MutableState<Program> mutableState2, MutableState<Boolean> mutableState3, Program value) {
        if (ProgramEditor$lambda$379(mutableState)) {
            return;
        }
        mutableState2.setValue(value);
        ProgramEditor$lambda$383(mutableState3, true);
        ProgramEditor$lambda$380(mutableState, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ProgramEditor$lambda$389(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ProgramEditor$lambda$390(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(int d, MutableState<Program> mutableState, WeekSession value) {
        mutableState.setValue(Program.copy$default(ProgramEditor$lambda$363(mutableState), null, null, 0, MapsKt.plus(ProgramEditor$lambda$363(mutableState).getDays(), TuplesKt.to(Integer.valueOf(d), WeekSession.copy$default(value, 0, 0, null, 0.0d, null, false, null, null, 223, null))), 7, null));
    }

    public static final void writePlanGuide(Context ctx, Intent intent) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(intent, "intent");
        Uri uri = intent.getData();
        if (uri == null) {
            return;
        }
        Context app = ctx.getApplicationContext();
        BuildersKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), (CoroutineContext) null, (CoroutineStart) null, new C00741(app, uri, null), 3, (Object) null);
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$writePlanGuide$1", f = "Year.kt", i = {}, l = {2951}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$writePlanGuide$1, reason: invalid class name and case insensitive filesystem */
    static final class C00741 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ Uri $uri;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00741(Context context, Uri uri, Continuation<? super C00741> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$uri = uri;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00741(this.$app, this.$uri, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) throws IOException {
            String message;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    try {
                        OutputStream outputStreamOpen = this.$app.getAssets().open("PlanPrompt.txt");
                        Context context = this.$app;
                        try {
                            InputStream input = outputStreamOpen;
                            OutputStream outputStreamOpenOutputStream = context.getContentResolver().openOutputStream(this.$uri, "wt");
                            Intrinsics.checkNotNull(outputStreamOpenOutputStream);
                            outputStreamOpen = outputStreamOpenOutputStream;
                            try {
                                OutputStream output = outputStreamOpen;
                                Intrinsics.checkNotNull(input);
                                ByteStreamsKt.copyTo$default(input, output, 0, 2, (Object) null);
                                CloseableKt.closeFinally(outputStreamOpen, (Throwable) null);
                                CloseableKt.closeFinally(outputStreamOpen, (Throwable) null);
                                message = "Instructions saved";
                            } finally {
                            }
                        } finally {
                        }
                    } catch (Exception e) {
                        message = "Couldn't save instructions. Please try again.";
                    }
                    this.label = 1;
                    if (BuildersKt.withContext(Dispatchers.getMain(), new C00171(this.$app, message, null), (Continuation) this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    break;
                case 1:
                    ResultKt.throwOnFailure($result);
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            return Unit.INSTANCE;
        }

        /* compiled from: Year.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.YearKt$writePlanGuide$1$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.YearKt$writePlanGuide$1$1, reason: invalid class name and collision with other inner class name */
        static final class C00171 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Context $app;
            final /* synthetic */ String $message;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C00171(Context context, String str, Continuation<? super C00171> continuation) {
                super(2, continuation);
                this.$app = context;
                this.$message = str;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C00171(this.$app, this.$message, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                switch (this.label) {
                    case 0:
                        ResultKt.throwOnFailure(obj);
                        Toast.makeText(this.$app, this.$message, 1).show();
                        return Unit.INSTANCE;
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void leg(JsonWriter $this$leg, Leg part) throws IOException {
        $this$leg.beginObject().name(part.getUnit()).value(part.getValue()).endObject();
    }

    private static final Leg leg(JsonReader $this$leg) throws IOException {
        $this$leg.beginObject();
        String strNextName = $this$leg.nextName();
        Intrinsics.checkNotNullExpressionValue(strNextName, "nextName(...)");
        Leg leg = new Leg(strNextName, $this$leg.nextInt());
        $this$leg.endObject();
        boolean z = false;
        if (CollectionsKt.listOf(new String[]{"meters", "seconds"}).contains(leg.getUnit())) {
            int value = leg.getValue();
            if (1 <= value && value < 100001) {
                z = true;
            }
        }
        if (z) {
            return leg;
        }
        throw new IllegalArgumentException("Use positive meters or seconds for each interval and rest.".toString());
    }

    /* JADX WARN: Code restructure failed: missing block: B:56:0x0118, code lost:
    
        throw new java.lang.IllegalStateException(("Unexpected set field: " + r3).toString());
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00dc  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static final explorer.Circuit circuit(android.util.JsonReader r12) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 354
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.circuit(android.util.JsonReader):explorer.Circuit");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:49:0x01d6  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01d9  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x01ed  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x029d  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x02a0  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x02b6  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0321  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void Adjust(final java.lang.String r55, final java.lang.String r56, final kotlin.jvm.functions.Function1<? super java.lang.Integer, kotlin.Unit> r57, androidx.compose.runtime.Composer r58, final int r59) {
        /*
            Method dump skipped, instructions count: 821
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.Adjust(java.lang.String, java.lang.String, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void LegControls(final String str, final Leg leg, final Function1<? super Leg, Unit> function1, Composer composer, final int i) {
        Composer composerStartRestartGroup = composer.startRestartGroup(1964380708);
        int i2 = i;
        if ((i & 6) == 0) {
            i2 |= composerStartRestartGroup.changed(str) ? 4 : 2;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changed(leg) ? 32 : 16;
        }
        if ((i & 384) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function1) ? 256 : 128;
        }
        if ((i2 & 147) == 146 && composerStartRestartGroup.getSkipping()) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1964380708, i2, -1, "explorer.LegControls (Year.kt:3010)");
            }
            List listListOf = CollectionsKt.listOf(new String[]{"TIME", "DISTANCE"});
            int i3 = !leg.getTime() ? 1 : 0;
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            boolean z = ((i2 & 14) == 4) | ((i2 & 112) == 32) | ((i2 & 896) == 256);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (z || objRememberedValue == Composer.Companion.getEmpty()) {
                Function1<Integer, Unit> function12 = new Function1<Integer, Unit>() { // from class: explorer.YearKt$LegControls$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke(((Number) p1).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int j) {
                        Leg leg2;
                        if ((j == 0) != leg.getTime()) {
                            Function1<Leg, Unit> function13 = function1;
                            if (j == 0) {
                                leg2 = new Leg("seconds", 60);
                            } else {
                                leg2 = new Leg("meters", Intrinsics.areEqual(str, "Rest") ? 100 : 400);
                            }
                            function13.invoke(leg2);
                        }
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function12);
                objRememberedValue = function12;
            }
            composerStartRestartGroup.endReplaceGroup();
            Choices(listListOf, i3, (Function1) objRememberedValue, composerStartRestartGroup, 6);
            final int i4 = leg.getTime() ? 5 : 25;
            String strLabel = leg.label();
            composerStartRestartGroup.startReplaceGroup(-1746271574);
            boolean zChanged = ((i2 & 896) == 256) | ((i2 & 112) == 32) | composerStartRestartGroup.changed(i4);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (zChanged || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Function1<Integer, Unit> function13 = new Function1<Integer, Unit>() { // from class: explorer.YearKt$LegControls$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke(((Number) p1).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int it) {
                        function1.invoke(Leg.copy$default(leg, null, RangesKt.coerceIn(leg.getValue() + (i4 * it), 1, 100000), 1, null));
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function13);
                objRememberedValue2 = function13;
            }
            composerStartRestartGroup.endReplaceGroup();
            Adjust(str, strLabel, (Function1) objRememberedValue2, composerStartRestartGroup, i2 & 14);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.LegControls.3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i5) {
                    YearKt.LegControls(str, leg, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:156:0x0652  */
    /* JADX WARN: Removed duplicated region for block: B:157:0x0654  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x06bd  */
    /* JADX WARN: Removed duplicated region for block: B:169:0x06bf  */
    /* JADX WARN: Removed duplicated region for block: B:181:0x071f  */
    /* JADX WARN: Removed duplicated region for block: B:198:0x0836  */
    /* JADX WARN: Removed duplicated region for block: B:199:0x0838  */
    /* JADX WARN: Removed duplicated region for block: B:206:0x0874  */
    /* JADX WARN: Removed duplicated region for block: B:209:0x08b4  */
    /* JADX WARN: Removed duplicated region for block: B:224:0x098e  */
    /* JADX WARN: Removed duplicated region for block: B:236:0x0a22  */
    /* JADX WARN: Removed duplicated region for block: B:239:0x0a48  */
    /* JADX WARN: Removed duplicated region for block: B:240:0x0a4a  */
    /* JADX WARN: Removed duplicated region for block: B:247:0x0a68  */
    /* JADX WARN: Removed duplicated region for block: B:281:0x0940 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void WorkoutBlocks(final explorer.WeekSession r78, final kotlin.jvm.functions.Function1<? super explorer.WeekSession, kotlin.Unit> r79, androidx.compose.runtime.Composer r80, final int r81) {
        /*
            Method dump skipped, instructions count: 2887
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.WorkoutBlocks(explorer.WeekSession, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void WorkoutBlocks$lambda$446$replace(Function1<? super WeekSession, Unit> function1, WeekSession $item, int $n, RepeatPair v) {
        Iterable $this$mapIndexed$iv = $item.getIntervals();
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
        int index$iv$iv = 0;
        for (Object item$iv$iv : $this$mapIndexed$iv) {
            int index$iv$iv2 = index$iv$iv + 1;
            if (index$iv$iv < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            RepeatPair p = (RepeatPair) item$iv$iv;
            if (index$iv$iv == $n) {
                p = v;
            }
            destination$iv$iv.add(p);
            index$iv$iv = index$iv$iv2;
        }
        function1.invoke(WeekSession.copy$default($item, 0, 0, null, 0.0d, null, false, (List) destination$iv$iv, null, 191, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void WorkoutBlocks$lambda$461$replace$450(Function1<? super WeekSession, Unit> function1, WeekSession $item, int $n, Circuit v) {
        Iterable $this$mapIndexed$iv = $item.getGroups();
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
        int index$iv$iv = 0;
        for (Object item$iv$iv : $this$mapIndexed$iv) {
            int index$iv$iv2 = index$iv$iv + 1;
            if (index$iv$iv < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Circuit b = (Circuit) item$iv$iv;
            if (index$iv$iv == $n) {
                b = v;
            }
            destination$iv$iv.add(b);
            index$iv$iv = index$iv$iv2;
        }
        function1.invoke(WeekSession.copy$default($item, 0, 0, null, 0.0d, null, false, null, (List) destination$iv$iv, 127, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void WorkoutBlocks$lambda$461$lambda$460$lambda$457$move(Circuit $g, int $j, Function1<? super WeekSession, Unit> function1, WeekSession $item, int $n, Exercise v) {
        Iterable $this$mapIndexed$iv = $g.getMoves();
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
        int index$iv$iv = 0;
        for (Object item$iv$iv : $this$mapIndexed$iv) {
            int index$iv$iv2 = index$iv$iv + 1;
            if (index$iv$iv < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            Exercise m = (Exercise) item$iv$iv;
            if (index$iv$iv == $j) {
                m = v;
            }
            destination$iv$iv.add(m);
            index$iv$iv = index$iv$iv2;
        }
        WorkoutBlocks$lambda$461$replace$450(function1, $item, $n, Circuit.copy$default($g, 0, 0, (List) destination$iv$iv, 3, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: SetDetails-XO-JAsU, reason: not valid java name */
    public static final void m122SetDetailsXOJAsU(final int number, final Circuit group, final long ink, Composer $composer, final int $changed) {
        Function0 factory$iv$iv$iv;
        Composer $composer2 = $composer.startRestartGroup(-1607903763);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(number) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changedInstance(group) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer2.changed(ink) ? 256 : 128;
        }
        if (($dirty & 147) == 146 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1607903763, $dirty, -1, "explorer.SetDetails (Year.kt:3065)");
            }
            Modifier modifier$iv$iv = PaddingKt.padding-3ABfNKs(BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Color.copy-wmQWz5c$default(ink, 0.09f, 0.0f, 0.0f, 0.0f, 14, (Object) null), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(15))), Dp.constructor-impl(10));
            Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
            Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(9));
            ComposerKt.sourceInformationMarkerStart($composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv = RowKt.rowMeasurePolicy(horizontal, centerVertically, $composer2, ((432 >> 3) & 14) | ((432 >> 3) & 112));
            int $changed$iv$iv = (432 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv$iv);
            Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                $composer2.createNode(factory$iv$iv$iv2);
            } else {
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            int i2 = ((432 >> 6) & 112) | 6;
            RowScope $this$SetDetails_XO_JAsU_u24lambda_u24464 = RowScopeInstance.INSTANCE;
            Modifier modifier$iv = RowScope.weight$default($this$SetDetails_XO_JAsU_u24lambda_u24464, Modifier.Companion, 1.0f, false, 2, (Object) null);
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(7));
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv2 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer2, ((48 >> 3) & 14) | ((48 >> 3) & 112));
            int $changed$iv$iv2 = (48 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv2 = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer2, modifier$iv);
            Function0 factory$iv$iv$iv3 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv3;
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv3;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i4 = ((48 >> 6) & 112) | 6;
            m118LabelT042LqI("SET " + number + "   ·   " + group.getRestSeconds() + "s between exercises", 12.0f, Color.copy-wmQWz5c$default(ink, 0.82f, 0.0f, 0.0f, 0.0f, 14, (Object) null), null, false, $composer2, 48, 24);
            FlowLayoutKt.FlowRow(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(5)), Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(5)), (Alignment.Vertical) null, 0, 0, ComposableLambdaKt.rememberComposableLambda(1739532972, true, new Function3<FlowRowScope, Composer, Integer, Unit>() { // from class: explorer.YearKt$SetDetails$1$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(3);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                    invoke((FlowRowScope) p1, (Composer) p2, ((Number) p3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(FlowRowScope $this$FlowRow, Composer $composer3, int $changed2) {
                    Iterator<Exercise> it;
                    YearKt$SetDetails$1$1$1 yearKt$SetDetails$1$1$1 = this;
                    Composer $composer$iv = $composer3;
                    Intrinsics.checkNotNullParameter($this$FlowRow, "$this$FlowRow");
                    if (($changed2 & 17) == 16 && $composer3.getSkipping()) {
                        $composer3.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1739532972, $changed2, -1, "explorer.SetDetails.<anonymous>.<anonymous>.<anonymous> (Year.kt:3072)");
                    }
                    Iterator<Exercise> it2 = group.getMoves().iterator();
                    while (it2.hasNext()) {
                        Exercise move = it2.next();
                        Modifier modifier$iv2 = PaddingKt.padding-VpY3zN4(BackgroundKt.background-bw27NRU(Modifier.Companion, Color.copy-wmQWz5c$default(Color.Companion.getWhite-0d7_KjU(), 0.54f, 0.0f, 0.0f, 0.0f, 14, (Object) null), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(16))), Dp.constructor-impl(10), Dp.constructor-impl(6));
                        Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getCenterVertically();
                        long j = ink;
                        ComposerKt.sourceInformationMarkerStart($composer$iv, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
                        Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getStart();
                        MeasurePolicy measurePolicy$iv3 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer$iv, ((384 >> 3) & 14) | ((384 >> 3) & 112));
                        int $changed$iv$iv3 = (384 << 3) & 112;
                        ComposerKt.sourceInformationMarkerStart($composer$iv, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                        int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer$iv, 0);
                        CompositionLocalMap localMap$iv$iv3 = $composer3.getCurrentCompositionLocalMap();
                        Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer$iv, modifier$iv2);
                        Function0 factory$iv$iv$iv4 = ComposeUiNode.Companion.getConstructor();
                        int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
                        ComposerKt.sourceInformationMarkerStart($composer$iv, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                        if (!($composer3.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        $composer3.startReusableNode();
                        if ($composer3.getInserting()) {
                            $composer$iv.createNode(factory$iv$iv$iv4);
                        } else {
                            $composer3.useNode();
                        }
                        Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer3);
                        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
                        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                        Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
                        if ($this$Layout_u24lambda_u240$iv$iv3.getInserting()) {
                            it = it2;
                        } else {
                            it = it2;
                            if (!Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
                            }
                            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
                            int i5 = ($changed$iv$iv$iv3 >> 6) & 14;
                            $composer$iv = $composer3;
                            ComposerKt.sourceInformationMarkerStart($composer$iv, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                            int i6 = ((384 >> 6) & 112) | 6;
                            RowScope $this$invoke_u24lambda_u240 = RowScopeInstance.INSTANCE;
                            YearKt.m118LabelT042LqI(move.getName(), 13.0f, j, $this$invoke_u24lambda_u240.weight(Modifier.Companion, 1.0f, false), false, $composer$iv, 48, 16);
                            BoxKt.Box(BackgroundKt.background-bw27NRU$default(SizeKt.height-3ABfNKs(SizeKt.width-3ABfNKs(PaddingKt.padding-VpY3zN4$default(Modifier.Companion, Dp.constructor-impl(7), 0.0f, 2, (Object) null), Dp.constructor-impl(1)), Dp.constructor-impl(15)), Color.copy-wmQWz5c$default(j, 0.32f, 0.0f, 0.0f, 0.0f, 14, (Object) null), (Shape) null, 2, (Object) null), $composer$iv, 0);
                            YearKt.m118LabelT042LqI(move.getReps(), 13.0f, j, SizeKt.widthIn-VpY3zN4$default(Modifier.Companion, 0.0f, Dp.constructor-impl(88), 1, (Object) null), false, $composer$iv, 3120, 16);
                            ComposerKt.sourceInformationMarkerEnd($composer$iv);
                            $composer3.endNode();
                            ComposerKt.sourceInformationMarkerEnd($composer3);
                            ComposerKt.sourceInformationMarkerEnd($composer3);
                            ComposerKt.sourceInformationMarkerEnd($composer3);
                            yearKt$SetDetails$1$1$1 = this;
                            it2 = it;
                        }
                        $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
                        $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
                        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
                        int i52 = ($changed$iv$iv$iv3 >> 6) & 14;
                        $composer$iv = $composer3;
                        ComposerKt.sourceInformationMarkerStart($composer$iv, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                        int i62 = ((384 >> 6) & 112) | 6;
                        RowScope $this$invoke_u24lambda_u2402 = RowScopeInstance.INSTANCE;
                        YearKt.m118LabelT042LqI(move.getName(), 13.0f, j, $this$invoke_u24lambda_u2402.weight(Modifier.Companion, 1.0f, false), false, $composer$iv, 48, 16);
                        BoxKt.Box(BackgroundKt.background-bw27NRU$default(SizeKt.height-3ABfNKs(SizeKt.width-3ABfNKs(PaddingKt.padding-VpY3zN4$default(Modifier.Companion, Dp.constructor-impl(7), 0.0f, 2, (Object) null), Dp.constructor-impl(1)), Dp.constructor-impl(15)), Color.copy-wmQWz5c$default(j, 0.32f, 0.0f, 0.0f, 0.0f, 14, (Object) null), (Shape) null, 2, (Object) null), $composer$iv, 0);
                        YearKt.m118LabelT042LqI(move.getReps(), 13.0f, j, SizeKt.widthIn-VpY3zN4$default(Modifier.Companion, 0.0f, Dp.constructor-impl(88), 1, (Object) null), false, $composer$iv, 3120, 16);
                        ComposerKt.sourceInformationMarkerEnd($composer$iv);
                        $composer3.endNode();
                        ComposerKt.sourceInformationMarkerEnd($composer3);
                        ComposerKt.sourceInformationMarkerEnd($composer3);
                        ComposerKt.sourceInformationMarkerEnd($composer3);
                        yearKt$SetDetails$1$1$1 = this;
                        it2 = it;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, $composer2, 54), $composer2, 1573302, 56);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            m118LabelT042LqI(new StringBuilder().append((char) 215).append(group.getRounds()).toString(), group.getRounds() < 100 ? 31.0f : 24.0f, ink, null, true, $composer2, ($dirty & 896) | 24576, 8);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$SetDetails$2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i5) {
                    YearKt.m122SetDetailsXOJAsU(number, group, ink, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ClearPlanButton(final Function0<Unit> function0, Composer $composer, final int $changed) {
        Function0 factory$iv$iv$iv;
        Function0 factory$iv$iv$iv2;
        Composer $composer2;
        Function0 factory$iv$iv$iv3;
        Composer $composer3 = $composer.startRestartGroup(-1005086900);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 4 : 2;
        }
        if (($dirty & 3) == 2 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1005086900, $dirty, -1, "explorer.ClearPlanButton (Year.kt:3087)");
            }
            CompositionLocal this_$iv = AndroidCompositionLocals_androidKt.getLocalView();
            ComposerKt.sourceInformationMarkerStart($composer3, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer3.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            final View view = (View) objConsume;
            final State onClear$delegate = SnapshotStateKt.rememberUpdatedState(function0, $composer3, $dirty & 14);
            $composer3.startReplaceGroup(1849434622);
            Object it$iv = $composer3.rememberedValue();
            if (it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = PrimitiveSnapshotStateKt.mutableFloatStateOf(0.0f);
                $composer3.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            final MutableFloatState fill$delegate = (MutableFloatState) it$iv;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv2 = $composer3.rememberedValue();
            if (it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = SnapshotIntStateKt.mutableIntStateOf(0);
                $composer3.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            final MutableIntState warning$delegate = (MutableIntState) it$iv2;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv3 = $composer3.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Animatable animatableAnimatable$default = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer3.updateRememberedValue(animatableAnimatable$default);
                it$iv3 = animatableAnimatable$default;
            }
            final Animatable shake = (Animatable) it$iv3;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv4 = $composer3.rememberedValue();
            if (it$iv4 == Composer.Companion.getEmpty()) {
                Object value$iv3 = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer3.updateRememberedValue(value$iv3);
                it$iv4 = value$iv3;
            }
            final Animatable pop = (Animatable) it$iv4;
            $composer3.endReplaceGroup();
            final long red = ColorKt.Color(4294923836L);
            Integer numValueOf = Integer.valueOf(ClearPlanButton$lambda$470(warning$delegate));
            $composer3.startReplaceGroup(-1746271574);
            boolean invalid$iv = $composer3.changedInstance(shake) | $composer3.changedInstance(pop);
            Object it$iv5 = $composer3.rememberedValue();
            if (invalid$iv || it$iv5 == Composer.Companion.getEmpty()) {
                Object value$iv4 = (Function2) new YearKt$ClearPlanButton$1$1(pop, warning$delegate, shake, null);
                $composer3.updateRememberedValue(value$iv4);
                it$iv5 = value$iv4;
            }
            $composer3.endReplaceGroup();
            EffectsKt.LaunchedEffect(numValueOf, (Function2) it$iv5, $composer3, 0);
            Modifier modifier$iv = PaddingKt.padding-qDBjuR0$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0.0f, Dp.constructor-impl(9), 0.0f, 0.0f, 13, (Object) null);
            Alignment contentAlignment$iv = Alignment.Companion.getCenter();
            ComposerKt.sourceInformationMarkerStart($composer3, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
            int $changed$iv$iv = (54 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap localMap$iv$iv = $composer3.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer3, modifier$iv);
            Function0 factory$iv$iv$iv4 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv4;
                $composer3.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv4;
                $composer3.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer3);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer3, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            int i2 = ((54 >> 6) & 112) | 6;
            BoxScope $this$ClearPlanButton_u24lambda_u24482 = BoxScopeInstance.INSTANCE;
            Modifier modifier = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(48));
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv2 = $composer3.changedInstance(shake);
            Object value$iv5 = $composer3.rememberedValue();
            if (invalid$iv2 || value$iv5 == Composer.Companion.getEmpty()) {
                value$iv5 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$ClearPlanButton$2$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((GraphicsLayerScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        $this$graphicsLayer.setTranslationX(((Number) shake.getValue()).floatValue() * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(1)));
                        $this$graphicsLayer.setRotationZ(((Number) shake.getValue()).floatValue() * 0.48f);
                        $this$graphicsLayer.setShape(RoundedCornerShapeKt.getCircleShape());
                        $this$graphicsLayer.setClip(true);
                    }
                };
                $composer3.updateRememberedValue(value$iv5);
            }
            $composer3.endReplaceGroup();
            Modifier modifier2 = BorderKt.border-xT4_qwU(BackgroundKt.background-bw27NRU$default(GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) value$iv5), ColorKt.Color(4282457890L), (Shape) null, 2, (Object) null), Dp.constructor-impl(1), red, RoundedCornerShapeKt.getCircleShape());
            $composer3.startReplaceGroup(1849434622);
            Object it$iv6 = $composer3.rememberedValue();
            if (it$iv6 == Composer.Companion.getEmpty()) {
                Object value$iv6 = (Function1) new Function1<SemanticsPropertyReceiver, Unit>() { // from class: explorer.YearKt$ClearPlanButton$2$2$1
                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((SemanticsPropertyReceiver) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(SemanticsPropertyReceiver $this$semantics) {
                        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
                        SemanticsPropertiesKt.setContentDescription($this$semantics, "Hold for 1.6 seconds to clear this plan");
                    }
                };
                $composer3.updateRememberedValue(value$iv6);
                it$iv6 = value$iv6;
            }
            $composer3.endReplaceGroup();
            Modifier modifierSemantics$default = SemanticsModifierKt.semantics$default(modifier2, false, (Function1) it$iv6, 1, (Object) null);
            Unit unit = Unit.INSTANCE;
            $composer3.startReplaceGroup(-1224400529);
            boolean invalid$iv3 = $composer3.changedInstance(view) | $composer3.changed(onClear$delegate);
            Object it$iv7 = $composer3.rememberedValue();
            if (invalid$iv3 || it$iv7 == Composer.Companion.getEmpty()) {
                Object value$iv7 = (PointerInputEventHandler) new PointerInputEventHandler() { // from class: explorer.YearKt$ClearPlanButton$2$3$1

                    /* compiled from: Year.kt */
                    @Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/gestures/PressGestureScope;", "it", "Landroidx/compose/ui/geometry/Offset;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                    @DebugMetadata(c = "explorer.YearKt$ClearPlanButton$2$3$1$1", f = "Year.kt", i = {}, l = {3113}, m = "invokeSuspend", n = {}, s = {})
                    /* renamed from: explorer.YearKt$ClearPlanButton$2$3$1$1, reason: invalid class name */
                    static final class AnonymousClass1 extends SuspendLambda implements Function3<PressGestureScope, Offset, Continuation<? super Unit>, Object> {
                        final /* synthetic */ MutableFloatState $fill$delegate;
                        final /* synthetic */ State<Function0<Unit>> $onClear$delegate;
                        final /* synthetic */ View $view;
                        final /* synthetic */ MutableIntState $warning$delegate;
                        private /* synthetic */ Object L$0;
                        int label;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        AnonymousClass1(MutableFloatState mutableFloatState, View view, State<? extends Function0<Unit>> state, MutableIntState mutableIntState, Continuation<? super AnonymousClass1> continuation) {
                            super(3, continuation);
                            this.$fill$delegate = mutableFloatState;
                            this.$view = view;
                            this.$onClear$delegate = state;
                            this.$warning$delegate = mutableIntState;
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            return m147invoked4ec7I((PressGestureScope) obj, ((Offset) obj2).unbox-impl(), (Continuation) obj3);
                        }

                        /* renamed from: invoke-d-4ec7I, reason: not valid java name */
                        public final Object m147invoked4ec7I(PressGestureScope pressGestureScope, long j, Continuation<? super Unit> continuation) {
                            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$fill$delegate, this.$view, this.$onClear$delegate, this.$warning$delegate, continuation);
                            anonymousClass1.L$0 = pressGestureScope;
                            return anonymousClass1.invokeSuspend(Unit.INSTANCE);
                        }

                        /* compiled from: Year.kt */
                        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                        @DebugMetadata(c = "explorer.YearKt$ClearPlanButton$2$3$1$1$1", f = "Year.kt", i = {0}, l = {3124}, m = "invokeSuspend", n = {"job"}, s = {"L$0"})
                        /* renamed from: explorer.YearKt$ClearPlanButton$2$3$1$1$1, reason: invalid class name and collision with other inner class name */
                        static final class C00051 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                            final /* synthetic */ PressGestureScope $$this$detectTapGestures;
                            final /* synthetic */ MutableFloatState $fill$delegate;
                            final /* synthetic */ State<Function0<Unit>> $onClear$delegate;
                            final /* synthetic */ View $view;
                            final /* synthetic */ MutableIntState $warning$delegate;
                            private /* synthetic */ Object L$0;
                            int label;

                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            C00051(PressGestureScope pressGestureScope, MutableFloatState mutableFloatState, View view, State<? extends Function0<Unit>> state, MutableIntState mutableIntState, Continuation<? super C00051> continuation) {
                                super(2, continuation);
                                this.$$this$detectTapGestures = pressGestureScope;
                                this.$fill$delegate = mutableFloatState;
                                this.$view = view;
                                this.$onClear$delegate = state;
                                this.$warning$delegate = mutableIntState;
                            }

                            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                                Continuation<Unit> c00051 = new C00051(this.$$this$detectTapGestures, this.$fill$delegate, this.$view, this.$onClear$delegate, this.$warning$delegate, continuation);
                                c00051.L$0 = obj;
                                return c00051;
                            }

                            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
                            }

                            /* JADX WARN: Removed duplicated region for block: B:23:0x0084  */
                            /* JADX WARN: Removed duplicated region for block: B:32:0x00a0  */
                            /*
                                Code decompiled incorrectly, please refer to instructions dump.
                                To view partially-correct add '--show-bad-code' argument
                            */
                            public final java.lang.Object invokeSuspend(java.lang.Object r13) throws java.lang.Throwable {
                                /*
                                    r12 = this;
                                    java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                                    int r1 = r12.label
                                    r2 = 1065353216(0x3f800000, float:1.0)
                                    r3 = 0
                                    r4 = 1
                                    r5 = 0
                                    switch(r1) {
                                        case 0: goto L23;
                                        case 1: goto L16;
                                        default: goto Le;
                                    }
                                Le:
                                    java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
                                    java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                                    r13.<init>(r0)
                                    throw r13
                                L16:
                                    java.lang.Object r0 = r12.L$0
                                    kotlinx.coroutines.Job r0 = (kotlinx.coroutines.Job) r0
                                    kotlin.ResultKt.throwOnFailure(r13)     // Catch: java.lang.Throwable -> L20
                                    r6 = r0
                                    r0 = r13
                                    goto L59
                                L20:
                                    r1 = move-exception
                                    goto L93
                                L23:
                                    kotlin.ResultKt.throwOnFailure(r13)
                                    java.lang.Object r1 = r12.L$0
                                    kotlinx.coroutines.CoroutineScope r1 = (kotlinx.coroutines.CoroutineScope) r1
                                    androidx.compose.runtime.MutableFloatState r6 = r12.$fill$delegate
                                    explorer.YearKt.access$ClearPlanButton$lambda$468(r6, r3)
                                    explorer.YearKt$ClearPlanButton$2$3$1$1$1$job$1 r6 = new explorer.YearKt$ClearPlanButton$2$3$1$1$1$job$1
                                    android.view.View r7 = r12.$view
                                    androidx.compose.runtime.MutableFloatState r8 = r12.$fill$delegate
                                    androidx.compose.runtime.State<kotlin.jvm.functions.Function0<kotlin.Unit>> r9 = r12.$onClear$delegate
                                    r6.<init>(r7, r8, r9, r5)
                                    r9 = r6
                                    kotlin.jvm.functions.Function2 r9 = (kotlin.jvm.functions.Function2) r9
                                    r10 = 3
                                    r11 = 0
                                    r7 = 0
                                    r8 = 0
                                    r6 = r1
                                    kotlinx.coroutines.Job r6 = kotlinx.coroutines.BuildersKt.launch$default(r6, r7, r8, r9, r10, r11)
                                    androidx.compose.foundation.gestures.PressGestureScope r1 = r12.$$this$detectTapGestures     // Catch: java.lang.Throwable -> L91
                                    r7 = r12
                                    kotlin.coroutines.Continuation r7 = (kotlin.coroutines.Continuation) r7     // Catch: java.lang.Throwable -> L91
                                    r12.L$0 = r6     // Catch: java.lang.Throwable -> L91
                                    r12.label = r4     // Catch: java.lang.Throwable -> L91
                                    java.lang.Object r1 = r1.tryAwaitRelease(r7)     // Catch: java.lang.Throwable -> L91
                                    if (r1 != r0) goto L57
                                    return r0
                                L57:
                                    r0 = r13
                                    r13 = r1
                                L59:
                                    java.lang.Boolean r13 = (java.lang.Boolean) r13     // Catch: java.lang.Throwable -> L8d
                                    boolean r13 = r13.booleanValue()     // Catch: java.lang.Throwable -> L8d
                                    if (r13 == 0) goto L77
                                    androidx.compose.runtime.MutableFloatState r1 = r12.$fill$delegate     // Catch: java.lang.Throwable -> L8d
                                    float r1 = explorer.YearKt.access$ClearPlanButton$lambda$467(r1)     // Catch: java.lang.Throwable -> L8d
                                    int r1 = (r1 > r2 ? 1 : (r1 == r2 ? 0 : -1))
                                    if (r1 >= 0) goto L77
                                    androidx.compose.runtime.MutableIntState r1 = r12.$warning$delegate     // Catch: java.lang.Throwable -> L8d
                                    int r1 = explorer.YearKt.access$ClearPlanButton$lambda$470(r1)     // Catch: java.lang.Throwable -> L8d
                                    androidx.compose.runtime.MutableIntState r13 = r12.$warning$delegate     // Catch: java.lang.Throwable -> L8d
                                    int r1 = r1 + r4
                                    explorer.YearKt.access$ClearPlanButton$lambda$471(r13, r1)     // Catch: java.lang.Throwable -> L8d
                                L77:
                                    kotlinx.coroutines.Job.DefaultImpls.cancel$default(r6, r5, r4, r5)
                                    androidx.compose.runtime.MutableFloatState r13 = r12.$fill$delegate
                                    float r13 = explorer.YearKt.access$ClearPlanButton$lambda$467(r13)
                                    int r13 = (r13 > r2 ? 1 : (r13 == r2 ? 0 : -1))
                                    if (r13 >= 0) goto L89
                                    androidx.compose.runtime.MutableFloatState r13 = r12.$fill$delegate
                                    explorer.YearKt.access$ClearPlanButton$lambda$468(r13, r3)
                                L89:
                                    kotlin.Unit r13 = kotlin.Unit.INSTANCE
                                    return r13
                                L8d:
                                    r1 = move-exception
                                    r13 = r0
                                    r0 = r6
                                    goto L93
                                L91:
                                    r1 = move-exception
                                    r0 = r6
                                L93:
                                    kotlinx.coroutines.Job.DefaultImpls.cancel$default(r0, r5, r4, r5)
                                    androidx.compose.runtime.MutableFloatState r0 = r12.$fill$delegate
                                    float r0 = explorer.YearKt.access$ClearPlanButton$lambda$467(r0)
                                    int r0 = (r0 > r2 ? 1 : (r0 == r2 ? 0 : -1))
                                    if (r0 >= 0) goto La5
                                    androidx.compose.runtime.MutableFloatState r0 = r12.$fill$delegate
                                    explorer.YearKt.access$ClearPlanButton$lambda$468(r0, r3)
                                La5:
                                    throw r1
                                */
                                throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$ClearPlanButton$2$3$1.AnonymousClass1.C00051.invokeSuspend(java.lang.Object):java.lang.Object");
                            }
                        }

                        public final Object invokeSuspend(Object $result) {
                            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                            switch (this.label) {
                                case 0:
                                    ResultKt.throwOnFailure($result);
                                    PressGestureScope $this$detectTapGestures = (PressGestureScope) this.L$0;
                                    this.label = 1;
                                    if (CoroutineScopeKt.coroutineScope(new C00051($this$detectTapGestures, this.$fill$delegate, this.$view, this.$onClear$delegate, this.$warning$delegate, null), (Continuation) this) == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    break;
                                case 1:
                                    ResultKt.throwOnFailure($result);
                                    break;
                                default:
                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            return Unit.INSTANCE;
                        }
                    }

                    public final Object invoke(PointerInputScope $this$pointerInput, Continuation<? super Unit> continuation) {
                        Object objDetectTapGestures$default = TapGestureDetectorKt.detectTapGestures$default($this$pointerInput, (Function1) null, (Function1) null, new AnonymousClass1(fill$delegate, view, onClear$delegate, warning$delegate, null), (Function1) null, continuation, 11, (Object) null);
                        return objDetectTapGestures$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDetectTapGestures$default : Unit.INSTANCE;
                    }
                };
                $composer3.updateRememberedValue(value$iv7);
                it$iv7 = value$iv7;
            }
            $composer3.endReplaceGroup();
            Modifier modifier$iv2 = SuspendingPointerInputFilterKt.pointerInput(modifierSemantics$default, unit, (PointerInputEventHandler) it$iv7);
            Alignment contentAlignment$iv2 = Alignment.Companion.getCenter();
            ComposerKt.sourceInformationMarkerStart($composer3, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv2 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv2, false);
            int $changed$iv$iv2 = (48 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap localMap$iv$iv2 = $composer3.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer3, modifier$iv2);
            Function0 factory$iv$iv$iv5 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                factory$iv$iv$iv2 = factory$iv$iv$iv5;
                $composer3.createNode(factory$iv$iv$iv2);
            } else {
                factory$iv$iv$iv2 = factory$iv$iv$iv5;
                $composer3.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer3);
            $composer2 = $composer3;
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer3, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScope boxScope = BoxScopeInstance.INSTANCE;
            int i4 = ((48 >> 6) & 112) | 6;
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer3.startReplaceGroup(-1633490746);
            Object value$iv8 = $composer3.rememberedValue();
            if (value$iv8 == Composer.Companion.getEmpty()) {
                value$iv8 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$ClearPlanButton$2$4$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        float f = YearKt.ClearPlanButton$lambda$467(fill$delegate);
                        if (f > 0.0f) {
                            androidx.compose.ui.graphics.Path wave = AndroidPath_androidKt.Path();
                            long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv = (int) (arg0$iv & 4294967295L);
                            wave.moveTo(0.0f, Float.intBitsToFloat(bits$iv$iv$iv));
                            for (int i5 = 0; i5 < 61; i5++) {
                                float x = i5 / 60.0f;
                                float y = (1.0f - f) + (((float) Math.sin(f * 3.141592653589793d)) * 0.08f * ((float) Math.sin(((3 * x) + (7 * f)) * 3.141592653589793d)));
                                long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                                int bits$iv$iv$iv2 = (int) (arg0$iv2 >> 32);
                                float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv2) * x;
                                long arg0$iv3 = $this$Canvas.getSize-NH-jbRc();
                                int bits$iv$iv$iv3 = (int) (arg0$iv3 & 4294967295L);
                                wave.lineTo(fIntBitsToFloat, Float.intBitsToFloat(bits$iv$iv$iv3) * y);
                            }
                            long arg0$iv4 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv4 = (int) (arg0$iv4 >> 32);
                            float fIntBitsToFloat2 = Float.intBitsToFloat(bits$iv$iv$iv4);
                            long arg0$iv5 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv5 = (int) (4294967295L & arg0$iv5);
                            wave.lineTo(fIntBitsToFloat2, Float.intBitsToFloat(bits$iv$iv$iv5));
                            wave.close();
                            DrawScope.drawPath-LG529CI$default($this$Canvas, wave, red, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 60, (Object) null);
                        }
                    }
                };
                $composer3.updateRememberedValue(value$iv8);
            }
            $composer3.endReplaceGroup();
            CanvasKt.Canvas(modifierFillMaxSize$default, (Function1) value$iv8, $composer3, 54);
            m118LabelT042LqI(ClearPlanButton$lambda$467(fill$delegate) > 0.0f ? "KEEP HOLDING" : ((Number) pop.getValue()).floatValue() > 0.1f ? "HOLD TO CLEAR" : "CLEAR PLAN", 17.0f, Color.Companion.getWhite-0d7_KjU(), null, true, $composer3, 25008, 8);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer3.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            Modifier modifierAlign = $this$ClearPlanButton_u24lambda_u24482.align(Modifier.Companion, Alignment.Companion.getTopCenter());
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv4 = $composer3.changedInstance(pop);
            Object it$iv8 = $composer3.rememberedValue();
            if (invalid$iv4 || it$iv8 == Composer.Companion.getEmpty()) {
                Object value$iv9 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$ClearPlanButton$2$5$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((GraphicsLayerScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        $this$graphicsLayer.setScaleX(((Number) pop.getValue()).floatValue());
                        $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
                        $this$graphicsLayer.setTranslationY((-$this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(18))) * ((Number) pop.getValue()).floatValue());
                    }
                };
                $composer3.updateRememberedValue(value$iv9);
                it$iv8 = value$iv9;
            }
            $composer3.endReplaceGroup();
            Modifier modifier$iv3 = BackgroundKt.background-bw27NRU(SizeKt.size-3ABfNKs(GraphicsLayerModifierKt.graphicsLayer(modifierAlign, (Function1) it$iv8), Dp.constructor-impl(25)), red, RoundedCornerShapeKt.getCircleShape());
            Alignment contentAlignment$iv3 = Alignment.Companion.getCenter();
            ComposerKt.sourceInformationMarkerStart($composer3, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv3 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv3, false);
            int $changed$iv$iv3 = (48 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap localMap$iv$iv3 = $composer3.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer3, modifier$iv3);
            Function0 factory$iv$iv$iv6 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                factory$iv$iv$iv3 = factory$iv$iv$iv6;
                $composer3.createNode(factory$iv$iv$iv3);
            } else {
                factory$iv$iv$iv3 = factory$iv$iv$iv6;
                $composer3.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer3);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv3.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
                $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
                $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
            int i5 = ($changed$iv$iv$iv3 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer3, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScope boxScope2 = BoxScopeInstance.INSTANCE;
            int i6 = ((48 >> 6) & 112) | 6;
            m118LabelT042LqI("!", 17.0f, Color.Companion.getBlack-0d7_KjU(), null, false, $composer3, 438, 24);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer3.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.ClearPlanButton.3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i7) {
                    YearKt.ClearPlanButton(function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Function0<Unit> ClearPlanButton$lambda$465(State<? extends Function0<Unit>> state) {
        Object thisObj$iv = state.getValue();
        return (Function0) thisObj$iv;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float ClearPlanButton$lambda$467(MutableFloatState $fill$delegate) {
        FloatState $this$getValue$iv = (FloatState) $fill$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int ClearPlanButton$lambda$470(MutableIntState $warning$delegate) {
        IntState $this$getValue$iv = (IntState) $warning$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<WeekSession> swapDays(List<WeekSession> list, int a, int b) {
        WeekSession weekSession;
        List<WeekSession> $this$mapIndexed$iv = list;
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
        int index$iv$iv = 0;
        for (Object item$iv$iv : $this$mapIndexed$iv) {
            int index$iv$iv2 = index$iv$iv + 1;
            if (index$iv$iv < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            WeekSession v = (WeekSession) item$iv$iv;
            if (index$iv$iv == a) {
                weekSession = list.get(b);
            } else if (index$iv$iv == b) {
                weekSession = list.get(a);
            } else {
                destination$iv$iv.add(v);
                index$iv$iv = index$iv$iv2;
            }
            v = weekSession;
            destination$iv$iv.add(v);
            index$iv$iv = index$iv$iv2;
        }
        return (List) destination$iv$iv;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void SingleWorkoutEditor(final DayEdit request, final Function0<Unit> function0, final Function1<? super WeekSession, Unit> function1, Composer $composer, final int $changed) {
        Function0 factory$iv$iv$iv;
        Composer $composer2;
        Function0 factory$iv$iv$iv2;
        Function0 factory$iv$iv$iv3;
        Function0 factory$iv$iv$iv4;
        final SnapshotStateMap options;
        Composer $composer3 = $composer.startRestartGroup(2123343627);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(request) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changedInstance(function1) ? 256 : 128;
        }
        if (($dirty & 147) == 146 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(2123343627, $dirty, -1, "explorer.SingleWorkoutEditor (Year.kt:3163)");
            }
            $composer3.startReplaceGroup(1849434622);
            Object it$iv = $composer3.rememberedValue();
            if (it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = SnapshotStateKt.mutableStateMapOf();
                $composer3.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            SnapshotStateMap options2 = (SnapshotStateMap) it$iv;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv2 = $composer3.rememberedValue();
            if (it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = SnapshotStateKt.mutableStateOf$default(request.getInitial(), (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            final MutableState item$delegate = (MutableState) it$iv2;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv3 = $composer3.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv3 = SnapshotStateKt.mutableStateOf$default("", (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer3.updateRememberedValue(value$iv3);
                it$iv3 = value$iv3;
            }
            final MutableState message$delegate = (MutableState) it$iv3;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv = ($dirty & 112) == 32;
            Object it$iv4 = $composer3.rememberedValue();
            if (invalid$iv || it$iv4 == Composer.Companion.getEmpty()) {
                Object value$iv4 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m254invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m254invoke() {
                        function0.invoke();
                    }
                };
                $composer3.updateRememberedValue(value$iv4);
                it$iv4 = value$iv4;
            }
            $composer3.endReplaceGroup();
            BackHandlerKt.BackHandler(false, (Function0) it$iv4, $composer3, 0, 1);
            $composer3.startReplaceGroup(1849434622);
            Object it$iv5 = $composer3.rememberedValue();
            if (it$iv5 == Composer.Companion.getEmpty()) {
                Animatable animatableAnimatable$default = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer3.updateRememberedValue(animatableAnimatable$default);
                it$iv5 = animatableAnimatable$default;
            }
            final Animatable enter = (Animatable) it$iv5;
            $composer3.endReplaceGroup();
            Unit unit = Unit.INSTANCE;
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv2 = $composer3.changedInstance(enter);
            Object it$iv6 = $composer3.rememberedValue();
            if (invalid$iv2 || it$iv6 == Composer.Companion.getEmpty()) {
                Object value$iv5 = (Function2) new YearKt$SingleWorkoutEditor$2$1(enter, null);
                $composer3.updateRememberedValue(value$iv5);
                it$iv6 = value$iv5;
            }
            $composer3.endReplaceGroup();
            EffectsKt.LaunchedEffect(unit, (Function2) it$iv6, $composer3, 6);
            Modifier modifier = BackgroundKt.background-bw27NRU$default(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), Color.Companion.getBlack-0d7_KjU(), (Shape) null, 2, (Object) null);
            $composer3.startReplaceGroup(1849434622);
            Object it$iv7 = $composer3.rememberedValue();
            if (it$iv7 == Composer.Companion.getEmpty()) {
                Object value$iv6 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$3$1
                    public /* bridge */ /* synthetic */ Object invoke() {
                        m255invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m255invoke() {
                    }
                };
                $composer3.updateRememberedValue(value$iv6);
                it$iv7 = value$iv6;
            }
            $composer3.endReplaceGroup();
            Modifier modifier2 = PaddingKt.padding-3ABfNKs(WindowInsetsPadding_androidKt.imePadding(WindowInsetsPaddingKt.windowInsetsPadding(ClickableKt.clickable-XHw0xAI$default(modifier, false, (String) null, (Role) null, (Function0) it$iv7, 6, (Object) null), WindowInsets_androidKt.getSafeDrawing(WindowInsets.Companion, $composer3, 6))), Dp.constructor-impl(16));
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv3 = $composer3.changedInstance(enter);
            Object it$iv8 = $composer3.rememberedValue();
            if (invalid$iv3 || it$iv8 == Composer.Companion.getEmpty()) {
                Object value$iv7 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$4$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((GraphicsLayerScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        $this$graphicsLayer.setAlpha(RangesKt.coerceIn(((Number) enter.getValue()).floatValue(), 0.0f, 1.0f));
                        float fFloatValue = 1 - ((Number) enter.getValue()).floatValue();
                        long arg0$iv = $this$graphicsLayer.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (4294967295L & arg0$iv);
                        $this$graphicsLayer.setTranslationY(fFloatValue * Float.intBitsToFloat(bits$iv$iv$iv) * 0.18f);
                    }
                };
                $composer3.updateRememberedValue(value$iv7);
                it$iv8 = value$iv7;
            }
            $composer3.endReplaceGroup();
            Modifier modifier$iv = GraphicsLayerModifierKt.graphicsLayer(modifier2, (Function1) it$iv8);
            ComposerKt.sourceInformationMarkerStart($composer3, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer3, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            int $changed$iv$iv = (0 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap localMap$iv$iv = $composer3.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer3, modifier$iv);
            Function0 factory$iv$iv$iv5 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv5;
                $composer3.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv5;
                $composer3.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer3);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer3, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i2 = ((0 >> 6) & 112) | 6;
            Modifier modifier$iv$iv = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getSpaceBetween();
            Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getCenterVertically();
            $composer2 = $composer3;
            ComposerKt.sourceInformationMarkerStart($composer3, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv2 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer3, ((438 >> 3) & 14) | ((438 >> 3) & 112));
            int $changed$iv$iv2 = (438 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap localMap$iv$iv2 = $composer3.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer3, modifier$iv$iv);
            Function0 factory$iv$iv$iv6 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                factory$iv$iv$iv2 = factory$iv$iv$iv6;
                $composer3.createNode(factory$iv$iv$iv2);
            } else {
                factory$iv$iv$iv2 = factory$iv$iv$iv6;
                $composer3.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer3);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer3, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i4 = ((438 >> 6) & 112) | 6;
            long j = Color.Companion.getWhite-0d7_KjU();
            Modifier modifier3 = Modifier.Companion;
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv4 = ($dirty & 112) == 32;
            Object it$iv9 = $composer3.rememberedValue();
            if (invalid$iv4 || it$iv9 == Composer.Companion.getEmpty()) {
                Object value$iv8 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$5$1$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m256invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m256invoke() {
                        function0.invoke();
                    }
                };
                $composer3.updateRememberedValue(value$iv8);
                it$iv9 = value$iv8;
            }
            $composer3.endReplaceGroup();
            m118LabelT042LqI("Cancel", 15.0f, j, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier3, false, (String) null, (Role) null, (Function0) it$iv9, 7, (Object) null), Dp.constructor-impl(10)), false, $composer3, 438, 16);
            long j2 = Color.Companion.getBlack-0d7_KjU();
            Modifier modifier4 = BackgroundKt.background-bw27NRU(Modifier.Companion, palette.get(0).unbox-impl(), RoundedCornerShapeKt.getCircleShape());
            $composer3.startReplaceGroup(-1746271574);
            boolean invalid$iv5 = ($dirty & 896) == 256;
            Object it$iv10 = $composer3.rememberedValue();
            if (invalid$iv5 || it$iv10 == Composer.Companion.getEmpty()) {
                Object value$iv9 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$5$1$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m257invoke();
                        return Unit.INSTANCE;
                    }

                    /* JADX WARN: Removed duplicated region for block: B:14:0x0048  */
                    /* renamed from: invoke, reason: collision with other method in class */
                    /*
                        Code decompiled incorrectly, please refer to instructions dump.
                        To view partially-correct add '--show-bad-code' argument
                    */
                    public final void m257invoke() {
                        /*
                            Method dump skipped, instructions count: 238
                            To view this dump add '--comments-level debug' option
                        */
                        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$SingleWorkoutEditor$5$1$2$1.m257invoke():void");
                    }
                };
                $composer3.updateRememberedValue(value$iv9);
                it$iv10 = value$iv9;
            }
            $composer3.endReplaceGroup();
            m118LabelT042LqI("Save", 16.0f, j2, PaddingKt.padding-VpY3zN4(ClickableKt.clickable-XHw0xAI$default(modifier4, false, (String) null, (Role) null, (Function0) it$iv10, 7, (Object) null), Dp.constructor-impl(24), Dp.constructor-impl(12)), false, $composer3, 438, 16);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer3.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer3.startReplaceGroup(1607882635);
            if (SingleWorkoutEditor$lambda$489(message$delegate).length() > 0) {
                m118LabelT042LqI(SingleWorkoutEditor$lambda$489(message$delegate), 14.0f, palette.get(1).unbox-impl(), null, false, $composer3, 48, 24);
            }
            $composer3.endReplaceGroup();
            Modifier modifier$iv$iv2 = PaddingKt.padding-VpY3zN4$default(ScrollKt.verticalScroll$default(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), ScrollKt.rememberScrollState(0, $composer3, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null), 0.0f, Dp.constructor-impl(16), 1, (Object) null);
            Arrangement.Vertical verticalArrangement$iv2 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(14));
            ComposerKt.sourceInformationMarkerStart($composer3, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Alignment.Horizontal horizontalAlignment$iv2 = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv3 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv2, horizontalAlignment$iv2, $composer3, ((48 >> 3) & 14) | ((48 >> 3) & 112));
            int $changed$iv$iv3 = (48 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap localMap$iv$iv3 = $composer3.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer3, modifier$iv$iv2);
            Function0 factory$iv$iv$iv7 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                factory$iv$iv$iv3 = factory$iv$iv$iv7;
                $composer3.createNode(factory$iv$iv$iv3);
            } else {
                factory$iv$iv$iv3 = factory$iv$iv$iv7;
                $composer3.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer3);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv3.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
                $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
                $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
            int i5 = ($changed$iv$iv$iv3 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer3, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
            int i6 = ((48 >> 6) & 112) | 6;
            String str = request.getDate().format(DateTimeFormatter.ofPattern("EEEE, MMM d", Locale.US));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            Locale locale = Locale.US;
            Intrinsics.checkNotNullExpressionValue(locale, "US");
            String upperCase = str.toUpperCase(locale);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
            m118LabelT042LqI(upperCase, 28.0f, Color.Companion.getWhite-0d7_KjU(), null, true, $composer3, 25008, 8);
            Modifier modifier$iv2 = PaddingKt.padding-3ABfNKs(BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ColorKt.Color(4280821804L), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(22))), Dp.constructor-impl(12));
            Arrangement.Vertical verticalArrangement$iv3 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(12));
            ComposerKt.sourceInformationMarkerStart($composer3, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Alignment.Horizontal horizontalAlignment$iv3 = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv4 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv3, horizontalAlignment$iv3, $composer3, ((48 >> 3) & 14) | ((48 >> 3) & 112));
            int $changed$iv$iv4 = (48 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer3, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv4 = ComposablesKt.getCurrentCompositeKeyHash($composer3, 0);
            CompositionLocalMap localMap$iv$iv4 = $composer3.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv4 = ComposedModifierKt.materializeModifier($composer3, modifier$iv2);
            Function0 factory$iv$iv$iv8 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv4 = (($changed$iv$iv4 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer3, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer3.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer3.startReusableNode();
            if ($composer3.getInserting()) {
                factory$iv$iv$iv4 = factory$iv$iv$iv8;
                $composer3.createNode(factory$iv$iv$iv4);
            } else {
                factory$iv$iv$iv4 = factory$iv$iv$iv8;
                $composer3.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv4 = Updater.constructor-impl($composer3);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, measurePolicy$iv4, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, localMap$iv$iv4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv4.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv4.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv4))) {
                $this$Layout_u24lambda_u240$iv$iv4.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv4));
                $this$Layout_u24lambda_u240$iv$iv4.apply(Integer.valueOf(compositeKeyHash$iv$iv4), block$iv$iv$iv4);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, materialized$iv$iv4, ComposeUiNode.Companion.getSetModifier());
            int i7 = ($changed$iv$iv$iv4 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer3, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope3 = ColumnScopeInstance.INSTANCE;
            int i8 = ((48 >> 6) & 112) | 6;
            List listListOf = CollectionsKt.listOf(new String[]{"‹", training.get(SingleWorkoutEditor$lambda$486(item$delegate).getType()), "›"});
            $composer3.startReplaceGroup(-1746271574);
            Object value$iv10 = $composer3.rememberedValue();
            if (value$iv10 == Composer.Companion.getEmpty()) {
                options = options2;
                value$iv10 = (Function1) new Function1<Integer, Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$5$2$1$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke(((Number) p1).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(int j3) {
                        options.put(Integer.valueOf(YearKt.SingleWorkoutEditor$lambda$486(item$delegate).getType()), YearKt.SingleWorkoutEditor$lambda$486(item$delegate));
                        int t = (((YearKt.SingleWorkoutEditor$lambda$486(item$delegate).getType() + j3) - 1) + YearKt.training.size()) % YearKt.training.size();
                        MutableState<WeekSession> mutableState = item$delegate;
                        WeekSession weekSession = (WeekSession) options.get(Integer.valueOf(t));
                        if (weekSession == null) {
                            weekSession = t == 4 ? new WeekSession(4, 0, null, 0.0d, null, false, null, null, 254, null) : new WeekSession(0, 0, null, 0.0d, null, false, null, null, 255, null).m108switch(t);
                        }
                        mutableState.setValue(weekSession);
                        message$delegate.setValue("");
                    }
                };
                $composer3.updateRememberedValue(value$iv10);
            } else {
                options = options2;
            }
            $composer3.endReplaceGroup();
            Choices(listListOf, 1, (Function1) value$iv10, $composer3, 432);
            if (SingleWorkoutEditor$lambda$486(item$delegate).getType() == 0) {
                $composer3.startReplaceGroup(-1089038070);
                m118LabelT042LqI("Rest day · Use the arrows to choose training", 13.0f, Color.Companion.getLightGray-0d7_KjU(), PaddingKt.padding-3ABfNKs(Modifier.Companion, Dp.constructor-impl(12)), false, $composer3, 3510, 16);
                $composer3.endReplaceGroup();
            } else {
                $composer3.startReplaceGroup(599677643);
                WeekSession weekSessionSingleWorkoutEditor$lambda$486 = SingleWorkoutEditor$lambda$486(item$delegate);
                $composer3.startReplaceGroup(5004770);
                Object value$iv11 = $composer3.rememberedValue();
                if (value$iv11 == Composer.Companion.getEmpty()) {
                    value$iv11 = (Function1) new Function1<WeekSession, Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$5$2$1$2$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((WeekSession) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(WeekSession it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            item$delegate.setValue(it);
                        }
                    };
                    $composer3.updateRememberedValue(value$iv11);
                }
                $composer3.endReplaceGroup();
                WorkoutBlocks(weekSessionSingleWorkoutEditor$lambda$486, (Function1) value$iv11, $composer3, 48);
                String note = SingleWorkoutEditor$lambda$486(item$delegate).getNote();
                $composer3.startReplaceGroup(5004770);
                Object value$iv12 = $composer3.rememberedValue();
                if (value$iv12 == Composer.Companion.getEmpty()) {
                    value$iv12 = (Function1) new Function1<String, Unit>() { // from class: explorer.YearKt$SingleWorkoutEditor$5$2$1$3$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                            invoke((String) p1);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(String it) {
                            Intrinsics.checkNotNullParameter(it, "it");
                            item$delegate.setValue(WeekSession.copy$default(YearKt.SingleWorkoutEditor$lambda$486(item$delegate), 0, 0, it, 0.0d, null, false, null, null, 251, null));
                        }
                    };
                    $composer3.updateRememberedValue(value$iv12);
                }
                $composer3.endReplaceGroup();
                GoalField("NOTES", note, (Function1) value$iv12, $composer3, 390);
                $composer3.endReplaceGroup();
            }
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer3.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer3.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.SingleWorkoutEditor.6
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i9) {
                    YearKt.SingleWorkoutEditor(request, function0, function1, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WeekSession SingleWorkoutEditor$lambda$486(MutableState<WeekSession> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (WeekSession) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String SingleWorkoutEditor$lambda$489(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final BreakDays pause(List<BreakDays> list, LocalDate day) {
        Object element$iv;
        ListIterator iterator$iv = list.listIterator(list.size());
        while (true) {
            if (iterator$iv.hasPrevious()) {
                element$iv = iterator$iv.previous();
                BreakDays it = (BreakDays) element$iv;
                if (it.covers(day)) {
                    break;
                }
            } else {
                element$iv = null;
                break;
            }
        }
        return (BreakDays) element$iv;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:60:0x0155  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.util.List<explorer.LogDay> history(java.time.LocalDate r26, java.util.Map<java.time.LocalDate, explorer.WeekSession> r27, java.util.List<explorer.BreakDays> r28, java.util.Map<java.lang.String, ?> r29, java.util.Map<java.time.YearMonth, ? extends java.util.Map<java.time.LocalDate, ? extends java.util.List<explorer.SessionRef>>> r30, java.util.Map<java.time.YearMonth, ? extends java.util.Map<java.time.LocalDate, explorer.DayRuns>> r31) {
        /*
            Method dump skipped, instructions count: 422
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.history(java.time.LocalDate, java.util.Map, java.util.List, java.util.Map, java.util.Map, java.util.Map):java.util.List");
    }

    private static final Consistency consistency(List<LogDay> list, LocalDate today) {
        int i;
        boolean planned;
        int $i$f$any;
        int total;
        Object answer$iv$iv$iv;
        LocalDate localDate = today;
        int now = 0;
        int best = 0;
        int total2 = 0;
        int comeback = 0;
        boolean returning = false;
        LocalDate current = localDate.minusDays(today.getDayOfWeek().getValue() - 1);
        List<LogDay> $this$groupBy$iv = list;
        Map destination$iv$iv = new LinkedHashMap();
        for (Object element$iv$iv : $this$groupBy$iv) {
            LogDay it = (LogDay) element$iv$iv;
            int now2 = now;
            int best2 = best;
            LocalDate localDateMinusDays = it.getDate().minusDays(it.getDate().getDayOfWeek().getValue() - 1);
            Object value$iv$iv$iv = destination$iv$iv.get(localDateMinusDays);
            if (value$iv$iv$iv == null) {
                answer$iv$iv$iv = new ArrayList();
                total = total2;
                destination$iv$iv.put(localDateMinusDays, answer$iv$iv$iv);
            } else {
                total = total2;
                answer$iv$iv$iv = value$iv$iv$iv;
            }
            List list$iv$iv = (List) answer$iv$iv$iv;
            list$iv$iv.add(element$iv$iv);
            total2 = total;
            now = now2;
            best = best2;
        }
        int now3 = now;
        Iterator it2 = destination$iv$iv.entrySet().iterator();
        while (it2.hasNext()) {
            Map.Entry entry = (Map.Entry) it2.next();
            LocalDate start = (LocalDate) entry.getKey();
            List<LogDay> days = (List) entry.getValue();
            if (start.compareTo((ChronoLocalDate) current) > 0) {
                break;
            }
            List $this$any$iv = days;
            if (!($this$any$iv instanceof Collection) || !$this$any$iv.isEmpty()) {
                Iterator it3 = $this$any$iv.iterator();
                while (true) {
                    if (!it3.hasNext()) {
                        planned = false;
                        break;
                    }
                    Object element$iv = it3.next();
                    LogDay it4 = (LogDay) element$iv;
                    if (it4.getWork().getType() != 0) {
                        planned = true;
                        break;
                    }
                }
            } else {
                planned = false;
            }
            List $this$filter$iv = days;
            Collection destination$iv$iv2 = new ArrayList();
            for (Object element$iv$iv2 : $this$filter$iv) {
                LogDay it5 = (LogDay) element$iv$iv2;
                Iterator it6 = it2;
                if (!Intrinsics.areEqual(it5.getResult(), "Protected")) {
                    destination$iv$iv2.add(element$iv$iv2);
                }
                it2 = it6;
            }
            Iterator it7 = it2;
            List available = (List) destination$iv$iv2;
            int active = 0;
            for (LogDay day : days) {
                List days2 = days;
                if (day.getDate().compareTo((ChronoLocalDate) localDate) > 0) {
                    break;
                }
                if (Intrinsics.areEqual(day.getResult(), "Protected")) {
                    returning = true;
                    comeback = 0;
                    days = days2;
                } else if (Intrinsics.areEqual(day.getResult(), "Done") || Intrinsics.areEqual(day.getResult(), "Bonus")) {
                    active++;
                    total2++;
                    int now4 = now3 + 1;
                    best = Math.max(best, now4);
                    if (returning) {
                        comeback++;
                        now3 = now4;
                        days = days2;
                    } else {
                        now3 = now4;
                        days = days2;
                    }
                } else {
                    days = days2;
                }
            }
            if (start.compareTo((ChronoLocalDate) current) < 0) {
                if (planned) {
                    List $this$any$iv2 = available;
                    if (!($this$any$iv2 instanceof Collection) || !$this$any$iv2.isEmpty()) {
                        Iterator it8 = $this$any$iv2.iterator();
                        while (true) {
                            if (!it8.hasNext()) {
                                $i$f$any = 0;
                                break;
                            }
                            Object element$iv2 = it8.next();
                            LogDay it9 = (LogDay) element$iv2;
                            if (Intrinsics.areEqual(it9.getResult(), "Missed")) {
                                $i$f$any = 1;
                                break;
                            }
                        }
                    } else {
                        $i$f$any = 0;
                    }
                } else {
                    $i$f$any = (available.size() < 5 || active >= 5) ? 0 : 1;
                }
                if ($i$f$any != 0) {
                    now3 = 0;
                    comeback = 0;
                    localDate = today;
                    it2 = it7;
                }
            }
            localDate = today;
            it2 = it7;
        }
        List<LogDay> $this$count$iv = list;
        if (($this$count$iv instanceof Collection) && $this$count$iv.isEmpty()) {
            i = 0;
        } else {
            int count$iv = 0;
            for (Object element$iv3 : $this$count$iv) {
                LogDay it10 = (LogDay) element$iv3;
                if (Intrinsics.areEqual(it10.getResult(), "Missed") && (count$iv = count$iv + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
            i = count$iv;
        }
        return new Consistency(now3, best, total2, i, comeback);
    }

    private static final long streakColor(int n) {
        List<Color> list;
        int i;
        long j;
        if (n >= 100) {
            j = 4283026175L;
        } else if (n >= 51) {
            j = 4291005183L;
        } else {
            if (n < 22) {
                if (n >= 8) {
                    list = palette;
                    i = 2;
                } else {
                    list = palette;
                    i = 0;
                }
                return list.get(i).unbox-impl();
            }
            j = 4294922834L;
        }
        return ColorKt.Color(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:109:0x039a  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void StreakChip(final int r42, final boolean r43, final kotlin.jvm.functions.Function0<kotlin.Unit> r44, androidx.compose.runtime.Composer r45, final int r46) {
        /*
            Method dump skipped, instructions count: 942
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.StreakChip(int, boolean, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:213:0x078d  */
    /* JADX WARN: Removed duplicated region for block: B:216:0x0799  */
    /* JADX WARN: Removed duplicated region for block: B:217:0x079f  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x0869  */
    /* JADX WARN: Removed duplicated region for block: B:229:0x087b  */
    /* JADX WARN: Removed duplicated region for block: B:232:0x08e3  */
    /* JADX WARN: Removed duplicated region for block: B:233:0x08f7  */
    /* JADX WARN: Removed duplicated region for block: B:236:0x091d  */
    /* JADX WARN: Removed duplicated region for block: B:240:0x0934  */
    /* JADX WARN: Removed duplicated region for block: B:241:0x093a  */
    /* JADX WARN: Removed duplicated region for block: B:244:0x0954  */
    /* JADX WARN: Removed duplicated region for block: B:245:0x0956  */
    /* JADX WARN: Removed duplicated region for block: B:256:0x0a73  */
    /* JADX WARN: Removed duplicated region for block: B:259:0x0a7f  */
    /* JADX WARN: Removed duplicated region for block: B:260:0x0a85  */
    /* JADX WARN: Removed duplicated region for block: B:263:0x0ab6  */
    /* JADX WARN: Removed duplicated region for block: B:267:0x0acc  */
    /* JADX WARN: Removed duplicated region for block: B:271:0x0b87  */
    /* JADX WARN: Removed duplicated region for block: B:275:0x0c66  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void Recovery(final java.time.LocalDate r98, final java.time.LocalDate r99, final boolean r100, final java.util.List<explorer.LogDay> r101, final explorer.Consistency r102, final java.util.List<explorer.BreakDays> r103, final kotlin.jvm.functions.Function1<? super java.util.List<explorer.BreakDays>, kotlin.Unit> r104, final kotlin.jvm.functions.Function0<kotlin.Unit> r105, androidx.compose.runtime.Composer r106, final int r107) throws java.lang.NumberFormatException {
        /*
            Method dump skipped, instructions count: 3251
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.Recovery(java.time.LocalDate, java.time.LocalDate, boolean, java.util.List, explorer.Consistency, java.util.List, kotlin.jvm.functions.Function1, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final LocalDate Recovery$lambda$522(MutableState<LocalDate> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (LocalDate) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int Recovery$lambda$525(MutableIntState $days$delegate) {
        IntState $this$getValue$iv = (IntState) $days$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int Recovery$lambda$528(MutableIntState $reason$delegate) {
        IntState $this$getValue$iv = (IntState) $reason$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean Recovery$lambda$531(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Recovery$lambda$532(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String Recovery$lambda$534(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean Recovery$lambda$537(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Recovery$lambda$538(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean Recovery$lambda$540(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Recovery$lambda$541(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean Recovery$lambda$546(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Recovery$lambda$547(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String Recovery$rate(List<LogDay> list) {
        int count$iv;
        List<LogDay> $this$count$iv = list;
        int count$iv2 = 0;
        if (($this$count$iv instanceof Collection) && $this$count$iv.isEmpty()) {
            count$iv = 0;
        } else {
            count$iv = 0;
            for (Object element$iv : $this$count$iv) {
                LogDay it = (LogDay) element$iv;
                if (Intrinsics.areEqual(it.getResult(), "Done") && (count$iv = count$iv + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        int done = count$iv;
        List<LogDay> $this$count$iv2 = list;
        if (!($this$count$iv2 instanceof Collection) || !$this$count$iv2.isEmpty()) {
            count$iv2 = 0;
            for (Object element$iv2 : $this$count$iv2) {
                LogDay it2 = (LogDay) element$iv2;
                if (Intrinsics.areEqual(it2.getResult(), "Missed") && (count$iv2 = count$iv2 + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        int n = count$iv2 + done;
        return n == 0 ? "—" : new StringBuilder().append(MathKt.roundToInt((done * 100.0f) / n)).append('%').toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int Recovery$lambda$568$lambda$563(MutableIntState $sectionY$delegate) {
        IntState $this$getValue$iv = (IntState) $sectionY$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0071  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final explorer.Program revise(explorer.Program r12, explorer.Program r13, java.time.LocalDate r14, java.util.List<explorer.BreakDays> r15) {
        /*
            java.time.LocalDate r0 = r13.getStart()
            java.time.LocalDate r1 = r12.getStart()
            boolean r0 = kotlin.jvm.internal.Intrinsics.areEqual(r0, r1)
            if (r0 == 0) goto Le3
            java.time.LocalDate r0 = r13.getStart()
            int r1 = r13.getMonths()
            long r1 = (long) r1
            java.time.LocalDate r0 = r0.plusMonths(r1)
            r1 = r14
            java.time.chrono.ChronoLocalDate r1 = (java.time.chrono.ChronoLocalDate) r1
            int r0 = r0.compareTo(r1)
            r1 = 1
            r2 = 0
            if (r0 <= 0) goto L28
            r0 = r1
            goto L29
        L28:
            r0 = r2
        L29:
            if (r0 == 0) goto Ld5
            java.util.Map r0 = r13.getDays()
            r3 = 0
            java.util.LinkedHashMap r4 = new java.util.LinkedHashMap
            r4.<init>()
            java.util.Set r5 = r0.entrySet()
            java.util.Iterator r5 = r5.iterator()
        L3d:
            boolean r6 = r5.hasNext()
            if (r6 == 0) goto L80
            java.lang.Object r6 = r5.next()
            java.util.Map$Entry r6 = (java.util.Map.Entry) r6
            java.lang.Object r7 = r6.getKey()
            java.lang.Number r7 = (java.lang.Number) r7
            int r7 = r7.intValue()
            r8 = 0
            java.time.LocalDate r9 = r12.getStart()
            long r10 = (long) r7
            java.time.LocalDate r9 = r9.plusDays(r10)
            r10 = r14
            java.time.chrono.ChronoLocalDate r10 = (java.time.chrono.ChronoLocalDate) r10
            int r10 = r9.compareTo(r10)
            if (r10 <= 0) goto L71
            kotlin.jvm.internal.Intrinsics.checkNotNull(r9)
            explorer.BreakDays r10 = pause(r15, r9)
            if (r10 != 0) goto L71
            r7 = r1
            goto L72
        L71:
            r7 = r2
        L72:
            if (r7 == 0) goto L3d
            java.lang.Object r7 = r6.getKey()
            java.lang.Object r8 = r6.getValue()
            r4.put(r7, r8)
            goto L3d
        L80:
            r0 = r4
            java.util.Map r0 = (java.util.Map) r0
            java.util.Map r0 = kotlin.collections.MapsKt.toMutableMap(r0)
            java.util.Map r1 = r12.getDays()
            java.util.Set r1 = r1.entrySet()
            java.util.Iterator r1 = r1.iterator()
        L93:
            boolean r2 = r1.hasNext()
            if (r2 == 0) goto Lc9
            java.lang.Object r2 = r1.next()
            java.util.Map$Entry r2 = (java.util.Map.Entry) r2
            java.lang.Object r3 = r2.getKey()
            java.lang.Number r3 = (java.lang.Number) r3
            int r3 = r3.intValue()
            java.lang.Object r2 = r2.getValue()
            explorer.WeekSession r2 = (explorer.WeekSession) r2
            java.time.LocalDate r4 = r12.getStart()
            long r5 = (long) r3
            java.time.LocalDate r4 = r4.plusDays(r5)
            r5 = r14
            java.time.chrono.ChronoLocalDate r5 = (java.time.chrono.ChronoLocalDate) r5
            int r4 = r4.compareTo(r5)
            if (r4 > 0) goto L93
            java.lang.Integer r4 = java.lang.Integer.valueOf(r3)
            r0.put(r4, r2)
            goto L93
        Lc9:
            r6 = 7
            r7 = 0
            r2 = 0
            r3 = 0
            r4 = 0
            r1 = r13
            r5 = r0
            explorer.Program r1 = explorer.Program.copy$default(r1, r2, r3, r4, r5, r6, r7)
            return r1
        Ld5:
            r0 = 0
            java.lang.IllegalArgumentException r0 = new java.lang.IllegalArgumentException
            java.lang.String r1 = "Extend beyond today."
            java.lang.String r1 = r1.toString()
            r0.<init>(r1)
            throw r0
        Le3:
            r0 = 0
            java.lang.IllegalArgumentException r0 = new java.lang.IllegalArgumentException
            java.lang.String r1 = "Keep the original Monday start."
            java.lang.String r1 = r1.toString()
            r0.<init>(r1)
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.revise(explorer.Program, explorer.Program, java.time.LocalDate, java.util.List):explorer.Program");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String comparison(Program old, Program next) {
        int count$iv;
        Iterable $this$count$iv = SetsKt.plus(old.getDays().keySet(), next.getDays().keySet());
        if (($this$count$iv instanceof Collection) && ((Collection) $this$count$iv).isEmpty()) {
            count$iv = 0;
        } else {
            count$iv = 0;
            for (Object element$iv : $this$count$iv) {
                int it = ((Number) element$iv).intValue();
                if ((!Intrinsics.areEqual(old.getDays().get(Integer.valueOf(it)), next.getDays().get(Integer.valueOf(it)))) && (count$iv = count$iv + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        int changed = count$iv;
        return "Ends " + old.getStart().plusDays(old.getLength() - 1) + " → " + next.getStart().plusDays(next.getLength() - 1) + " · " + changed + " dates changed. Through today locked. Review weeks before saving.";
    }

    public static final void saveRecovery(Context ctx, Intent intent) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(intent, "intent");
        String file = recoveryFile;
        recoveryFile = null;
        Uri uri = intent.getData();
        if (uri == null) {
            return;
        }
        Context app = ctx.getApplicationContext();
        BuildersKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), (CoroutineContext) null, (CoroutineStart) null, new C00691(app, uri, file, null), 3, (Object) null);
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$saveRecovery$1", f = "Year.kt", i = {}, l = {3462}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$saveRecovery$1, reason: invalid class name and case insensitive filesystem */
    static final class C00691 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ String $file;
        final /* synthetic */ Uri $uri;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C00691(Context context, Uri uri, String str, Continuation<? super C00691> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$uri = uri;
            this.$file = str;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C00691(this.$app, this.$uri, this.$file, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) throws FileNotFoundException {
            String msg;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    try {
                        OutputStream outputStreamOpenOutputStream = this.$app.getContentResolver().openOutputStream(this.$uri, "wt");
                        Intrinsics.checkNotNull(outputStreamOpenOutputStream);
                        OutputStream outputStream = outputStreamOpenOutputStream;
                        String str = this.$file;
                        try {
                            OutputStream it = outputStream;
                            Intrinsics.checkNotNull(str);
                            byte[] bytes = str.getBytes(Charsets.UTF_8);
                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                            it.write(bytes);
                            Unit unit = Unit.INSTANCE;
                            CloseableKt.closeFinally(outputStream, (Throwable) null);
                            msg = "Recovery file saved";
                        } finally {
                        }
                    } catch (Exception e) {
                        msg = "Export failed. Please try again.";
                    }
                    this.label = 1;
                    if (BuildersKt.withContext(Dispatchers.getMain(), new C00161(this.$app, msg, null), (Continuation) this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    break;
                case 1:
                    ResultKt.throwOnFailure($result);
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            return Unit.INSTANCE;
        }

        /* compiled from: Year.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.YearKt$saveRecovery$1$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.YearKt$saveRecovery$1$1, reason: invalid class name and collision with other inner class name */
        static final class C00161 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Context $app;
            final /* synthetic */ String $msg;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C00161(Context context, String str, Continuation<? super C00161> continuation) {
                super(2, continuation);
                this.$app = context;
                this.$msg = str;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C00161(this.$app, this.$msg, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                switch (this.label) {
                    case 0:
                        ResultKt.throwOnFailure(obj);
                        Toast.makeText(this.$app, this.$msg, 1).show();
                        return Unit.INSTANCE;
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String exportRecovery(Context ctx, Program plan, List<BreakDays> list, Map<String, ?> map, Map<YearMonth, ? extends Map<LocalDate, ? extends List<SessionRef>>> map2, Map<YearMonth, ? extends Map<LocalDate, DayRuns>> map3, List<RunAim> list2) throws IOException {
        Map schedule;
        boolean z;
        Iterator<Effort> it;
        Iterator<LogDay> it2;
        LogDay d;
        DayRuns dayRuns;
        String string;
        LocalDate today = LocalDate.now();
        StringWriter output = new StringWriter();
        JsonWriter w = new JsonWriter(output);
        w.beginObject().name("instructions").value("Ask about current readiness, restrictions and race date before revising. Do not assume recovery. Keep the same Monday start and all history through today. Skip protected dates. If the break is ongoing, ask for return date and have user end the break in app first. Include gradual recovery weeks and extend calendar months as needed, avoiding catch-up sessions. Return only a downloadable plan in the following format. Never include history or metadata in the output.");
        JsonWriter jsonWriterName = w.name("format");
        InputStream inputStreamOpen = ctx.getAssets().open("PlanPrompt.txt");
        Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "open(...)");
        Reader inputStreamReader = new InputStreamReader(inputStreamOpen, Charsets.UTF_8);
        BufferedReader it3 = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
        try {
            String text = TextStreamsKt.readText(it3);
            CloseableKt.closeFinally(it3, (Throwable) null);
            jsonWriterName.value(text);
            w.name("today").value(today.toString()).name("breaks").beginArray();
            for (BreakDays b : list) {
                if (b.getUntil() == null || b.getUntil().compareTo((ChronoLocalDate) plan.getStart()) >= 0) {
                    JsonWriter jsonWriterName2 = w.beginObject().name("start").value(b.getFrom().toString()).name("end");
                    LocalDate until = b.getUntil();
                    if (until == null || (string = until.toString()) == null) {
                        string = "ongoing";
                    }
                    jsonWriterName2.value(string).name("reason").value(b.getReason()).endObject();
                }
            }
            w.endArray().name("runningGoals").beginArray();
            for (RunAim g : list2) {
                if (!g.getSample() && g.getKind() != 2) {
                    w.value(g.getName() + " · " + g.getTitle() + " · " + g.show(g.getTarget()));
                }
            }
            w.endArray().name("days").beginArray();
            Iterable $this$associate$iv = RangesKt.until(0, plan.getLength());
            int capacity$iv = RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault($this$associate$iv, 10)), 16);
            Map destination$iv$iv = new LinkedHashMap(capacity$iv);
            IntIterator it4 = $this$associate$iv.iterator();
            while (it4.hasNext()) {
                int element$iv$iv = it4.nextInt();
                LocalDate localDatePlusDays = plan.getStart().plusDays(element$iv$iv);
                WeekSession weekSession = plan.getDays().get(Integer.valueOf(element$iv$iv));
                if (weekSession == null) {
                    weekSession = new WeekSession(0, 0, null, 0.0d, null, false, null, null, 255, null);
                }
                Pair pair = TuplesKt.to(localDatePlusDays, weekSession);
                destination$iv$iv.put(pair.getFirst(), pair.getSecond());
            }
            Map schedule2 = MapsKt.toMutableMap(destination$iv$iv);
            for (int it5 = 0; it5 < 42; it5++) {
                LocalDate d2 = today.minusDays(it5);
                if (!schedule2.containsKey(d2)) {
                    schedule2.put(d2, new WeekSession(0, 0, null, 0.0d, null, false, null, null, 255, null));
                }
            }
            Intrinsics.checkNotNull(today);
            Iterator<LogDay> it6 = history(today, schedule2, list, map, map2, map3).iterator();
            while (it6.hasNext()) {
                LogDay d3 = it6.next();
                JsonWriter jsonWriterName3 = w.beginObject().name("date").value(d3.getDate().toString()).name("status").value(d3.getResult()).name("strength");
                Map<LocalDate, ? extends List<SessionRef>> map4 = map2.get(YearMonth.from(d3.getDate()));
                Iterable iterableEmptyList = map4 != null ? (List) map4.get(d3.getDate()) : null;
                if (iterableEmptyList == null) {
                    iterableEmptyList = CollectionsKt.emptyList();
                }
                Iterable $this$any$iv = iterableEmptyList;
                if (($this$any$iv instanceof Collection) && ((Collection) $this$any$iv).isEmpty()) {
                    schedule = schedule2;
                    z = false;
                } else {
                    Iterator it7 = $this$any$iv.iterator();
                    while (true) {
                        if (!it7.hasNext()) {
                            schedule = schedule2;
                            z = false;
                            break;
                        }
                        Object element$iv = it7.next();
                        SessionRef it8 = (SessionRef) element$iv;
                        schedule = schedule2;
                        if (matchesWeek(9, it8.getType(), it8.getTitle())) {
                            z = true;
                            break;
                        }
                        schedule2 = schedule;
                    }
                }
                jsonWriterName3.value(z).name("runs").beginArray();
                Map<LocalDate, DayRuns> map5 = map3.get(YearMonth.from(d3.getDate()));
                List<Effort> efforts = (map5 == null || (dayRuns = map5.get(d3.getDate())) == null) ? null : dayRuns.getEfforts();
                if (efforts == null) {
                    efforts = CollectionsKt.emptyList();
                }
                Iterator<Effort> it9 = efforts.iterator();
                while (it9.hasNext()) {
                    Effort e = it9.next();
                    w.beginObject();
                    Double dValid = valid(e.getMeters());
                    if (dValid != null) {
                        w.name("km").value(dValid.doubleValue() / 1000);
                    }
                    Double dValid2 = valid(e.getSeconds());
                    if (dValid2 != null) {
                        double it10 = dValid2.doubleValue();
                        w.name("seconds").value(it10);
                        Double dValid3 = valid(e.getMeters());
                        if (dValid3 != null) {
                            double m = dValid3.doubleValue();
                            it = it9;
                            it2 = it6;
                            d = d3;
                            w.name("secondsPerKm").value((1000 * it10) / m);
                        } else {
                            it = it9;
                            it2 = it6;
                            d = d3;
                        }
                    } else {
                        it = it9;
                        it2 = it6;
                        d = d3;
                    }
                    Double dValid4 = valid(e.getHr());
                    if (dValid4 != null) {
                        w.name("avgBpm").value(dValid4.doubleValue());
                    }
                    w.endObject();
                    it9 = it;
                    it6 = it2;
                    d3 = d;
                }
                w.endArray().endObject();
                schedule2 = schedule;
            }
            w.endArray().endObject().close();
            StringBuilder sb = new StringBuilder();
            String string2 = output.toString();
            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
            return sb.append(StringsKt.dropLast(string2, 1)).append(",\"plan\":").append(plan.json()).append('}').toString();
        } finally {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0170  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x03a8  */
    /* renamed from: StreakNumbers-RPmYEkk, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m123StreakNumbersRPmYEkk(final java.util.List<kotlin.Pair<java.lang.String, java.lang.String>> r82, final long r83, androidx.compose.runtime.Composer r85, final int r86) {
        /*
            Method dump skipped, instructions count: 956
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.m123StreakNumbersRPmYEkk(java.util.List, long, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void TrainingSummary(final Consistency stats, final Modifier modifier, final Function0<Unit> function0, Composer $composer, final int $changed) {
        Composer $composer2 = $composer.startRestartGroup(1943709973);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(stats) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(modifier) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer2.changedInstance(function0) ? 256 : 128;
        }
        if (($dirty & 147) == 146 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1943709973, $dirty, -1, "explorer.TrainingSummary (Year.kt:3509)");
            }
            long tint = streakColor(stats.getNow());
            Modifier modifier2 = BackgroundKt.background-bw27NRU(SizeKt.fillMaxWidth$default(modifier, 0.0f, 1, (Object) null), surface, RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(19)));
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv = ($dirty & 896) == 256;
            Object it$iv = $composer2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$TrainingSummary$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m260invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m260invoke() {
                        function0.invoke();
                    }
                };
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            $composer2.endReplaceGroup();
            Modifier modifier$iv = PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier2, false, (String) null, (Role) null, (Function0) it$iv, 7, (Object) null), Dp.constructor-impl(14));
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(10));
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer2, ((48 >> 3) & 14) | ((48 >> 3) & 112));
            int $changed$iv$iv = (48 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv);
            Function0 factory$iv$iv$iv = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i2 = ((48 >> 6) & 112) | 6;
            Modifier modifier$iv2 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getSpaceBetween();
            ComposerKt.sourceInformationMarkerStart($composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getTop();
            MeasurePolicy measurePolicy$iv2 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer2, ((54 >> 3) & 14) | ((54 >> 3) & 112));
            int $changed$iv$iv2 = (54 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv2 = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer2, modifier$iv2);
            Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                $composer2.createNode(factory$iv$iv$iv2);
            } else {
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
                $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
                $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i4 = ((54 >> 6) & 112) | 6;
            m118LabelT042LqI("DAILY STREAKS", 18.0f, tint, null, true, $composer2, 24630, 8);
            m118LabelT042LqI("All time  ›", 13.0f, Color.Companion.getLightGray-0d7_KjU(), null, false, $composer2, 438, 24);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            m123StreakNumbersRPmYEkk(CollectionsKt.listOf(new Pair[]{TuplesKt.to("Current", String.valueOf(stats.getNow())), TuplesKt.to("Longest", String.valueOf(stats.getBest())), TuplesKt.to("Comeback", String.valueOf(stats.getComeback()))}), Color.Companion.getWhite-0d7_KjU(), $composer2, 48);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.TrainingSummary.3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i5) {
                    YearKt.TrainingSummary(stats, modifier, function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void MotionSection(final int order, Modifier modifier, final Function3<? super ColumnScope, ? super Composer, ? super Integer, Unit> function3, Composer $composer, final int $changed, final int i) {
        Modifier modifier2;
        Function0 factory$iv$iv$iv;
        Modifier modifier3;
        Composer $composer2 = $composer.startRestartGroup(-473365221);
        int $dirty = $changed;
        if ((i & 1) != 0) {
            $dirty |= 6;
        } else if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(order) ? 4 : 2;
        }
        int i2 = i & 2;
        if (i2 != 0) {
            $dirty |= 48;
            modifier2 = modifier;
        } else if (($changed & 48) == 0) {
            modifier2 = modifier;
            $dirty |= $composer2.changed(modifier2) ? 32 : 16;
        } else {
            modifier2 = modifier;
        }
        if ((i & 4) != 0) {
            $dirty |= 384;
        } else if (($changed & 384) == 0) {
            $dirty |= $composer2.changedInstance(function3) ? 256 : 128;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 147) == 146 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
            modifier3 = modifier2;
        } else {
            Modifier modifier4 = i2 != 0 ? (Modifier) Modifier.Companion : modifier2;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-473365221, $dirty2, -1, "explorer.MotionSection (Year.kt:3521)");
            }
            $composer2.startReplaceGroup(1849434622);
            Object it$iv = $composer2.rememberedValue();
            if (it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            final Animatable rise = (Animatable) it$iv;
            $composer2.endReplaceGroup();
            Unit unit = Unit.INSTANCE;
            $composer2.startReplaceGroup(-1633490746);
            boolean invalid$iv = (($dirty2 & 14) == 4) | $composer2.changedInstance(rise);
            Object it$iv2 = $composer2.rememberedValue();
            if (invalid$iv || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = (Function2) new YearKt$MotionSection$1$1(order, rise, null);
                $composer2.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            $composer2.endReplaceGroup();
            EffectsKt.LaunchedEffect(unit, (Function2) it$iv2, $composer2, 6);
            Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv2 = $composer2.changedInstance(rise);
            Object it$iv3 = $composer2.rememberedValue();
            if (invalid$iv2 || it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv3 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$MotionSection$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((GraphicsLayerScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        $this$graphicsLayer.setTranslationY((1 - ((Number) rise.getValue()).floatValue()) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(65)));
                        $this$graphicsLayer.setAlpha(RangesKt.coerceIn(((Number) rise.getValue()).floatValue(), 0.0f, 1.0f));
                        $this$graphicsLayer.setScaleX((((Number) rise.getValue()).floatValue() * 0.07f) + 0.93f);
                        $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
                    }
                };
                $composer2.updateRememberedValue(value$iv3);
                it$iv3 = value$iv3;
            }
            $composer2.endReplaceGroup();
            Modifier modifier$iv = PaddingKt.padding-3ABfNKs(BackgroundKt.background-bw27NRU(GraphicsLayerModifierKt.graphicsLayer(modifierFillMaxWidth$default, (Function1) it$iv3).then(modifier4), ColorKt.Color(4279308564L), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(24))), Dp.constructor-impl(16));
            Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(13));
            int $changed$iv = (($dirty2 << 3) & 7168) | 48;
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer2, (($changed$iv >> 3) & 14) | (($changed$iv >> 3) & 112));
            int $changed$iv$iv = ($changed$iv << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier modifier5 = modifier4;
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv);
            Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            function3.invoke(ColumnScopeInstance.INSTANCE, $composer2, Integer.valueOf((($changed$iv >> 6) & 112) | 6));
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            modifier3 = modifier5;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final Modifier modifier6 = modifier3;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.MotionSection.3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i4) {
                    YearKt.MotionSection(order, modifier6, function3, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1), i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:135:0x050e  */
    /* JADX WARN: Removed duplicated region for block: B:136:0x0510  */
    /* JADX WARN: Removed duplicated region for block: B:147:0x05bf  */
    /* JADX WARN: Removed duplicated region for block: B:148:0x05c2  */
    /* JADX WARN: Removed duplicated region for block: B:151:0x0612  */
    /* JADX WARN: Removed duplicated region for block: B:159:0x06d4  */
    /* renamed from: FireHero-XO-JAsU, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m112FireHeroXOJAsU(final explorer.Consistency r80, final explorer.BreakDays r81, final long r82, androidx.compose.runtime.Composer r84, final int r85) {
        /*
            Method dump skipped, instructions count: 1780
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.m112FireHeroXOJAsU(explorer.Consistency, explorer.BreakDays, long, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:133:0x04b1  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x0176  */
    /* renamed from: RecordedSummary-RPmYEkk, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m121RecordedSummaryRPmYEkk(final java.util.List<explorer.SessionRef> r93, final long r94, androidx.compose.runtime.Composer r96, final int r97) {
        /*
            Method dump skipped, instructions count: 1903
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.m121RecordedSummaryRPmYEkk(java.util.List, long, androidx.compose.runtime.Composer, int):void");
    }

    private static final List<Run> RecordedSummary_RPmYEkk$lambda$604(MutableState<List<Run>> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (List) $this$getValue$iv.getValue();
    }

    public static final void racePhotoResult(int result, Intent intent) {
        Function1 callback = pickedRacePhoto;
        Uri data = null;
        pickedRacePhoto = null;
        if (callback != null) {
            if (result == -1 && intent != null) {
                data = intent.getData();
            }
            callback.invoke(data);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Bitmap raceBitmap(File file, int limit) {
        Object obj;
        float f;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(file.getPath(), options);
        if (!(options.outWidth > 0 && options.outHeight > 0)) {
            throw new IllegalStateException("Check failed.");
        }
        options.inJustDecodeBounds = false;
        options.inSampleSize = 1;
        while (Math.max(options.outWidth, options.outHeight) / options.inSampleSize > limit) {
            options.inSampleSize *= 2;
        }
        Bitmap bitmap = BitmapFactory.decodeFile(file.getPath(), options);
        if (bitmap == null) {
            throw new IllegalStateException("Image".toString());
        }
        try {
            Result.Companion companion = Result.Companion;
            obj = Result.constructor-impl(Integer.valueOf(new ExifInterface(file.getPath()).getAttributeInt("Orientation", 1)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.Companion;
            obj = Result.constructor-impl(ResultKt.createFailure(th));
        }
        if (Result.isFailure-impl(obj)) {
            obj = 1;
        }
        int orientation = ((Number) obj).intValue();
        switch (orientation) {
            case 3:
                f = 180.0f;
                break;
            case 6:
                f = 90.0f;
                break;
            case 8:
                f = 270.0f;
                break;
            default:
                f = 0.0f;
                break;
        }
        float angle = f;
        if (angle == 0.0f) {
            return bitmap;
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        Matrix $this$raceBitmap_u24lambda_u24616 = new Matrix();
        $this$raceBitmap_u24lambda_u24616.postRotate(angle);
        Unit unit = Unit.INSTANCE;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, 0, 0, width, height, $this$raceBitmap_u24lambda_u24616, true);
        Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "createBitmap(...)");
        return bitmapCreateBitmap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String saveImage(File file, Bitmap b) {
        OutputStream fileOutputStream = new FileOutputStream(file);
        BufferedOutputStream bufferedOutputStream = fileOutputStream instanceof BufferedOutputStream ? (BufferedOutputStream) fileOutputStream : new BufferedOutputStream(fileOutputStream, 8192);
        try {
            BufferedOutputStream it = bufferedOutputStream;
            if (!b.compress(Bitmap.CompressFormat.JPEG, 94, it)) {
                throw new IllegalStateException("Check failed.");
            }
            Unit unit = Unit.INSTANCE;
            CloseableKt.closeFinally(bufferedOutputStream, (Throwable) null);
            String name = file.getName();
            Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
            return name;
        } finally {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceImage(final RaceBook book, final String key, final Modifier modifier, boolean fit, int limit, Composer $composer, final int $changed, final int i) {
        boolean z;
        int limit2;
        final boolean fit2;
        Composer $composer2 = $composer.startRestartGroup(-1925520821);
        int $dirty = $changed;
        if ((i & 1) != 0) {
            $dirty |= 6;
        } else if (($changed & 6) == 0) {
            $dirty |= $composer2.changedInstance(book) ? 4 : 2;
        }
        if ((i & 2) != 0) {
            $dirty |= 48;
        } else if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(key) ? 32 : 16;
        }
        if ((i & 4) != 0) {
            $dirty |= 384;
        } else if (($changed & 384) == 0) {
            $dirty |= $composer2.changed(modifier) ? 256 : 128;
        }
        int i2 = i & 8;
        if (i2 != 0) {
            $dirty |= 3072;
            z = fit;
        } else if (($changed & 3072) == 0) {
            z = fit;
            $dirty |= $composer2.changed(z) ? 2048 : 1024;
        } else {
            z = fit;
        }
        int i3 = i & 16;
        if (i3 != 0) {
            $dirty |= 24576;
            limit2 = limit;
        } else if (($changed & 24576) == 0) {
            limit2 = limit;
            $dirty |= $composer2.changed(limit2) ? 16384 : 8192;
        } else {
            limit2 = limit;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 9363) == 9362 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
            fit2 = z;
        } else {
            fit2 = i2 != 0 ? false : z;
            if (i3 != 0) {
                limit2 = 960;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1925520821, $dirty2, -1, "explorer.RaceImage (Year.kt:3710)");
            }
            $composer2.startReplaceGroup(-1633490746);
            boolean invalid$iv = (($dirty2 & 112) == 32) | (($dirty2 & 7168) == 2048);
            Object it$iv = $composer2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            final MutableState image$delegate = (MutableState) it$iv;
            $composer2.endReplaceGroup();
            Boolean boolValueOf = Boolean.valueOf(fit2);
            $composer2.startReplaceGroup(-1224400529);
            boolean invalid$iv2 = $composer2.changed(image$delegate) | (($dirty2 & 112) == 32) | $composer2.changedInstance(book) | ((57344 & $dirty2) == 16384);
            Object value$iv2 = $composer2.rememberedValue();
            if (invalid$iv2 || value$iv2 == Composer.Companion.getEmpty()) {
                value$iv2 = new YearKt$RaceImage$1$1(key, book, limit2, image$delegate, null);
                $composer2.updateRememberedValue(value$iv2);
            }
            $composer2.endReplaceGroup();
            EffectsKt.LaunchedEffect(key, boolValueOf, (Function2) value$iv2, $composer2, (($dirty2 >> 3) & 14) | (($dirty2 >> 6) & 112));
            $composer2.startReplaceGroup(1849434622);
            Object it$iv2 = $composer2.rememberedValue();
            if (it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv3 = new Paint(3);
                $composer2.updateRememberedValue(value$iv3);
                it$iv2 = value$iv3;
            }
            final Paint paint = (Paint) it$iv2;
            $composer2.endReplaceGroup();
            Modifier modifierClipToBounds = ClipKt.clipToBounds(modifier);
            $composer2.startReplaceGroup(-1746271574);
            boolean invalid$iv3 = $composer2.changed(image$delegate) | (($dirty2 & 7168) == 2048) | $composer2.changedInstance(paint);
            Object it$iv3 = $composer2.rememberedValue();
            if (invalid$iv3 || it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv4 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$RaceImage$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        Bitmap b = YearKt.RaceImage$lambda$619(image$delegate);
                        if (b != null) {
                            boolean z2 = fit2;
                            Paint paint2 = paint;
                            long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                            float x = Float.intBitsToFloat(bits$iv$iv$iv) / b.getWidth();
                            long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv2 = (int) (arg0$iv2 & 4294967295L);
                            float y = Float.intBitsToFloat(bits$iv$iv$iv2) / b.getHeight();
                            float scale = z2 ? Math.min(x, y) : Math.max(x, y);
                            float f = 2;
                            float w = (b.getWidth() * scale) / f;
                            float h = (b.getHeight() * scale) / f;
                            Canvas nativeCanvas = AndroidCanvas_androidKt.getNativeCanvas($this$Canvas.getDrawContext().getCanvas());
                            long arg0$iv3 = $this$Canvas.getCenter-F1C5BW0();
                            int bits$iv$iv$iv3 = (int) (arg0$iv3 >> 32);
                            float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv3) - w;
                            long arg0$iv4 = $this$Canvas.getCenter-F1C5BW0();
                            int bits$iv$iv$iv4 = (int) (arg0$iv4 & 4294967295L);
                            float fIntBitsToFloat2 = Float.intBitsToFloat(bits$iv$iv$iv4) - h;
                            long arg0$iv5 = $this$Canvas.getCenter-F1C5BW0();
                            int bits$iv$iv$iv5 = (int) (arg0$iv5 >> 32);
                            float fIntBitsToFloat3 = Float.intBitsToFloat(bits$iv$iv$iv5) + w;
                            long arg0$iv6 = $this$Canvas.getCenter-F1C5BW0();
                            int bits$iv$iv$iv6 = (int) (arg0$iv6 & 4294967295L);
                            nativeCanvas.drawBitmap(b, (Rect) null, new RectF(fIntBitsToFloat, fIntBitsToFloat2, fIntBitsToFloat3, Float.intBitsToFloat(bits$iv$iv$iv6) + h), paint2);
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv4);
                it$iv3 = value$iv4;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifierClipToBounds, (Function1) it$iv3, $composer2, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final boolean z2 = fit2;
            final int i4 = limit2;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.RaceImage.3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i5) {
                    YearKt.RaceImage(book, key, modifier, z2, i4, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1), i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Bitmap RaceImage$lambda$619(MutableState<Bitmap> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Bitmap) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Bitmap racePoster(RaceBook raceBook, Finish finish, int i) {
        Object obj;
        int i2;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(720, 900, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint(3);
        RectF rectF = new RectF(0.0f, 0.0f, 720.0f, 900.0f);
        paint.setShader(new RadialGradient(360.0f, 245.0f, 685.0f, new int[]{i, i, -1117697, -3419681}, new float[]{0.0f, 0.26f, 0.81f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, 91.0f, 91.0f, paint);
        paint.setShader(null);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(4.0f);
        paint.setColor(-1711276033);
        canvas.drawRoundRect(rectF, 91.0f, 91.0f, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setTypeface(Typeface.create("sans-serif-condensed", 1));
        Paint.Align align = Paint.Align.CENTER;
        racePoster$line$default(paint, canvas, finish.getDay(), 42.0f, 70.0f, 32.0f, Paint.Align.LEFT, 0, 128, null);
        racePoster$line$default(paint, canvas, kmText(finish.getKm()) + " KM", 678.0f, 70.0f, 32.0f, Paint.Align.RIGHT, 0, 128, null);
        try {
            Result.Companion companion = Result.Companion;
            obj = Result.constructor-impl(raceBitmap(new File(raceBook.getDir(), finish.getBib()), 900));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.Companion;
            obj = Result.constructor-impl(ResultKt.createFailure(th));
        }
        Object obj2 = obj;
        if (Result.isFailure-impl(obj2)) {
            obj2 = null;
        }
        Bitmap bitmap = (Bitmap) obj2;
        if (bitmap != null) {
            float fMin = Math.min(712.0f / bitmap.getWidth(), 478.0f / bitmap.getHeight());
            float width = bitmap.getWidth() * fMin;
            float height = bitmap.getHeight() * fMin;
            float f = 2;
            RectF rectF2 = new RectF(360.0f - (width / f), 326.0f - (height / f), (width / f) + 360.0f, (height / f) + 326.0f);
            int iSaveLayer = canvas.saveLayer(rectF2, null, 31);
            canvas.drawBitmap(bitmap, (Rect) null, rectF2, paint);
            Paint paint2 = new Paint(3);
            paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
            float[] fArr = {0.0f, 0.05f, 0.19f, 0.81f, 0.95f, 1.0f};
            int[] iArr = {0, 1124073471, -1, -1, 1124073471, 0};
            Iterator it = CollectionsKt.listOf(new Boolean[]{true, false}).iterator();
            while (it.hasNext()) {
                boolean zBooleanValue = ((Boolean) it.next()).booleanValue();
                paint2.setShader(new LinearGradient(rectF2.left, rectF2.top, zBooleanValue ? rectF2.right : rectF2.left, zBooleanValue ? rectF2.top : rectF2.bottom, iArr, fArr, Shader.TileMode.CLAMP));
                canvas.drawRect(rectF2, paint2);
            }
            canvas.restoreToCount(iSaveLayer);
            i2 = 0;
        } else {
            i2 = 0;
            racePoster$line$default(paint, canvas, "FINISHER", 360.0f, 390.0f, 88.0f, align, 0, 128, null);
        }
        int i3 = -30;
        while (i3 < 31) {
            float f2 = (i3 * 10.0f) + 360.0f;
            paint.setColor(i3 == 0 ? -15394509 : 1430473576);
            canvas.drawRect(f2 - 1.5f, 581.0f, f2 + 1.5f, i3 == 0 ? 623.0f : i3 % 5 == 0 ? 603.0f : 592.0f, paint);
            i3++;
        }
        racePoster$line(paint, canvas, finish.getName(), 360.0f, 707.0f, 59.0f, align, -15394509);
        paint.setTypeface(Typeface.create("sans-serif", i2));
        racePoster$line(paint, canvas, clock(Double.valueOf(finish.getSeconds())), 360.0f, 790.0f, 53.0f, align, -15394509);
        canvas.drawRoundRect(new RectF(329.0f, 852.0f, 391.0f, 859.0f), 4.0f, 4.0f, paint);
        Intrinsics.checkNotNull(bitmapCreateBitmap);
        return bitmapCreateBitmap;
    }

    static /* synthetic */ void racePoster$line$default(Paint paint, Canvas canvas, String str, float f, float f2, float f3, Paint.Align align, int i, int i2, Object obj) {
        racePoster$line(paint, canvas, str, f, f2, f3, align, (i2 & 128) != 0 ? -1 : i);
    }

    private static final void racePoster$line(Paint p, Canvas c, String s, float x, float y, float sz, Paint.Align align, int color) {
        p.setColor(color);
        p.setTextSize(sz);
        p.setTextAlign(align);
        String text = TextUtils.ellipsize(s, new TextPaint(p), 626.0f, TextUtils.TruncateAt.END).toString();
        c.drawText(text, x, y, p);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float glassEase(float value) {
        float x = RangesKt.coerceIn(value, 0.0f, 1.0f);
        return x * x * (3 - (2 * x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:116:0x043c  */
    /* JADX WARN: Removed duplicated region for block: B:117:0x0453  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0472  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x0474  */
    /* JADX WARN: Removed duplicated region for block: B:136:0x04f0  */
    /* JADX WARN: Removed duplicated region for block: B:139:0x056a  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0576  */
    /* JADX WARN: Removed duplicated region for block: B:143:0x057c  */
    /* JADX WARN: Removed duplicated region for block: B:146:0x05af  */
    /* JADX WARN: Removed duplicated region for block: B:150:0x05c5  */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0644  */
    /* JADX WARN: Removed duplicated region for block: B:158:0x0650 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:162:0x06a6  */
    /* JADX WARN: Removed duplicated region for block: B:166:0x06ed  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x0788  */
    /* JADX WARN: Removed duplicated region for block: B:174:0x07a3  */
    /* JADX WARN: Removed duplicated region for block: B:177:0x08c6  */
    /* JADX WARN: Removed duplicated region for block: B:180:0x08d2  */
    /* JADX WARN: Removed duplicated region for block: B:181:0x08d8  */
    /* JADX WARN: Removed duplicated region for block: B:192:0x09c9  */
    /* JADX WARN: Removed duplicated region for block: B:193:0x09d9  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x0ac6  */
    /* JADX WARN: Removed duplicated region for block: B:199:0x0ad2  */
    /* JADX WARN: Removed duplicated region for block: B:200:0x0ad6  */
    /* JADX WARN: Removed duplicated region for block: B:203:0x0b05  */
    /* JADX WARN: Removed duplicated region for block: B:207:0x0b1b  */
    /* JADX WARN: Removed duplicated region for block: B:212:0x0b8d  */
    /* JADX WARN: Removed duplicated region for block: B:306:0x1063  */
    /* renamed from: RaceShelf-uFdPcIQ, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void m120RaceShelfuFdPcIQ(final explorer.RaceBook r118, final float r119, final boolean r120, final kotlin.jvm.functions.Function0<java.lang.Float> r121, androidx.compose.runtime.Composer r122, final int r123) {
        /*
            Method dump skipped, instructions count: 4226
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.m120RaceShelfuFdPcIQ(explorer.RaceBook, float, boolean, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RaceShelf_uFdPcIQ$matches(int last, Finish f, int y) {
        return y == last || StringsKt.startsWith$default(f.getDay(), new StringBuilder().append(y).append('-').toString(), false, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float RaceShelf_uFdPcIQ$lambda$631(MutableFloatState $direction$delegate) {
        FloatState $this$getValue$iv = (FloatState) $direction$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Integer RaceShelf_uFdPcIQ$lambda$634(MutableState<Integer> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Integer) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r11v14 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v3, types: [boolean, int] */
    public static final void RaceReel(final RaceBook book, final List<Finish> list, final Function0<Float> function0, final Animatable<Float, ?> animatable, final boolean changing, final Map<Finish, RaceGlass> map, Composer $composer, final int $changed) {
        int $dirty;
        float stride;
        float w;
        YearKt$RaceReel$1$1 value$iv;
        Animatable shimmer;
        View view;
        int focus;
        int end;
        RaceLens lens;
        ?? r11;
        Animatable shimmer2;
        float stride2;
        View view2;
        Integer num;
        int[] colors;
        MutableState job$delegate;
        float w2;
        View view3;
        Boolean bool;
        float reach;
        CoroutineScope scope;
        Composer $composer2;
        final float w3;
        float reach2;
        final View view4;
        float stride3;
        Composer $composer3;
        Lazy addFace;
        int end2;
        Continuation continuation;
        MutableState screen$delegate;
        MutableState job$delegate2;
        View view5;
        int end3;
        CoroutineScope scope2;
        float stride4;
        int $dirty2;
        float w4;
        float stride5;
        float reach3;
        int focus2;
        Object[] objArr;
        Modifier modifier;
        int end4;
        Lazy addFace2;
        Modifier modifier2;
        Composer $composer4;
        Composer $composer5;
        Composer $composer6 = $composer.startRestartGroup(851537677);
        int $dirty3 = $changed;
        if (($changed & 6) == 0) {
            $dirty3 |= $composer6.changedInstance(book) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty3 |= $composer6.changedInstance(list) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty3 |= $composer6.changedInstance(function0) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty3 |= ($changed & 4096) == 0 ? $composer6.changed(animatable) : $composer6.changedInstance(animatable) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty3 |= $composer6.changed(changing) ? 16384 : 8192;
        }
        if ((196608 & $changed) == 0) {
            $dirty3 |= $composer6.changedInstance(map) ? 131072 : 65536;
        }
        int $dirty4 = $dirty3;
        if ((74899 & $dirty4) == 74898 && $composer6.getSkipping()) {
            $composer6.skipToGroupEnd();
            $composer5 = $composer6;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(851537677, $dirty4, -1, "explorer.RaceReel (Year.kt:4025)");
            }
            CompositionLocal this_$iv = AndroidCompositionLocals_androidKt.getLocalView();
            ComposerKt.sourceInformationMarkerStart($composer6, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer6.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer6);
            View view6 = (View) objConsume;
            ComposerKt.sourceInformationMarkerStart($composer6, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart($composer6, -954203484, "CC(remember):Effects.kt#9igjgp");
            Object it$iv$iv = $composer6.rememberedValue();
            if (it$iv$iv == Composer.Companion.getEmpty()) {
                Object value$iv$iv = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, $composer6);
                $composer6.updateRememberedValue(value$iv$iv);
                it$iv$iv = value$iv$iv;
            }
            CoroutineScope scope3 = (CoroutineScope) it$iv$iv;
            ComposerKt.sourceInformationMarkerEnd($composer6);
            ComposerKt.sourceInformationMarkerEnd($composer6);
            $composer6.startReplaceGroup(1849434622);
            Object it$iv = $composer6.rememberedValue();
            if (it$iv == Composer.Companion.getEmpty()) {
                MutableState mutableStateMutableStateOf$default = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer6.updateRememberedValue(mutableStateMutableStateOf$default);
                it$iv = mutableStateMutableStateOf$default;
            }
            MutableState job$delegate3 = (MutableState) it$iv;
            $composer6.endReplaceGroup();
            $composer6.startReplaceGroup(1849434622);
            Object it$iv2 = $composer6.rememberedValue();
            if (it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = PrimitiveSnapshotStateKt.mutableFloatStateOf(0.0f);
                $composer6.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            final MutableFloatState pos$delegate = (MutableFloatState) it$iv2;
            $composer6.endReplaceGroup();
            $composer6.startReplaceGroup(1849434622);
            Object it$iv3 = $composer6.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv3 = PrimitiveSnapshotStateKt.mutableFloatStateOf(0.0f);
                $composer6.updateRememberedValue(value$iv3);
                it$iv3 = value$iv3;
            }
            final MutableFloatState speed$delegate = (MutableFloatState) it$iv3;
            $composer6.endReplaceGroup();
            $composer6.startReplaceGroup(1849434622);
            Object it$iv4 = $composer6.rememberedValue();
            if (it$iv4 == Composer.Companion.getEmpty()) {
                $dirty = $dirty4;
                Object value$iv4 = SnapshotStateKt.mutableStateOf$default(androidx.compose.ui.geometry.Rect.Companion.getZero(), (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer6.updateRememberedValue(value$iv4);
                it$iv4 = value$iv4;
            } else {
                $dirty = $dirty4;
            }
            final MutableState screen$delegate2 = (MutableState) it$iv4;
            $composer6.endReplaceGroup();
            androidx.compose.ui.geometry.Rect this_$iv2 = RaceReel$lambda$666(screen$delegate2);
            float right = (this_$iv2.getRight() - this_$iv2.getLeft()) * 0.56f;
            androidx.compose.ui.geometry.Rect this_$iv3 = RaceReel$lambda$666(screen$delegate2);
            float w5 = Math.min(right, (this_$iv3.getBottom() - this_$iv3.getTop()) * 0.59f);
            float stride6 = Math.max(1.0f, RACE_CARD_STRIDE * w5);
            int end5 = CollectionsKt.getLastIndex(list);
            int focus3 = RangesKt.coerceIn(MathKt.roundToInt(RaceReel$lambda$660(pos$delegate)), 0, end5);
            $composer6.startReplaceGroup(1849434622);
            Object it$iv5 = $composer6.rememberedValue();
            if (it$iv5 == Composer.Companion.getEmpty()) {
                Object value$iv5 = new RaceLens();
                $composer6.updateRememberedValue(value$iv5);
                it$iv5 = value$iv5;
            }
            RaceLens lens2 = (RaceLens) it$iv5;
            $composer6.endReplaceGroup();
            $composer6.startReplaceGroup(1849434622);
            Object value$iv6 = $composer6.rememberedValue();
            if (value$iv6 == Composer.Companion.getEmpty()) {
                SnapshotStateMap $this$RaceReel_u24lambda_u24672_u24lambda_u24671 = SnapshotStateKt.mutableStateMapOf();
                RaceGlass it = map.get(CollectionsKt.first(list));
                if (it != null) {
                    stride = stride6;
                    $this$RaceReel_u24lambda_u24672_u24lambda_u24671.put(0, it);
                    Unit unit = Unit.INSTANCE;
                    Unit unit2 = Unit.INSTANCE;
                } else {
                    stride = stride6;
                }
                value$iv6 = $this$RaceReel_u24lambda_u24672_u24lambda_u24671;
                $composer6.updateRememberedValue(value$iv6);
            } else {
                stride = stride6;
            }
            final SnapshotStateMap images = (SnapshotStateMap) value$iv6;
            $composer6.endReplaceGroup();
            $composer6.startReplaceGroup(1849434622);
            Object it$iv6 = $composer6.rememberedValue();
            if (it$iv6 == Composer.Companion.getEmpty()) {
                w = w5;
                Object value$iv7 = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer6.updateRememberedValue(value$iv7);
                it$iv6 = value$iv7;
            } else {
                w = w5;
            }
            Animatable shimmer3 = (Animatable) it$iv6;
            $composer6.endReplaceGroup();
            Unit unit3 = Unit.INSTANCE;
            $composer6.startReplaceGroup(5004770);
            boolean invalid$iv = $composer6.changedInstance(shimmer3);
            Object it$iv7 = $composer6.rememberedValue();
            if (invalid$iv || it$iv7 == Composer.Companion.getEmpty()) {
                value$iv = new YearKt$RaceReel$1$1(shimmer3, null);
                $composer6.updateRememberedValue(value$iv);
            } else {
                value$iv = it$iv7;
            }
            $composer6.endReplaceGroup();
            EffectsKt.LaunchedEffect(unit3, (Function2) value$iv, $composer6, 6);
            $composer6.startReplaceGroup(1849434622);
            Object it$iv8 = $composer6.rememberedValue();
            if (it$iv8 == Composer.Companion.getEmpty()) {
                shimmer = shimmer3;
                view = view6;
                Object value$iv8 = {-11969537, -3521061, -15499810, -36551};
                $composer6.updateRememberedValue(value$iv8);
                it$iv8 = value$iv8;
            } else {
                shimmer = shimmer3;
                view = view6;
            }
            int[] colors2 = (int[]) it$iv8;
            $composer6.endReplaceGroup();
            Integer numValueOf = Integer.valueOf(focus3);
            $composer6.startReplaceGroup(-1224400529);
            boolean invalid$iv2 = $composer6.changed(focus3) | $composer6.changedInstance(list) | $composer6.changedInstance(book) | $composer6.changedInstance(colors2) | $composer6.changedInstance(map);
            Object value$iv9 = $composer6.rememberedValue();
            if (invalid$iv2 || value$iv9 == Composer.Companion.getEmpty()) {
                focus = focus3;
                end = end5;
                lens = lens2;
                r11 = 0;
                shimmer2 = shimmer;
                stride2 = stride;
                view2 = view;
                num = numValueOf;
                colors = colors2;
                job$delegate = job$delegate3;
                w2 = w;
                value$iv9 = new YearKt$RaceReel$2$1(images, focus3, list, map, book, colors2, null);
                $composer6.updateRememberedValue(value$iv9);
            } else {
                focus = focus3;
                num = numValueOf;
                colors = colors2;
                r11 = 0;
                job$delegate = job$delegate3;
                w2 = w;
                end = end5;
                lens = lens2;
                shimmer2 = shimmer;
                stride2 = stride;
                view2 = view;
            }
            $composer6.endReplaceGroup();
            EffectsKt.LaunchedEffect(num, (Function2) value$iv9, $composer6, (int) r11);
            $composer6.startReplaceGroup(1849434622);
            Object it$iv9 = $composer6.rememberedValue();
            if (it$iv9 == Composer.Companion.getEmpty()) {
                Object value$iv10 = LazyKt.lazy(new Function0<RaceGlass>() { // from class: explorer.YearKt$RaceReel$addFace$1$1
                    /* renamed from: invoke, reason: merged with bridge method [inline-methods] */
                    public final RaceGlass m236invoke() {
                        return YearKt.addRaceGlass();
                    }
                });
                $composer6.updateRememberedValue(value$iv10);
                it$iv9 = value$iv10;
            }
            final Lazy addFace3 = (Lazy) it$iv9;
            $composer6.endReplaceGroup();
            $composer6.startReplaceGroup(1849434622);
            Object it$iv10 = $composer6.rememberedValue();
            if (it$iv10 == Composer.Companion.getEmpty()) {
                Object value$iv11 = SnapshotStateKt.mutableStateOf$default(Boolean.valueOf((boolean) r11), (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer6.updateRememberedValue(value$iv11);
                it$iv10 = value$iv11;
            }
            final MutableState adding$delegate = (MutableState) it$iv10;
            $composer6.endReplaceGroup();
            androidx.compose.ui.geometry.Rect this_$iv4 = RaceReel$lambda$666(screen$delegate2);
            final float stride7 = stride2;
            float reach4 = RangesKt.coerceIn(((this_$iv4.getRight() - this_$iv4.getLeft()) * 0.39f) / stride7, 0.48f, 0.9f);
            Boolean boolValueOf = Boolean.valueOf(book.getOpen());
            $composer6.startReplaceGroup(-1224400529);
            boolean zChangedInstance = $composer6.changedInstance(book) | $composer6.changedInstance(scope3) | $composer6.changed(end);
            View view7 = view2;
            boolean invalid$iv3 = zChangedInstance | $composer6.changedInstance(view7);
            Object value$iv12 = $composer6.rememberedValue();
            if (invalid$iv3 || value$iv12 == Composer.Companion.getEmpty()) {
                view3 = view7;
                bool = boolValueOf;
                reach = reach4;
                scope = scope3;
                $composer2 = $composer6;
                value$iv12 = new YearKt$RaceReel$3$1(book, adding$delegate, scope3, job$delegate, pos$delegate, end, view3, speed$delegate, null);
                $composer6.updateRememberedValue(value$iv12);
            } else {
                view3 = view7;
                bool = boolValueOf;
                reach = reach4;
                scope = scope3;
                $composer2 = $composer6;
            }
            $composer2.endReplaceGroup();
            Composer $composer7 = $composer2;
            EffectsKt.LaunchedEffect(bool, (Function2) value$iv12, $composer7, 0);
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer7.startReplaceGroup(5004770);
            Object it$iv11 = $composer7.rememberedValue();
            if (it$iv11 == Composer.Companion.getEmpty()) {
                Object value$iv13 = (Function1) new Function1<LayoutCoordinates, Unit>() { // from class: explorer.YearKt$RaceReel$4$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((LayoutCoordinates) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(LayoutCoordinates it2) {
                        Intrinsics.checkNotNullParameter(it2, "it");
                        screen$delegate2.setValue(LayoutCoordinatesKt.boundsInRoot(it2));
                    }
                };
                $composer7.updateRememberedValue(value$iv13);
                it$iv11 = value$iv13;
            }
            $composer7.endReplaceGroup();
            Modifier modifierOnGloballyPositioned = OnGloballyPositionedModifierKt.onGloballyPositioned(modifierFillMaxSize$default, (Function1) it$iv11);
            $composer7.startReplaceGroup(-1224400529);
            View view8 = view3;
            final float reach5 = reach;
            float w6 = w2;
            boolean invalid$iv4 = $composer7.changedInstance(book) | $composer7.changed(stride7) | $composer7.changed(end) | $composer7.changedInstance(view8) | $composer7.changed(reach5) | (($dirty & 57344) == 16384) | $composer7.changed(w6) | $composer7.changedInstance(addFace3);
            Object value$iv14 = $composer7.rememberedValue();
            if (invalid$iv4 || value$iv14 == Composer.Companion.getEmpty()) {
                w3 = w6;
                final int i = end;
                reach2 = reach5;
                view4 = view8;
                stride3 = stride7;
                $composer3 = $composer7;
                addFace = addFace3;
                int end6 = end;
                final MutableState mutableState = job$delegate;
                end2 = end6;
                continuation = null;
                screen$delegate = screen$delegate2;
                value$iv14 = new Function1<Float, Unit>() { // from class: explorer.YearKt$RaceReel$5$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke(((Number) p1).floatValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(float dx) {
                        if (!YearKt.RaceReel$lambda$679(adding$delegate) && !book.getOpen()) {
                            float d = (-dx) / stride7;
                            float resistance = (YearKt.RaceReel$lambda$660(pos$delegate) <= ((float) i) || d <= 0.0f) ? 1.0f : 0.28f;
                            YearKt.RaceReel$move$668(i, view4, pos$delegate, speed$delegate, RangesKt.coerceIn(YearKt.RaceReel$lambda$660(pos$delegate) + (d * resistance), -reach5, i + 0.42f), (YearKt.RaceReel$lambda$663(speed$delegate) * 0.65f) + (20.0f * d));
                            if (YearKt.RaceReel$lambda$660(pos$delegate) <= (-reach5)) {
                                YearKt.RaceReel$openAdd(book, changing, w3, view4, reach5, addFace3, adding$delegate, mutableState, pos$delegate, speed$delegate, screen$delegate2);
                            }
                        }
                    }
                };
                $composer7.updateRememberedValue(value$iv14);
            } else {
                w3 = w6;
                reach2 = reach5;
                view4 = view8;
                stride3 = stride7;
                $composer3 = $composer7;
                end2 = end;
                screen$delegate = screen$delegate2;
                addFace = addFace3;
                continuation = null;
            }
            $composer3.endReplaceGroup();
            Composer $composer8 = $composer3;
            DraggableState draggableStateRememberDraggableState = DraggableKt.rememberDraggableState((Function1) value$iv14, $composer8, 0);
            Orientation orientation = Orientation.Horizontal;
            boolean z = !changing;
            $composer8.startReplaceGroup(5004770);
            Object it$iv12 = $composer8.rememberedValue();
            if (it$iv12 == Composer.Companion.getEmpty()) {
                job$delegate2 = job$delegate;
                Object value$iv15 = (Function3) new YearKt$RaceReel$6$1(job$delegate2, continuation);
                $composer8.updateRememberedValue(value$iv15);
                it$iv12 = value$iv15;
            } else {
                job$delegate2 = job$delegate;
            }
            Function3 function3 = (Function3) it$iv12;
            $composer8.endReplaceGroup();
            $composer8.startReplaceGroup(-1224400529);
            float stride8 = stride3;
            CoroutineScope scope4 = scope;
            int end7 = end2;
            View view9 = view4;
            boolean invalid$iv5 = $composer8.changedInstance(book) | $composer8.changed(stride8) | $composer8.changedInstance(scope4) | $composer8.changed(end7) | $composer8.changedInstance(view9);
            Object value$iv16 = $composer8.rememberedValue();
            if (invalid$iv5 || value$iv16 == Composer.Companion.getEmpty()) {
                view5 = view9;
                end3 = end7;
                scope2 = scope4;
                stride4 = stride8;
                value$iv16 = new YearKt$RaceReel$7$1(book, stride8, end7, adding$delegate, pos$delegate, scope4, job$delegate2, view5, speed$delegate, null);
                $composer8.updateRememberedValue(value$iv16);
            } else {
                view5 = view9;
                end3 = end7;
                scope2 = scope4;
                stride4 = stride8;
            }
            $composer8.endReplaceGroup();
            Modifier modifierDraggable$default = DraggableKt.draggable$default(modifierOnGloballyPositioned, draggableStateRememberDraggableState, orientation, z, (MutableInteractionSource) null, false, function3, (Function3) value$iv16, false, 152, (Object) null);
            Object[] objArr2 = {Integer.valueOf(focus), Float.valueOf(w3), Boolean.valueOf(changing)};
            $composer8.startReplaceGroup(-1224400529);
            final int focus4 = focus;
            final float reach6 = reach2;
            final float stride9 = stride4;
            final float w7 = w3;
            final View view10 = view5;
            final Lazy addFace4 = addFace;
            int $dirty5 = $dirty;
            final CoroutineScope scope5 = scope2;
            boolean invalid$iv6 = $composer8.changed(focus4) | (($dirty & 57344) == 16384) | $composer8.changed(reach6) | $composer8.changed(stride9) | $composer8.changedInstance(book) | $composer8.changed(w7) | $composer8.changedInstance(view10) | $composer8.changedInstance(addFace4) | $composer8.changedInstance(list) | $composer8.changedInstance(scope5) | $composer8.changed(end3);
            Object value$iv17 = $composer8.rememberedValue();
            if (invalid$iv6 || value$iv17 == Composer.Companion.getEmpty()) {
                $dirty2 = $dirty5;
                w4 = w7;
                stride5 = stride9;
                reach3 = reach6;
                focus2 = focus4;
                final int focus5 = end3;
                objArr = objArr2;
                final MutableState job$delegate4 = job$delegate2;
                modifier = modifierDraggable$default;
                end4 = end3;
                addFace2 = addFace4;
                final MutableState mutableState2 = screen$delegate;
                value$iv17 = new PointerInputEventHandler() { // from class: explorer.YearKt$RaceReel$8$1
                    public final Object invoke(final PointerInputScope $this$pointerInput, Continuation<? super Unit> continuation2) {
                        final boolean z2 = changing;
                        final int i2 = focus4;
                        final float f = reach6;
                        final float f2 = stride9;
                        final float f3 = w7;
                        final RaceBook raceBook = book;
                        final SnapshotStateMap<Integer, RaceGlass> snapshotStateMap = images;
                        final List<Finish> list2 = list;
                        final int i3 = focus5;
                        final View view11 = view10;
                        final Lazy<RaceGlass> lazy = addFace4;
                        final MutableState<Boolean> mutableState3 = adding$delegate;
                        final MutableState<Job> mutableState4 = job$delegate4;
                        final MutableFloatState mutableFloatState = pos$delegate;
                        final MutableFloatState mutableFloatState2 = speed$delegate;
                        final MutableState<androidx.compose.ui.geometry.Rect> mutableState5 = mutableState2;
                        final CoroutineScope coroutineScope = scope5;
                        Object objDetectTapGestures$default = TapGestureDetectorKt.detectTapGestures$default($this$pointerInput, (Function1) null, (Function1) null, (Function3) null, new Function1<Offset, Unit>() { // from class: explorer.YearKt$RaceReel$8$1.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                                m235invokek4lQ0M(((Offset) p1).unbox-impl());
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke-k-4lQ0M, reason: not valid java name */
                            public final void m235invokek4lQ0M(long tap) {
                                if (z2) {
                                    return;
                                }
                                int bits$iv$iv$iv = (int) (tap >> 32);
                                float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv);
                                long arg0$iv = $this$pointerInput.getSize-YbymL2g();
                                int $i$f$unpackInt1 = (int) (arg0$iv >> 32);
                                float dx = fIntBitsToFloat - ($i$f$unpackInt1 * 0.5f);
                                int bits$iv$iv$iv2 = (int) (tap & 4294967295L);
                                float fIntBitsToFloat2 = Float.intBitsToFloat(bits$iv$iv$iv2);
                                long arg0$iv2 = $this$pointerInput.getSize-YbymL2g();
                                int $i$f$unpackInt2 = (int) (arg0$iv2 & 4294967295L);
                                float dy = fIntBitsToFloat2 - ($i$f$unpackInt2 * 0.5f);
                                if (i2 == 0) {
                                    float fAbs = Math.abs((f * f2) + dx);
                                    float f4 = $this$pointerInput.toPx-0680j_4(Dp.constructor-impl(24));
                                    long arg0$iv3 = $this$pointerInput.getSize-YbymL2g();
                                    int $i$f$unpackInt12 = (int) (arg0$iv3 >> 32);
                                    if (fAbs < Math.max(f4, $i$f$unpackInt12 * 0.075f)) {
                                        float fAbs2 = Math.abs(dy);
                                        float f5 = $this$pointerInput.toPx-0680j_4(Dp.constructor-impl(24));
                                        long arg0$iv4 = $this$pointerInput.getSize-YbymL2g();
                                        if (fAbs2 < Math.max(f5, ((int) (arg0$iv4 >> 32)) * 0.075f)) {
                                            YearKt.RaceReel$openAdd(raceBook, z2, f3, view11, f, lazy, mutableState3, mutableState4, mutableFloatState, mutableFloatState2, mutableState5);
                                            return;
                                        }
                                    }
                                }
                                if (Math.abs(dy) >= f3 * 0.625f || Math.abs(dx) >= f3 * 0.5f) {
                                    if (Math.abs(dx) > f3 * 0.55f) {
                                        YearKt.RaceReel$settle(coroutineScope, mutableState4, mutableFloatState, i3, view11, mutableFloatState2, RangesKt.coerceIn(i2 + ((int) Math.signum(dx)), 0, i3), 0.0f);
                                        return;
                                    }
                                    return;
                                }
                                Job jobRaceReel$lambda$657 = YearKt.RaceReel$lambda$657(mutableState4);
                                if (jobRaceReel$lambda$657 != null) {
                                    Job.DefaultImpls.cancel$default(jobRaceReel$lambda$657, (CancellationException) null, 1, (Object) null);
                                }
                                mutableFloatState.setFloatValue(i2);
                                mutableFloatState2.setFloatValue(0.0f);
                                RaceBook raceBook2 = raceBook;
                                long arg0$iv5 = YearKt.RaceReel$lambda$666(mutableState5).getCenter-F1C5BW0();
                                int bits$iv$iv$iv3 = (int) (arg0$iv5 >> 32);
                                float f6 = 2;
                                float fIntBitsToFloat3 = Float.intBitsToFloat(bits$iv$iv$iv3) - (f3 / f6);
                                long arg0$iv6 = YearKt.RaceReel$lambda$666(mutableState5).getCenter-F1C5BW0();
                                int bits$iv$iv$iv4 = (int) (arg0$iv6 & 4294967295L);
                                float fIntBitsToFloat4 = Float.intBitsToFloat(bits$iv$iv$iv4) - (f3 * 0.625f);
                                long arg0$iv7 = YearKt.RaceReel$lambda$666(mutableState5).getCenter-F1C5BW0();
                                int bits$iv$iv$iv5 = (int) (arg0$iv7 >> 32);
                                float fIntBitsToFloat5 = Float.intBitsToFloat(bits$iv$iv$iv5) + (f3 / f6);
                                long arg0$iv8 = YearKt.RaceReel$lambda$666(mutableState5).getCenter-F1C5BW0();
                                int bits$iv$iv$iv6 = (int) (4294967295L & arg0$iv8);
                                raceBook2.setOrigin(new androidx.compose.ui.geometry.Rect(fIntBitsToFloat3, fIntBitsToFloat4, fIntBitsToFloat5, Float.intBitsToFloat(bits$iv$iv$iv6) + (f3 * 0.625f)));
                                RaceBook raceBook3 = raceBook;
                                RaceGlass raceGlass = (RaceGlass) snapshotStateMap.get(Integer.valueOf(i2));
                                raceBook3.setLaunchFace(raceGlass != null ? raceGlass.getPoster() : null);
                                raceBook.setSelected(list2.get(i2));
                                raceBook.setOpen(true);
                            }
                        }, continuation2, 7, (Object) null);
                        return objDetectTapGestures$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDetectTapGestures$default : Unit.INSTANCE;
                    }
                };
                $composer8.updateRememberedValue(value$iv17);
            } else {
                modifier = modifierDraggable$default;
                $dirty2 = $dirty5;
                addFace2 = addFace4;
                w4 = w7;
                stride5 = stride9;
                reach3 = reach6;
                focus2 = focus4;
                objArr = objArr2;
                end4 = end3;
            }
            $composer8.endReplaceGroup();
            Modifier modifierPointerInput = SuspendingPointerInputFilterKt.pointerInput(modifier, objArr, (PointerInputEventHandler) value$iv17);
            $composer8.startReplaceGroup(-1633490746);
            final int focus6 = focus2;
            boolean invalid$iv7 = $composer8.changedInstance(list) | $composer8.changed(focus6);
            Object it$iv13 = $composer8.rememberedValue();
            if (invalid$iv7 || it$iv13 == Composer.Companion.getEmpty()) {
                Object value$iv18 = (Function1) new Function1<SemanticsPropertyReceiver, Unit>() { // from class: explorer.YearKt$RaceReel$9$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((SemanticsPropertyReceiver) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(SemanticsPropertyReceiver $this$semantics) {
                        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
                        SemanticsPropertiesKt.setContentDescription($this$semantics, list.get(focus6).getName());
                    }
                };
                $composer8.updateRememberedValue(value$iv18);
                it$iv13 = value$iv18;
            }
            $composer8.endReplaceGroup();
            Modifier modifierSemantics$default = SemanticsModifierKt.semantics$default(modifierPointerInput, false, (Function1) it$iv13, 1, (Object) null);
            $composer8.startReplaceGroup(-1224400529);
            final float w8 = w4;
            int $dirty6 = $dirty2;
            final float stride10 = stride5;
            final int end8 = end4;
            final int[] colors3 = colors;
            final RaceLens lens3 = lens;
            final Animatable shimmer4 = shimmer2;
            final float reach7 = reach3;
            final Lazy addFace5 = addFace2;
            boolean invalid$iv8 = $composer8.changed(w8) | $composer8.changedInstance(book) | (($dirty6 & 896) == 256) | (($dirty6 & 7168) == 2048 || (($dirty6 & 4096) != 0 && $composer8.changedInstance(animatable))) | $composer8.changed(stride10) | $composer8.changed(focus6) | $composer8.changed(end8) | $composer8.changedInstance(colors3) | $composer8.changedInstance(lens3) | $composer8.changedInstance(shimmer4) | $composer8.changed(reach7) | $composer8.changedInstance(addFace5);
            Object value$iv19 = $composer8.rememberedValue();
            if (invalid$iv8 || value$iv19 == Composer.Companion.getEmpty()) {
                modifier2 = modifierSemantics$default;
                $composer4 = $composer8;
                value$iv19 = new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$RaceReel$10$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        float fIntBitsToFloat;
                        Canvas c;
                        DrawScope drawScope;
                        float phase;
                        DrawScope drawScope2;
                        DrawScope drawScope3 = $this$Canvas;
                        Intrinsics.checkNotNullParameter(drawScope3, "$this$Canvas");
                        float spread = 0.0f;
                        if (w8 <= 0.0f) {
                            return;
                        }
                        Canvas c2 = AndroidCanvas_androidKt.getNativeCanvas($this$Canvas.getDrawContext().getCanvas());
                        float phase2 = ((Number) book.getLaunchProgress().getValue()).floatValue();
                        float f = 1.0f;
                        float drop = RangesKt.coerceIn(phase2 / 0.4f, 0.0f, 1.0f);
                        float pulse = RangesKt.coerceIn((float) Math.sin(3.141593f * drop), 0.0f, 1.0f);
                        float exit = ((Number) function0.invoke()).floatValue() + ((Number) animatable.getValue()).floatValue();
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                        final float travel = exit * (((Float.intBitsToFloat(bits$iv$iv$iv) * 0.62f) / stride10) + 2.15f);
                        float drift = RangesKt.coerceIn(YearKt.RaceReel$lambda$663(speed$delegate) - (((float) Math.sin(Math.abs(exit) * 3.1415927f)) * 2.6f), -3.0f, 3.0f);
                        boolean z2 = false;
                        Iterable $this$sortedByDescending$iv = new IntRange(Math.max(0, focus6 - 2), Math.min(end8, focus6 + 2));
                        final MutableFloatState mutableFloatState = pos$delegate;
                        Iterator it2 = CollectionsKt.sortedWith($this$sortedByDescending$iv, new Comparator() { // from class: explorer.YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                int it3 = ((Number) t2).intValue();
                                Float fValueOf = Float.valueOf(Math.abs((it3 - YearKt.RaceReel$lambda$660(mutableFloatState)) + travel));
                                int it4 = ((Number) t).intValue();
                                return ComparisonsKt.compareValues(fValueOf, Float.valueOf(Math.abs((it4 - YearKt.RaceReel$lambda$660(mutableFloatState)) + travel)));
                            }
                        }).iterator();
                        while (it2.hasNext()) {
                            int i2 = ((Number) it2.next()).intValue();
                            float start = i2 - YearKt.RaceReel$lambda$660(pos$delegate);
                            if (Math.abs(start) < 1.45f) {
                                boolean main = (i2 != focus6 || YearKt.RaceReel$lambda$679(adding$delegate)) ? z2 : true;
                                if (!main) {
                                    float fSignum = Math.signum(start) * YearKt.glassEase(drop);
                                    long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                                    int bits$iv$iv$iv2 = (int) (arg0$iv2 >> 32);
                                    spread = fSignum * (((Float.intBitsToFloat(bits$iv$iv$iv2) * 0.52f) / stride10) + 0.12f);
                                }
                                float off = start + travel + spread;
                                if (Math.abs(off) >= 1.45f) {
                                    float fAbs = Math.abs(off) * stride10;
                                    long arg0$iv3 = $this$Canvas.getSize-NH-jbRc();
                                    int bits$iv$iv$iv3 = (int) (arg0$iv3 >> 32);
                                    if (fAbs > (Float.intBitsToFloat(bits$iv$iv$iv3) * 0.5f) + (w8 * 0.73f)) {
                                        drawScope3 = $this$Canvas;
                                        z2 = false;
                                        spread = 0.0f;
                                    }
                                }
                                float f2 = 1;
                                float fade = (f2 - YearKt.glassEase((Math.abs(off) - f) / 0.45f)) * (f2 - YearKt.glassEase((Math.abs(start) - f) / 0.45f));
                                long arg0$iv4 = $this$Canvas.getSize-NH-jbRc();
                                float phase3 = phase2;
                                int bits$iv$iv$iv4 = (int) (arg0$iv4 >> 32);
                                float x$iv = (Float.intBitsToFloat(bits$iv$iv$iv4) * 0.5f) + (stride10 * off);
                                long arg0$iv5 = $this$Canvas.getSize-NH-jbRc();
                                int bits$iv$iv$iv5 = (int) (arg0$iv5 & 4294967295L);
                                float y$iv = Float.intBitsToFloat(bits$iv$iv$iv5) * 0.5f;
                                long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                                long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                                long mid = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                                long color = ColorKt.Color(colors3[i2 % colors3.length]);
                                float travel2 = travel;
                                DrawScope.drawCircle-V9BoPsw$default($this$Canvas, Brush.Companion.radialGradient-P_Vx-Ks$default(Brush.Companion, CollectionsKt.listOf(new Color[]{Color.box-impl(Color.copy-wmQWz5c$default(color, fade * ((Math.abs(YearKt.RaceReel$lambda$663(speed$delegate)) * 0.08f) + 0.37f + (0.32f * pulse)), 0.0f, 0.0f, 0.0f, 14, (Object) null)), Color.box-impl(Color.Companion.getTransparent-0d7_KjU())}), mid, w8 * 1.04f, 0, 8, (Object) null), w8 * 1.04f, mid, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                                RaceGlass b = (RaceGlass) images.get(Integer.valueOf(i2));
                                if (b == null) {
                                    drawScope3 = $this$Canvas;
                                    f = 1.0f;
                                    phase2 = phase3;
                                    z2 = false;
                                    travel = travel2;
                                    spread = 0.0f;
                                } else {
                                    c2.save();
                                    int bits$iv$iv$iv6 = (int) (mid & 4294967295L);
                                    c2.translate(0.0f, Float.intBitsToFloat(bits$iv$iv$iv6));
                                    if (main) {
                                        float scale = (0.22f * drop * drop) + 1.0f;
                                        int bits$iv$iv$iv7 = (int) (mid >> 32);
                                        c2.scale(scale, scale, Float.intBitsToFloat(bits$iv$iv$iv7), 0.0f);
                                        int bits$iv$iv$iv8 = (int) (mid >> 32);
                                        c2.rotate(((float) Math.sin(drop * 14.0f)) * 5.0f * pulse, Float.intBitsToFloat(bits$iv$iv$iv8), 0.0f);
                                    }
                                    RaceLens raceLens = lens3;
                                    float f3 = w8;
                                    float f4 = w8 * 1.25f;
                                    long arg0$iv6 = $this$Canvas.getSize-NH-jbRc();
                                    int bits$iv$iv$iv9 = (int) (arg0$iv6 >> 32);
                                    float fIntBitsToFloat2 = Float.intBitsToFloat(bits$iv$iv$iv9);
                                    long arg0$iv7 = $this$Canvas.getSize-NH-jbRc();
                                    int bits$iv$iv$iv10 = (int) (arg0$iv7 & 4294967295L);
                                    raceLens.draw(c2, b, f3, f4, fIntBitsToFloat2, Float.intBitsToFloat(bits$iv$iv$iv10), off, drift, main ? pulse : 0.0f);
                                    int bits$iv$iv$iv11 = (int) (mid >> 32);
                                    float faceX = (Float.intBitsToFloat(bits$iv$iv$iv11) - (((w8 * 0.14f) * Math.signum(off)) * YearKt.glassEase(Math.abs(off) / 0.84f))) - ((w8 * drift) * 0.012f);
                                    lens3.illuminate(c2, faceX, w8, off, drift, ((Number) shimmer4.getValue()).floatValue(), colors3[i2 % colors3.length]);
                                    if (main && book.getOpening() && phase3 < 0.445f) {
                                        c2.translate(faceX - (w8 * 0.5f), (-w8) * 0.625f);
                                        drawScope2 = $this$Canvas;
                                        YearKt.raceWave(drawScope2, w8, w8 * 1.25f, phase3);
                                    } else {
                                        drawScope2 = $this$Canvas;
                                    }
                                    c2.restore();
                                    phase2 = phase3;
                                    z2 = false;
                                    travel = travel2;
                                    f = 1.0f;
                                    drawScope3 = drawScope2;
                                    spread = 0.0f;
                                }
                            } else {
                                f = 1.0f;
                                drawScope3 = drawScope3;
                                spread = 0.0f;
                            }
                        }
                        float travel3 = travel;
                        DrawScope drawScope4 = drawScope3;
                        float phase4 = phase2;
                        if (focus6 != 0 || YearKt.RaceReel$lambda$660(pos$delegate) >= 0.25f) {
                            return;
                        }
                        if (YearKt.RaceReel$lambda$679(adding$delegate) || drop < 1.0f) {
                            float pull = RangesKt.coerceIn((-YearKt.RaceReel$lambda$660(pos$delegate)) / reach7, 0.0f, 1.0f);
                            long arg0$iv8 = $this$Canvas.getCenter-F1C5BW0();
                            int bits$iv$iv$iv12 = (int) (arg0$iv8 >> 32);
                            float fIntBitsToFloat3 = (Float.intBitsToFloat(bits$iv$iv$iv12) - ((reach7 + YearKt.RaceReel$lambda$660(pos$delegate)) * stride10)) + (travel3 * stride10);
                            if (YearKt.RaceReel$lambda$679(adding$delegate)) {
                                fIntBitsToFloat = 0.0f;
                            } else {
                                long arg0$iv9 = $this$Canvas.getSize-NH-jbRc();
                                int bits$iv$iv$iv13 = (int) (arg0$iv9 >> 32);
                                fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv13) * drop * 0.4f;
                            }
                            float x = fIntBitsToFloat3 - fIntBitsToFloat;
                            float f5 = drawScope4.toPx-0680j_4(Dp.constructor-impl(26));
                            long arg0$iv10 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv14 = (int) (arg0$iv10 >> 32);
                            float r = Math.min(f5, Float.intBitsToFloat(bits$iv$iv$iv14) * 0.073f) * ((0.65f * pull) + 1.0f);
                            float grow = YearKt.RaceReel$lambda$679(adding$delegate) ? YearKt.glassEase(2.7f * drop) : 0.0f;
                            if (grow < 1.0f) {
                                long jColor = ColorKt.Color(4282466629L);
                                long arg0$iv11 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv15 = (int) (arg0$iv11 & 4294967295L);
                                float y$iv2 = Float.intBitsToFloat(bits$iv$iv$iv15);
                                long v1$iv$iv2 = Float.floatToRawIntBits(x);
                                long v2$iv$iv2 = Float.floatToRawIntBits(y$iv2);
                                DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, jColor, r, Offset.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                                float arm = r * 0.38f;
                                long j = Color.Companion.getWhite-0d7_KjU();
                                float x$iv2 = x - arm;
                                long arg0$iv12 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv16 = (int) (arg0$iv12 & 4294967295L);
                                float y$iv3 = Float.intBitsToFloat(bits$iv$iv$iv16);
                                long v1$iv$iv3 = Float.floatToRawIntBits(x$iv2);
                                long v2$iv$iv3 = Float.floatToRawIntBits(y$iv3);
                                long j2 = Offset.constructor-impl((v1$iv$iv3 << 32) | (v2$iv$iv3 & 4294967295L));
                                float x$iv3 = x + arm;
                                long arg0$iv13 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv17 = (int) (arg0$iv13 & 4294967295L);
                                float y$iv4 = Float.intBitsToFloat(bits$iv$iv$iv17);
                                long v1$iv$iv4 = Float.floatToRawIntBits(x$iv3);
                                long v2$iv$iv4 = Float.floatToRawIntBits(y$iv4);
                                c = c2;
                                drawScope = $this$Canvas;
                                phase = phase4;
                                DrawScope.drawLine-NGM6Ib0$default($this$Canvas, j, j2, Offset.constructor-impl((v1$iv$iv4 << 32) | (v2$iv$iv4 & 4294967295L)), drawScope4.toPx-0680j_4(Dp.constructor-impl(2)), 0, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 496, (Object) null);
                                long j3 = Color.Companion.getWhite-0d7_KjU();
                                long arg0$iv14 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv18 = (int) (arg0$iv14 & 4294967295L);
                                float y$iv5 = Float.intBitsToFloat(bits$iv$iv$iv18) - arm;
                                long v1$iv$iv5 = Float.floatToRawIntBits(x);
                                long v2$iv$iv5 = Float.floatToRawIntBits(y$iv5);
                                long j4 = Offset.constructor-impl((v1$iv$iv5 << 32) | (v2$iv$iv5 & 4294967295L));
                                long arg0$iv15 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv19 = (int) (arg0$iv15 & 4294967295L);
                                float y$iv6 = Float.intBitsToFloat(bits$iv$iv$iv19) + arm;
                                long v1$iv$iv6 = Float.floatToRawIntBits(x);
                                long v2$iv$iv6 = Float.floatToRawIntBits(y$iv6);
                                DrawScope.drawLine-NGM6Ib0$default($this$Canvas, j3, j4, Offset.constructor-impl((v1$iv$iv6 << 32) | (v2$iv$iv6 & 4294967295L)), drawScope.toPx-0680j_4(Dp.constructor-impl(2)), 0, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 496, (Object) null);
                            } else {
                                c = c2;
                                drawScope = drawScope4;
                                phase = phase4;
                            }
                            if (grow > 0.0f) {
                                c.save();
                                long arg0$iv16 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv20 = (int) (arg0$iv16 & 4294967295L);
                                Canvas c3 = c;
                                c3.translate(0.0f, Float.intBitsToFloat(bits$iv$iv$iv20));
                                DrawScope drawScope5 = drawScope;
                                float z3 = (((2 * r) / w8) * (1 - grow)) + grow + (0.22f * drop * drop);
                                long arg0$iv17 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv21 = (int) (arg0$iv17 >> 32);
                                c3.scale(z3, z3, Float.intBitsToFloat(bits$iv$iv$iv21), 0.0f);
                                float fSin = ((float) Math.sin(drop * 14.0f)) * 5.0f * pulse;
                                long arg0$iv18 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv22 = (int) (arg0$iv18 >> 32);
                                c3.rotate(fSin, Float.intBitsToFloat(bits$iv$iv$iv22), 0.0f);
                                RaceLens raceLens2 = lens3;
                                RaceGlass raceGlass = (RaceGlass) addFace5.getValue();
                                float f6 = w8;
                                float f7 = w8 * 1.25f;
                                long arg0$iv19 = $this$Canvas.getSize-NH-jbRc();
                                int bits$iv$iv$iv23 = (int) (arg0$iv19 >> 32);
                                float fIntBitsToFloat4 = Float.intBitsToFloat(bits$iv$iv$iv23);
                                long arg0$iv20 = $this$Canvas.getSize-NH-jbRc();
                                int bits$iv$iv$iv24 = (int) (arg0$iv20 & 4294967295L);
                                raceLens2.draw(c3, raceGlass, f6, f7, fIntBitsToFloat4, Float.intBitsToFloat(bits$iv$iv$iv24), 0.0f, 0.0f, pulse);
                                RaceLens raceLens3 = lens3;
                                long arg0$iv21 = $this$Canvas.getCenter-F1C5BW0();
                                int bits$iv$iv$iv25 = (int) (arg0$iv21 >> 32);
                                raceLens3.illuminate(c3, Float.intBitsToFloat(bits$iv$iv$iv25), w8, 0.0f, 0.0f, ((Number) shimmer4.getValue()).floatValue(), -40172);
                                if (book.getOpening()) {
                                    float phase5 = phase;
                                    if (phase5 < 0.445f) {
                                        long arg0$iv22 = $this$Canvas.getCenter-F1C5BW0();
                                        int bits$iv$iv$iv26 = (int) (arg0$iv22 >> 32);
                                        c3.translate(Float.intBitsToFloat(bits$iv$iv$iv26) - (w8 * 0.5f), (-w8) * 0.625f);
                                        YearKt.raceWave(drawScope5, w8, w8 * 1.25f, phase5);
                                    }
                                }
                                c3.restore();
                            }
                        }
                    }
                };
                $composer8.updateRememberedValue(value$iv19);
            } else {
                modifier2 = modifierSemantics$default;
                $composer4 = $composer8;
            }
            $composer4.endReplaceGroup();
            $composer5 = $composer4;
            CanvasKt.Canvas(modifier2, (Function1) value$iv19, $composer5, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer5.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.RaceReel.11
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i2) {
                    YearKt.RaceReel(book, list, function0, animatable, changing, map, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Job RaceReel$lambda$657(MutableState<Job> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Job) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float RaceReel$lambda$660(MutableFloatState $pos$delegate) {
        FloatState $this$getValue$iv = (FloatState) $pos$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float RaceReel$lambda$663(MutableFloatState $speed$delegate) {
        FloatState $this$getValue$iv = (FloatState) $speed$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final androidx.compose.ui.geometry.Rect RaceReel$lambda$666(MutableState<androidx.compose.ui.geometry.Rect> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (androidx.compose.ui.geometry.Rect) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceReel$move$668(int end, View view, MutableFloatState pos$delegate, MutableFloatState speed$delegate, float x, float v) {
        if (RangesKt.coerceIn(MathKt.roundToInt(x), 0, end) != RangesKt.coerceIn(MathKt.roundToInt(RaceReel$lambda$660(pos$delegate)), 0, end)) {
            selectionTick(view);
        }
        pos$delegate.setFloatValue(x);
        speed$delegate.setFloatValue(RangesKt.coerceIn(v, -3.0f, 3.0f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceReel$settle(CoroutineScope scope, MutableState<Job> mutableState, MutableFloatState pos$delegate, int end, View view, MutableFloatState speed$delegate, int target, float v) {
        Job jobRaceReel$lambda$657 = RaceReel$lambda$657(mutableState);
        if (jobRaceReel$lambda$657 != null) {
            Job.DefaultImpls.cancel$default(jobRaceReel$lambda$657, (CancellationException) null, 1, (Object) null);
        }
        mutableState.setValue(BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new YearKt$RaceReel$settle$1(target, v, pos$delegate, end, view, speed$delegate, null), 3, (Object) null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RaceReel$lambda$679(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceReel$lambda$680(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceReel$openAdd(RaceBook $book, boolean $changing, float w, View view, float reach, Lazy<RaceGlass> lazy, MutableState<Boolean> mutableState, MutableState<Job> mutableState2, MutableFloatState pos$delegate, MutableFloatState speed$delegate, MutableState<androidx.compose.ui.geometry.Rect> mutableState3) {
        if (RaceReel$lambda$679(mutableState) || $book.getOpen() || $changing) {
            return;
        }
        if (w <= 0.0f) {
            return;
        }
        Job jobRaceReel$lambda$657 = RaceReel$lambda$657(mutableState2);
        if (jobRaceReel$lambda$657 != null) {
            Job.DefaultImpls.cancel$default(jobRaceReel$lambda$657, (CancellationException) null, 1, (Object) null);
        }
        actionTap(view);
        RaceReel$lambda$680(mutableState, true);
        pos$delegate.setFloatValue(-reach);
        speed$delegate.setFloatValue(0.0f);
        $book.setSelected(null);
        $book.setLaunchFace(((RaceGlass) lazy.getValue()).getPoster());
        long arg0$iv = RaceReel$lambda$666(mutableState3).getCenter-F1C5BW0();
        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
        float f = 2;
        float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv) - (w / f);
        long arg0$iv2 = RaceReel$lambda$666(mutableState3).getCenter-F1C5BW0();
        int bits$iv$iv$iv2 = (int) (arg0$iv2 & 4294967295L);
        float fIntBitsToFloat2 = Float.intBitsToFloat(bits$iv$iv$iv2) - (w * 0.625f);
        long arg0$iv3 = RaceReel$lambda$666(mutableState3).getCenter-F1C5BW0();
        int bits$iv$iv$iv3 = (int) (arg0$iv3 >> 32);
        float fIntBitsToFloat3 = Float.intBitsToFloat(bits$iv$iv$iv3) + (w / f);
        long arg0$iv4 = RaceReel$lambda$666(mutableState3).getCenter-F1C5BW0();
        int bits$iv$iv$iv4 = (int) (arg0$iv4 & 4294967295L);
        $book.setOrigin(new androidx.compose.ui.geometry.Rect(fIntBitsToFloat, fIntBitsToFloat2, fIntBitsToFloat3, Float.intBitsToFloat(bits$iv$iv$iv4) + (0.625f * w)));
        $book.setOpen(true);
    }

    private static final long ink(Finish $this$ink) {
        return raceInks.get(($this$ink.getId().hashCode() & Integer.MAX_VALUE) % raceInks.size()).unbox-impl();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Modifier posterMotion(Modifier $this$posterMotion, final TicketFlight flight, final float dx, final float dy, final float tilt) {
        return GraphicsLayerModifierKt.graphicsLayer($this$posterMotion, new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt.posterMotion.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                invoke((GraphicsLayerScope) p1);
                return Unit.INSTANCE;
            }

            public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                float t = ((Number) flight.getPoster().getValue()).floatValue();
                long arg0$iv = $this$graphicsLayer.getSize-NH-jbRc();
                int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                $this$graphicsLayer.setTranslationX(Float.intBitsToFloat(bits$iv$iv$iv) * dx * t);
                long arg0$iv2 = $this$graphicsLayer.getSize-NH-jbRc();
                int bits$iv$iv$iv2 = (int) (4294967295L & arg0$iv2);
                $this$graphicsLayer.setTranslationY(Float.intBitsToFloat(bits$iv$iv$iv2) * dy * t);
                $this$graphicsLayer.setRotationZ((tilt * t) + (((float) Math.sin(12.0f * t)) * 2.0f));
                $this$graphicsLayer.setScaleX(1.0f - (0.08f * t));
                $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:112:0x0459  */
    /* JADX WARN: Removed duplicated region for block: B:113:0x0472  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0499  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x04cb  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x04e4  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x0543  */
    /* JADX WARN: Removed duplicated region for block: B:182:0x075c  */
    /* JADX WARN: Removed duplicated region for block: B:183:0x0775  */
    /* JADX WARN: Removed duplicated region for block: B:186:0x079c  */
    /* JADX WARN: Removed duplicated region for block: B:187:0x07b5  */
    /* JADX WARN: Removed duplicated region for block: B:190:0x07ef  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x0804  */
    /* JADX WARN: Removed duplicated region for block: B:194:0x082c  */
    /* JADX WARN: Removed duplicated region for block: B:195:0x083c  */
    /* JADX WARN: Removed duplicated region for block: B:198:0x0861  */
    /* JADX WARN: Removed duplicated region for block: B:199:0x0871  */
    /* JADX WARN: Removed duplicated region for block: B:202:0x096c  */
    /* JADX WARN: Removed duplicated region for block: B:205:0x0978  */
    /* JADX WARN: Removed duplicated region for block: B:206:0x097e  */
    /* JADX WARN: Removed duplicated region for block: B:220:0x0a3c  */
    /* JADX WARN: Removed duplicated region for block: B:223:0x0a5b  */
    /* JADX WARN: Removed duplicated region for block: B:224:0x0a6f  */
    /* JADX WARN: Removed duplicated region for block: B:230:0x0add  */
    /* JADX WARN: Removed duplicated region for block: B:241:0x0b70  */
    /* JADX WARN: Removed duplicated region for block: B:272:0x0d63  */
    /* JADX WARN: Removed duplicated region for block: B:276:0x0e1e  */
    /* JADX WARN: Removed duplicated region for block: B:279:0x0e2a  */
    /* JADX WARN: Removed duplicated region for block: B:280:0x0e30  */
    /* JADX WARN: Removed duplicated region for block: B:283:0x0e63  */
    /* JADX WARN: Removed duplicated region for block: B:287:0x0e79  */
    /* JADX WARN: Removed duplicated region for block: B:291:0x0f24  */
    /* JADX WARN: Removed duplicated region for block: B:294:0x0f47  */
    /* JADX WARN: Removed duplicated region for block: B:295:0x0f4a  */
    /* JADX WARN: Removed duplicated region for block: B:298:0x0fb3  */
    /* JADX WARN: Removed duplicated region for block: B:302:0x0ff5  */
    /* JADX WARN: Removed duplicated region for block: B:306:0x10a6  */
    /* JADX WARN: Removed duplicated region for block: B:310:0x10b0  */
    /* JADX WARN: Removed duplicated region for block: B:312:0x1114  */
    /* JADX WARN: Removed duplicated region for block: B:314:0x114d  */
    /* JADX WARN: Removed duplicated region for block: B:321:0x118d  */
    /* JADX WARN: Removed duplicated region for block: B:322:0x118f  */
    /* JADX WARN: Removed duplicated region for block: B:323:0x1191  */
    /* JADX WARN: Removed duplicated region for block: B:330:0x11c0  */
    /* JADX WARN: Removed duplicated region for block: B:333:0x122a  */
    /* JADX WARN: Removed duplicated region for block: B:336:0x1236  */
    /* JADX WARN: Removed duplicated region for block: B:337:0x123c  */
    /* JADX WARN: Removed duplicated region for block: B:348:0x12df  */
    /* JADX WARN: Removed duplicated region for block: B:352:0x12f7  */
    /* JADX WARN: Removed duplicated region for block: B:356:0x133d  */
    /* JADX WARN: Removed duplicated region for block: B:360:0x134c A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:364:0x13bd  */
    /* JADX WARN: Removed duplicated region for block: B:370:0x13ef  */
    /* JADX WARN: Removed duplicated region for block: B:374:0x142c  */
    /* JADX WARN: Removed duplicated region for block: B:379:0x1456  */
    /* JADX WARN: Removed duplicated region for block: B:380:0x145a  */
    /* JADX WARN: Removed duplicated region for block: B:402:0x163b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void RacePage(final explorer.RaceBook r149, final java.util.Map<java.time.YearMonth, ? extends java.util.Map<java.time.LocalDate, explorer.DayRuns>> r150, final boolean r151, final kotlin.jvm.functions.Function1<? super explorer.WeeklyRecord, kotlin.Unit> r152, androidx.compose.runtime.Composer r153, final int r154) {
        /*
            Method dump skipped, instructions count: 5722
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.RacePage(explorer.RaceBook, java.util.Map, boolean, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RacePage$lambda$692(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RacePage$lambda$693(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RacePage$lambda$695(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RacePage$lambda$745$lambda$705(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RacePage$lambda$745$lambda$706(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RacePage$lambda$745$lambda$709(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RacePage$lambda$745$lambda$710(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final boolean RacePage$lambda$745$lambda$735$lambda$715(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RacePage$lambda$745$lambda$735$lambda$716(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RacePage$lambda$745$lambda$735$lambda$718(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RacePage$lambda$745$lambda$735$lambda$719(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final boolean RacePage$lambda$745$lambda$735$lambda$721(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RacePage$lambda$745$lambda$735$lambda$722(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Pair<List<String>, double[]> raceDetails(Run r) {
        int i;
        List lines = new ArrayList();
        raceDetails$stat(lines, "Average heart rate", r.getMeanHr(), "bpm");
        raceDetails$stat(lines, "Peak heart rate", r.getMaxHr(), "bpm");
        raceDetails$stat(lines, "Cadence", r.getMeanCadence(), "spm");
        raceDetails$stat(lines, "Peak cadence", r.getMaxCadence(), "spm");
        raceDetails$stat(lines, "Elevation gain", r.getGain(), "m");
        raceDetails$stat(lines, "Descent", r.getLoss(), "m");
        raceDetails$stat(lines, "Energy", Double.valueOf(r.getKcal()), "kcal");
        raceDetails$stat(lines, "Average power", r.getMeanPower(), "W");
        raceDetails$stat(lines, "VO₂ max", r.getVo2Max(), "ml/kg/min");
        Iterable route = r.getRoute();
        if (route == null) {
            route = CollectionsKt.emptyList();
        }
        Iterable $this$filter$iv = route;
        Collection destination$iv$iv = new ArrayList();
        Iterator it = $this$filter$iv.iterator();
        while (true) {
            i = 0;
            if (!it.hasNext()) {
                break;
            }
            Object element$iv$iv = it.next();
            Fix it2 = (Fix) element$iv$iv;
            double lat = it2.getLat();
            if (-90.0d <= lat && lat <= 90.0d) {
                double lon = it2.getLon();
                if (-180.0d <= lon && lon <= 180.0d) {
                    i = 1;
                }
            }
            if (i != 0) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        List fixes = (List) destination$iv$iv;
        int size = fixes.size() * 2;
        double[] dArr = new double[size];
        while (i < size) {
            dArr[i] = i % 2 == 0 ? ((Fix) fixes.get(i / 2)).getLon() : ((Fix) fixes.get(i / 2)).getLat();
            i++;
        }
        return TuplesKt.to(lines, dArr);
    }

    private static final void raceDetails$stat(List<String> list, String label, Double n, String unit) {
        Double dValid = valid(n);
        if (dValid != null) {
            double it = dValid.doubleValue();
            list.add(label + "   " + kmText(it) + ' ' + unit);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:395:0x115e  */
    /* JADX WARN: Removed duplicated region for block: B:398:0x116a  */
    /* JADX WARN: Removed duplicated region for block: B:399:0x1170  */
    /* JADX WARN: Removed duplicated region for block: B:402:0x11a1  */
    /* JADX WARN: Removed duplicated region for block: B:406:0x11b7  */
    /* JADX WARN: Removed duplicated region for block: B:410:0x1239  */
    /* JADX WARN: Removed duplicated region for block: B:414:0x1280  */
    /* JADX WARN: Removed duplicated region for block: B:417:0x132d  */
    /* JADX WARN: Removed duplicated region for block: B:418:0x133d  */
    /* JADX WARN: Removed duplicated region for block: B:421:0x1375  */
    /* JADX WARN: Removed duplicated region for block: B:422:0x1387  */
    /* JADX WARN: Removed duplicated region for block: B:425:0x13a2  */
    /* JADX WARN: Removed duplicated region for block: B:464:0x166a  */
    /* JADX WARN: Removed duplicated region for block: B:467:0x171a  */
    /* JADX WARN: Removed duplicated region for block: B:470:0x1726  */
    /* JADX WARN: Removed duplicated region for block: B:471:0x172c  */
    /* JADX WARN: Removed duplicated region for block: B:482:0x184a  */
    /* JADX WARN: Removed duplicated region for block: B:485:0x1856  */
    /* JADX WARN: Removed duplicated region for block: B:486:0x185c  */
    /* JADX WARN: Removed duplicated region for block: B:497:0x1900  */
    /* JADX WARN: Removed duplicated region for block: B:498:0x1903  */
    /* JADX WARN: Removed duplicated region for block: B:501:0x1924  */
    /* JADX WARN: Removed duplicated region for block: B:502:0x193a  */
    /* JADX WARN: Removed duplicated region for block: B:505:0x1978  */
    /* JADX WARN: Removed duplicated region for block: B:506:0x197b  */
    /* JADX WARN: Removed duplicated region for block: B:509:0x1999  */
    /* JADX WARN: Removed duplicated region for block: B:510:0x19ad  */
    /* JADX WARN: Removed duplicated region for block: B:513:0x1a5e  */
    /* JADX WARN: Removed duplicated region for block: B:516:0x1a6a  */
    /* JADX WARN: Removed duplicated region for block: B:517:0x1a70  */
    /* JADX WARN: Removed duplicated region for block: B:528:0x1b2d  */
    /* JADX WARN: Removed duplicated region for block: B:529:0x1b43  */
    /* JADX WARN: Removed duplicated region for block: B:532:0x1b99  */
    /* JADX WARN: Removed duplicated region for block: B:533:0x1bad  */
    /* JADX WARN: Removed duplicated region for block: B:536:0x1c60  */
    /* JADX WARN: Removed duplicated region for block: B:539:0x1c6c  */
    /* JADX WARN: Removed duplicated region for block: B:540:0x1c72  */
    /* JADX WARN: Removed duplicated region for block: B:551:0x1d2f  */
    /* JADX WARN: Removed duplicated region for block: B:552:0x1d45  */
    /* JADX WARN: Removed duplicated region for block: B:555:0x1d9a  */
    /* JADX WARN: Removed duplicated region for block: B:556:0x1db2  */
    /* JADX WARN: Removed duplicated region for block: B:559:0x1e9a  */
    /* JADX WARN: Removed duplicated region for block: B:562:0x1ea6  */
    /* JADX WARN: Removed duplicated region for block: B:563:0x1eac  */
    /* JADX WARN: Removed duplicated region for block: B:575:0x1f70  */
    /* JADX WARN: Removed duplicated region for block: B:597:0x2142  */
    /* JADX WARN: Removed duplicated region for block: B:600:0x214e  */
    /* JADX WARN: Removed duplicated region for block: B:601:0x2152  */
    /* JADX WARN: Removed duplicated region for block: B:604:0x2180  */
    /* JADX WARN: Removed duplicated region for block: B:608:0x2196  */
    /* JADX WARN: Removed duplicated region for block: B:612:0x224d  */
    /* JADX WARN: Removed duplicated region for block: B:615:0x2259  */
    /* JADX WARN: Removed duplicated region for block: B:616:0x225f  */
    /* JADX WARN: Removed duplicated region for block: B:619:0x2292  */
    /* JADX WARN: Removed duplicated region for block: B:623:0x22a8 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:627:0x2360  */
    /* JADX WARN: Removed duplicated region for block: B:631:0x2399  */
    /* JADX WARN: Removed duplicated region for block: B:634:0x244a  */
    /* JADX WARN: Removed duplicated region for block: B:642:0x24fd  */
    /* JADX WARN: Removed duplicated region for block: B:646:0x251c  */
    /* JADX WARN: Removed duplicated region for block: B:671:0x2705  */
    /* JADX WARN: Removed duplicated region for block: B:675:0x280a  */
    /* JADX WARN: Removed duplicated region for block: B:678:0x2816  */
    /* JADX WARN: Removed duplicated region for block: B:679:0x281a  */
    /* JADX WARN: Removed duplicated region for block: B:690:0x2952  */
    /* JADX WARN: Removed duplicated region for block: B:693:0x295b  */
    /* JADX WARN: Removed duplicated region for block: B:696:0x2962 A[PHI: r3
      0x2962: PHI (r3v120 '$this$RaceEditor_u24lambda_u24851_u24lambda_u24850_u24lambda_u24848_u24lambda_u24847' androidx.compose.foundation.layout.RowScope) = 
      (r3v115 '$this$RaceEditor_u24lambda_u24851_u24lambda_u24850_u24lambda_u24848_u24lambda_u24847' androidx.compose.foundation.layout.RowScope)
      (r3v121 '$this$RaceEditor_u24lambda_u24851_u24lambda_u24850_u24lambda_u24848_u24lambda_u24847' androidx.compose.foundation.layout.RowScope)
     binds: [B:695:0x2960, B:691:0x2958] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:697:0x2965  */
    /* JADX WARN: Removed duplicated region for block: B:700:0x2984  */
    /* JADX WARN: Removed duplicated region for block: B:701:0x2987  */
    /* JADX WARN: Removed duplicated region for block: B:704:0x2995  */
    /* JADX WARN: Removed duplicated region for block: B:708:0x29d1  */
    /* JADX WARN: Removed duplicated region for block: B:715:0x2ad8  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void RaceEditor(final explorer.RaceBook r207, final java.util.Map<java.time.YearMonth, ? extends java.util.Map<java.time.LocalDate, explorer.DayRuns>> r208, final boolean r209, final explorer.Finish r210, final kotlin.jvm.functions.Function0<kotlin.Unit> r211, final kotlin.jvm.functions.Function1<? super explorer.Finish, kotlin.Unit> r212, androidx.compose.runtime.Composer r213, final int r214) {
        /*
            Method dump skipped, instructions count: 11129
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.RaceEditor(explorer.RaceBook, java.util.Map, boolean, explorer.Finish, kotlin.jvm.functions.Function0, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RaceEditor$lambda$749(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceEditor$lambda$750(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$752(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$755(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$758(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$761(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$764(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$767(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$772(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$776(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String RaceEditor$lambda$780(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Instant RaceEditor$lambda$783(MutableState<Instant> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Instant) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Pair<List<String>, double[]> RaceEditor$lambda$786(MutableState<Pair<List<String>, double[]>> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Pair) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RaceEditor$lambda$789(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceEditor$lambda$790(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final String RaceEditor$lambda$792(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean RaceEditor$lambda$795(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceEditor$lambda$796(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final String RaceEditor$lambda$798(MutableState<String> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (String) $this$getValue$iv.getValue();
    }

    private static final List<BibPoint> RaceEditor$lambda$801(MutableState<List<BibPoint>> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (List) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Bitmap RaceEditor$lambda$804(MutableState<Bitmap> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Bitmap) $this$getValue$iv.getValue();
    }

    static /* synthetic */ void RaceEditor$job$default(CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, boolean z, Function1 function1, int i, Object obj) {
        if ((i & 8) != 0) {
            z = false;
        }
        RaceEditor$job(coroutineScope, mutableState, mutableState2, z, function1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceEditor$job(CoroutineScope scope, MutableState<Boolean> mutableState, MutableState<String> mutableState2, boolean savingRace, Function1<? super Continuation<? super Unit>, ? extends Object> function1) {
        if (RaceEditor$lambda$795(mutableState)) {
            return;
        }
        RaceEditor$lambda$796(mutableState, true);
        mutableState2.setValue("");
        BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new YearKt$RaceEditor$job$1(function1, savingRace, mutableState2, mutableState, null), 3, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RaceEditor$pick(final Context ctx, final MutableState<Boolean> mutableState, final RaceBook $book, final List<File> list, final SnapshotStateList<String> snapshotStateList, final MutableState<List<BibPoint>> mutableState2, final MutableState<Bitmap> mutableState3, final CoroutineScope scope, final MutableState<String> mutableState4, final boolean isBib) {
        Context host;
        if (RaceEditor$lambda$795(mutableState)) {
            return;
        }
        Context baseContext = ctx;
        while (true) {
            host = baseContext;
            if (!(host instanceof ContextWrapper) || (host instanceof Activity)) {
                break;
            }
            baseContext = ((ContextWrapper) host).getBaseContext();
            Intrinsics.checkNotNullExpressionValue(baseContext, "getBaseContext(...)");
        }
        pickedRacePhoto = new Function1<Uri, Unit>() { // from class: explorer.YearKt$RaceEditor$pick$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            /* compiled from: Year.kt */
            @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
            @DebugMetadata(c = "explorer.YearKt$RaceEditor$pick$1$1", f = "Year.kt", i = {1}, l = {4441, 4449, 4453}, m = "invokeSuspend", n = {"bitmap"}, s = {"L$0"})
            /* renamed from: explorer.YearKt$RaceEditor$pick$1$1, reason: invalid class name */
            static final class AnonymousClass1 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
                final /* synthetic */ RaceBook $book;
                final /* synthetic */ MutableState<Bitmap> $crop$delegate;
                final /* synthetic */ Context $ctx;
                final /* synthetic */ List<File> $files;
                final /* synthetic */ boolean $isBib;
                final /* synthetic */ MutableState<List<BibPoint>> $outline$delegate;
                final /* synthetic */ SnapshotStateList<String> $photos;
                final /* synthetic */ Uri $uri;
                Object L$0;
                Object L$1;
                int label;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                AnonymousClass1(boolean z, RaceBook raceBook, List<File> list, SnapshotStateList<String> snapshotStateList, Context context, Uri uri, MutableState<List<BibPoint>> mutableState, MutableState<Bitmap> mutableState2, Continuation<? super AnonymousClass1> continuation) {
                    super(1, continuation);
                    this.$isBib = z;
                    this.$book = raceBook;
                    this.$files = list;
                    this.$photos = snapshotStateList;
                    this.$ctx = context;
                    this.$uri = uri;
                    this.$outline$delegate = mutableState;
                    this.$crop$delegate = mutableState2;
                }

                public final Continuation<Unit> create(Continuation<?> continuation) {
                    return new AnonymousClass1(this.$isBib, this.$book, this.$files, this.$photos, this.$ctx, this.$uri, this.$outline$delegate, this.$crop$delegate, continuation);
                }

                public final Object invoke(Continuation<? super Unit> continuation) {
                    return create(continuation).invokeSuspend(Unit.INSTANCE);
                }

                /* JADX WARN: Removed duplicated region for block: B:15:0x0059  */
                /* JADX WARN: Removed duplicated region for block: B:20:0x0088  */
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                    To view partially-correct add '--show-bad-code' argument
                */
                public final java.lang.Object invokeSuspend(java.lang.Object r10) {
                    /*
                        r9 = this;
                        java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                        int r1 = r9.label
                        r2 = 0
                        switch(r1) {
                            case 0: goto L2f;
                            case 1: goto L2a;
                            case 2: goto L1c;
                            case 3: goto L12;
                            default: goto La;
                        }
                    La:
                        java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                        java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                        r10.<init>(r0)
                        throw r10
                    L12:
                        java.lang.Object r0 = r9.L$0
                        androidx.compose.runtime.snapshots.SnapshotStateList r0 = (androidx.compose.runtime.snapshots.SnapshotStateList) r0
                        kotlin.ResultKt.throwOnFailure(r10)
                        r1 = r10
                        goto Lb2
                    L1c:
                        java.lang.Object r0 = r9.L$1
                        androidx.compose.runtime.MutableState r0 = (androidx.compose.runtime.MutableState) r0
                        java.lang.Object r1 = r9.L$0
                        android.graphics.Bitmap r1 = (android.graphics.Bitmap) r1
                        kotlin.ResultKt.throwOnFailure(r10)
                        r2 = r1
                        r1 = r10
                        goto L7d
                    L2a:
                        kotlin.ResultKt.throwOnFailure(r10)
                        r1 = r10
                        goto L53
                    L2f:
                        kotlin.ResultKt.throwOnFailure(r10)
                        kotlinx.coroutines.CoroutineDispatcher r1 = kotlinx.coroutines.Dispatchers.getIO()
                        kotlin.coroutines.CoroutineContext r1 = (kotlin.coroutines.CoroutineContext) r1
                        explorer.YearKt$RaceEditor$pick$1$1$bitmap$1 r3 = new explorer.YearKt$RaceEditor$pick$1$1$bitmap$1
                        android.content.Context r4 = r9.$ctx
                        android.net.Uri r5 = r9.$uri
                        r3.<init>(r4, r5, r2)
                        kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                        r4 = r9
                        kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                        r5 = 1
                        r9.label = r5
                        java.lang.Object r1 = kotlinx.coroutines.BuildersKt.withContext(r1, r3, r4)
                        if (r1 != r0) goto L50
                        return r0
                    L50:
                        r8 = r1
                        r1 = r10
                        r10 = r8
                    L53:
                        android.graphics.Bitmap r10 = (android.graphics.Bitmap) r10
                        boolean r3 = r9.$isBib
                        if (r3 == 0) goto L88
                        androidx.compose.runtime.MutableState<java.util.List<explorer.BibPoint>> r3 = r9.$outline$delegate
                        kotlinx.coroutines.CoroutineDispatcher r4 = kotlinx.coroutines.Dispatchers.getDefault()
                        kotlin.coroutines.CoroutineContext r4 = (kotlin.coroutines.CoroutineContext) r4
                        explorer.YearKt$RaceEditor$pick$1$1$1 r5 = new explorer.YearKt$RaceEditor$pick$1$1$1
                        r5.<init>(r10, r2)
                        kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5
                        r2 = r9
                        kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                        r9.L$0 = r10
                        r9.L$1 = r3
                        r6 = 2
                        r9.label = r6
                        java.lang.Object r2 = kotlinx.coroutines.BuildersKt.withContext(r4, r5, r2)
                        if (r2 != r0) goto L79
                        return r0
                    L79:
                        r0 = r3
                        r8 = r2
                        r2 = r10
                        r10 = r8
                    L7d:
                        java.util.List r10 = (java.util.List) r10
                        explorer.YearKt.access$RaceEditor$lambda$802(r0, r10)
                        androidx.compose.runtime.MutableState<android.graphics.Bitmap> r10 = r9.$crop$delegate
                        explorer.YearKt.access$RaceEditor$lambda$805(r10, r2)
                        goto Lb9
                    L88:
                        explorer.RaceBook r3 = r9.$book
                        java.io.File r3 = r3.file()
                        java.util.List<java.io.File> r4 = r9.$files
                        r4.add(r3)
                        androidx.compose.runtime.snapshots.SnapshotStateList<java.lang.String> r4 = r9.$photos
                        kotlinx.coroutines.CoroutineDispatcher r5 = kotlinx.coroutines.Dispatchers.getIO()
                        kotlin.coroutines.CoroutineContext r5 = (kotlin.coroutines.CoroutineContext) r5
                        explorer.YearKt$RaceEditor$pick$1$1$2 r6 = new explorer.YearKt$RaceEditor$pick$1$1$2
                        r6.<init>(r3, r10, r2)
                        kotlin.jvm.functions.Function2 r6 = (kotlin.jvm.functions.Function2) r6
                        r2 = r9
                        kotlin.coroutines.Continuation r2 = (kotlin.coroutines.Continuation) r2
                        r9.L$0 = r4
                        r7 = 3
                        r9.label = r7
                        java.lang.Object r10 = kotlinx.coroutines.BuildersKt.withContext(r5, r6, r2)
                        if (r10 != r0) goto Lb1
                        return r0
                    Lb1:
                        r0 = r4
                    Lb2:
                        boolean r10 = r0.add(r10)
                        kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r10)
                    Lb9:
                        kotlin.Unit r10 = kotlin.Unit.INSTANCE
                        return r10
                    */
                    throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$RaceEditor$pick$1.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
                }

                /* compiled from: Year.kt */
                @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lexplorer/BibPoint;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                @DebugMetadata(c = "explorer.YearKt$RaceEditor$pick$1$1$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
                /* renamed from: explorer.YearKt$RaceEditor$pick$1$1$1, reason: invalid class name and collision with other inner class name */
                static final class C00131 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends BibPoint>>, Object> {
                    final /* synthetic */ Bitmap $bitmap;
                    int label;

                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    C00131(Bitmap bitmap, Continuation<? super C00131> continuation) {
                        super(2, continuation);
                        this.$bitmap = bitmap;
                    }

                    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                        return new C00131(this.$bitmap, continuation);
                    }

                    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<BibPoint>> continuation) {
                        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
                    }

                    public final Object invokeSuspend(Object obj) {
                        IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        switch (this.label) {
                            case 0:
                                ResultKt.throwOnFailure(obj);
                                return YearKt.findPanel(this.$bitmap);
                            default:
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                    }
                }

                /* compiled from: Year.kt */
                @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                @DebugMetadata(c = "explorer.YearKt$RaceEditor$pick$1$1$2", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
                /* renamed from: explorer.YearKt$RaceEditor$pick$1$1$2, reason: invalid class name */
                static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
                    final /* synthetic */ Bitmap $bitmap;
                    final /* synthetic */ File $file;
                    int label;

                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    AnonymousClass2(File file, Bitmap bitmap, Continuation<? super AnonymousClass2> continuation) {
                        super(2, continuation);
                        this.$file = file;
                        this.$bitmap = bitmap;
                    }

                    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                        return new AnonymousClass2(this.$file, this.$bitmap, continuation);
                    }

                    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
                        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
                    }

                    public final Object invokeSuspend(Object obj) {
                        IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        switch (this.label) {
                            case 0:
                                ResultKt.throwOnFailure(obj);
                                return YearKt.saveImage(this.$file, this.$bitmap);
                            default:
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                    }
                }
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                invoke((Uri) p1);
                return Unit.INSTANCE;
            }

            public final void invoke(Uri uri) {
                if (uri != null) {
                    YearKt.RaceEditor$job$default(scope, mutableState, mutableState4, false, new AnonymousClass1(isBib, $book, list, snapshotStateList, ctx, uri, mutableState2, mutableState3, null), 8, null);
                }
            }
        };
        try {
            Intrinsics.checkNotNull(host, "null cannot be cast to non-null type android.app.Activity");
            ((Activity) host).startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("image/*"), 13654);
        } catch (Exception e) {
            mutableState4.setValue("No photo picker available.");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RacePoster(final RaceBook book, final Finish f, final SessionRef ref, final TicketFlight flight, final Function1<? super String, Unit> function1, final Function1<? super WeeklyRecord, Unit> function12, final Function0<Unit> function0, Composer $composer, final int $changed) {
        Composer $this$cache$iv;
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(-1771931864);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changedInstance(book) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(f) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changedInstance(ref) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty |= ($changed & 4096) == 0 ? $composer3.changed(flight) : $composer3.changedInstance(flight) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty |= $composer3.changedInstance(function1) ? 16384 : 8192;
        }
        if ((196608 & $changed) == 0) {
            $dirty |= $composer3.changedInstance(function12) ? 131072 : 65536;
        }
        if ((1572864 & $changed) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 1048576 : 524288;
        }
        int $dirty2 = $dirty;
        if ((599187 & $dirty2) == 599186 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1771931864, $dirty2, -1, "explorer.RacePoster (Year.kt:4582)");
            }
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv = $composer3.changed(f);
            Composer $this$cache$iv2 = $composer3;
            Object it$iv = $this$cache$iv2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                double[] gps = f.getRoute();
                double factor = gps.length < 4 ? 1.0d : Math.cos(Math.toRadians(gps[1]));
                Iterable $this$map$iv = RangesKt.step(RangesKt.until(0, gps.length), 2);
                Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
                IntIterator it = $this$map$iv.iterator();
                while (it.hasNext()) {
                    destination$iv$iv.add(Double.valueOf(gps[it.nextInt()] * factor));
                }
                List xs = (List) destination$iv$iv;
                Iterable $this$map$iv2 = RangesKt.step(RangesKt.until(0, gps.length), 2);
                int $i$f$cache = CollectionsKt.collectionSizeOrDefault($this$map$iv2, 10);
                Collection destination$iv$iv2 = new ArrayList($i$f$cache);
                Iterable $this$mapTo$iv$iv = $this$map$iv2;
                int $i$f$mapTo = 0;
                IntIterator it2 = $this$mapTo$iv$iv.iterator();
                while (it2.hasNext()) {
                    destination$iv$iv2.add(Double.valueOf(-gps[it2.nextInt() + 1]));
                    $this$mapTo$iv$iv = $this$mapTo$iv$iv;
                    $i$f$mapTo = $i$f$mapTo;
                }
                List ys = (List) destination$iv$iv2;
                Double dMinOrNull = CollectionsKt.minOrNull(xs);
                double x = dMinOrNull != null ? dMinOrNull.doubleValue() : 0.0d;
                Double dMinOrNull2 = CollectionsKt.minOrNull(ys);
                double y = dMinOrNull2 != null ? dMinOrNull2.doubleValue() : 0.0d;
                Double dMaxOrNull = CollectionsKt.maxOrNull(xs);
                double w = (dMaxOrNull != null ? dMaxOrNull.doubleValue() : x) - x;
                Double dMaxOrNull2 = CollectionsKt.maxOrNull(ys);
                double h = (dMaxOrNull2 != null ? dMaxOrNull2.doubleValue() : y) - y;
                double scale = Math.max(w, h);
                if (scale <= 0.0d) {
                    it$iv = CollectionsKt.emptyList();
                    $this$cache$iv = $this$cache$iv2;
                } else {
                    Iterable $this$map$iv3 = CollectionsKt.getIndices(xs);
                    Collection destination$iv$iv3 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv3, 10));
                    Iterable $this$mapTo$iv$iv2 = $this$map$iv3;
                    IntIterator it3 = $this$mapTo$iv$iv2.iterator();
                    while (it3.hasNext()) {
                        int item$iv$iv = it3.nextInt();
                        List xs2 = xs;
                        Iterable $this$mapTo$iv$iv3 = $this$mapTo$iv$iv2;
                        double d = 2;
                        Composer $this$cache$iv3 = $this$cache$iv2;
                        float x$iv = (float) (((((Number) xs.get(item$iv$iv)).doubleValue() - x) - (w / d)) / scale);
                        float y$iv = (float) (((((Number) ys.get(item$iv$iv)).doubleValue() - y) - (h / d)) / scale);
                        List ys2 = ys;
                        long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                        long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                        destination$iv$iv3.add(Offset.box-impl(Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L))));
                        $this$mapTo$iv$iv2 = $this$mapTo$iv$iv3;
                        xs = xs2;
                        $this$map$iv3 = $this$map$iv3;
                        ys = ys2;
                        $this$cache$iv2 = $this$cache$iv3;
                    }
                    $this$cache$iv = $this$cache$iv2;
                    it$iv = (List) destination$iv$iv3;
                }
                $this$cache$iv.updateRememberedValue(it$iv);
            }
            List points = (List) it$iv;
            $composer3.endReplaceGroup();
            ScrollState scroll = ScrollKt.rememberScrollState(0, $composer3, 0, 1);
            long accent = ink(f);
            String bib = (String) CollectionsKt.firstOrNull(f.getPhotos());
            if (bib == null) {
                bib = f.getBib();
            }
            String cover = bib;
            $composer3.startReplaceGroup(-1633490746);
            boolean invalid$iv2 = $composer3.changedInstance(ref) | $composer3.changedInstance(book);
            Object it$iv2 = $composer3.rememberedValue();
            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv = (Function2) new YearKt$RacePoster$splits$2$1(ref, book, null);
                $composer3.updateRememberedValue(value$iv);
                it$iv2 = value$iv;
            }
            $composer3.endReplaceGroup();
            State splits$delegate = SnapshotStateKt.produceState((Object) null, f, ref, (Function2) it$iv2, $composer3, ($dirty2 & 112) | 6 | ($dirty2 & 896));
            $composer2 = $composer3;
            BoxWithConstraintsKt.BoxWithConstraints(BackgroundKt.background-bw27NRU$default(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), ColorKt.Color(4278716424L), (Shape) null, 2, (Object) null), (Alignment) null, false, ComposableLambdaKt.rememberComposableLambda(-324819202, true, new C00441(scroll, function0, flight, accent, book, cover, function1, f, points, ref, function12, splits$delegate), $composer2, 54), $composer2, 3078, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.RacePoster.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    YearKt.RacePoster(book, f, ref, flight, function1, function12, function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<RaceKm> RacePoster$lambda$857(State<? extends List<RaceKm>> state) {
        Object thisObj$iv = state.getValue();
        return (List) thisObj$iv;
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.YearKt$RacePoster$1, reason: invalid class name and case insensitive filesystem */
    static final class C00441 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
        final /* synthetic */ long $accent;
        final /* synthetic */ RaceBook $book;
        final /* synthetic */ Function0<Unit> $close;
        final /* synthetic */ String $cover;
        final /* synthetic */ Finish $f;
        final /* synthetic */ TicketFlight $flight;
        final /* synthetic */ List<Offset> $points;
        final /* synthetic */ Function1<WeeklyRecord, Unit> $record;
        final /* synthetic */ SessionRef $ref;
        final /* synthetic */ ScrollState $scroll;
        final /* synthetic */ State<List<RaceKm>> $splits$delegate;
        final /* synthetic */ Function1<String, Unit> $zoom;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C00441(ScrollState scrollState, Function0<Unit> function0, TicketFlight ticketFlight, long j, RaceBook raceBook, String str, Function1<? super String, Unit> function1, Finish finish, List<Offset> list, SessionRef sessionRef, Function1<? super WeeklyRecord, Unit> function12, State<? extends List<RaceKm>> state) {
            super(3);
            this.$scroll = scrollState;
            this.$close = function0;
            this.$flight = ticketFlight;
            this.$accent = j;
            this.$book = raceBook;
            this.$cover = str;
            this.$zoom = function1;
            this.$f = finish;
            this.$points = list;
            this.$ref = sessionRef;
            this.$record = function12;
            this.$splits$delegate = state;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final androidx.compose.ui.geometry.Rect invoke$lambda$33$lambda$32$lambda$25(MutableState<androidx.compose.ui.geometry.Rect> mutableState) {
            State $this$getValue$iv = (State) mutableState;
            return (androidx.compose.ui.geometry.Rect) $this$getValue$iv.getValue();
        }

        /* JADX WARN: Removed duplicated region for block: B:100:0x07e6  */
        /* JADX WARN: Removed duplicated region for block: B:103:0x07f2  */
        /* JADX WARN: Removed duplicated region for block: B:104:0x07f8  */
        /* JADX WARN: Removed duplicated region for block: B:107:0x082b  */
        /* JADX WARN: Removed duplicated region for block: B:111:0x0841 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:115:0x09ae  */
        /* JADX WARN: Removed duplicated region for block: B:118:0x09ba  */
        /* JADX WARN: Removed duplicated region for block: B:119:0x09c0  */
        /* JADX WARN: Removed duplicated region for block: B:122:0x09f3  */
        /* JADX WARN: Removed duplicated region for block: B:126:0x0a09 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:130:0x0a64  */
        /* JADX WARN: Removed duplicated region for block: B:136:0x0a97  */
        /* JADX WARN: Removed duplicated region for block: B:140:0x0ab9  */
        /* JADX WARN: Removed duplicated region for block: B:146:0x0b0a  */
        /* JADX WARN: Removed duplicated region for block: B:147:0x0b0c  */
        /* JADX WARN: Removed duplicated region for block: B:149:0x0b0f  */
        /* JADX WARN: Removed duplicated region for block: B:153:0x0bbc A[LOOP:1: B:151:0x0bb6->B:153:0x0bbc, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:157:0x0c20  */
        /* JADX WARN: Removed duplicated region for block: B:178:0x0d75  */
        /* JADX WARN: Removed duplicated region for block: B:204:0x0fac  */
        /* JADX WARN: Removed duplicated region for block: B:280:0x13ad  */
        /* JADX WARN: Removed duplicated region for block: B:283:0x13bb  */
        /* JADX WARN: Removed duplicated region for block: B:287:0x13c9  */
        /* JADX WARN: Removed duplicated region for block: B:290:0x13d4  */
        /* JADX WARN: Removed duplicated region for block: B:293:0x13df  */
        /* JADX WARN: Removed duplicated region for block: B:308:0x141c  */
        /* JADX WARN: Removed duplicated region for block: B:309:0x141f  */
        /* JADX WARN: Removed duplicated region for block: B:325:0x14e3  */
        /* JADX WARN: Removed duplicated region for block: B:328:0x14ef  */
        /* JADX WARN: Removed duplicated region for block: B:329:0x14f5  */
        /* JADX WARN: Removed duplicated region for block: B:340:0x1583  */
        /* JADX WARN: Removed duplicated region for block: B:345:0x15a3  */
        /* JADX WARN: Removed duplicated region for block: B:351:0x15b3  */
        /* JADX WARN: Removed duplicated region for block: B:352:0x15b6  */
        /* JADX WARN: Removed duplicated region for block: B:355:0x165c  */
        /* JADX WARN: Removed duplicated region for block: B:358:0x1668  */
        /* JADX WARN: Removed duplicated region for block: B:359:0x166e  */
        /* JADX WARN: Removed duplicated region for block: B:35:0x024e  */
        /* JADX WARN: Removed duplicated region for block: B:370:0x1707  */
        /* JADX WARN: Removed duplicated region for block: B:375:0x1749  */
        /* JADX WARN: Removed duplicated region for block: B:378:0x1757  */
        /* JADX WARN: Removed duplicated region for block: B:379:0x175a  */
        /* JADX WARN: Removed duplicated region for block: B:385:0x1773  */
        /* JADX WARN: Removed duplicated region for block: B:387:0x1776  */
        /* JADX WARN: Removed duplicated region for block: B:388:0x177d  */
        /* JADX WARN: Removed duplicated region for block: B:38:0x025a  */
        /* JADX WARN: Removed duplicated region for block: B:391:0x17aa  */
        /* JADX WARN: Removed duplicated region for block: B:392:0x17ad  */
        /* JADX WARN: Removed duplicated region for block: B:395:0x17dc  */
        /* JADX WARN: Removed duplicated region for block: B:396:0x17df  */
        /* JADX WARN: Removed duplicated region for block: B:399:0x1822 A[LOOP:5: B:268:0x137e->B:399:0x1822, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:39:0x0260  */
        /* JADX WARN: Removed duplicated region for block: B:402:0x1867  */
        /* JADX WARN: Removed duplicated region for block: B:405:0x187f  */
        /* JADX WARN: Removed duplicated region for block: B:421:0x1965  */
        /* JADX WARN: Removed duplicated region for block: B:425:0x19b2  */
        /* JADX WARN: Removed duplicated region for block: B:42:0x0293  */
        /* JADX WARN: Removed duplicated region for block: B:442:0x1b19  */
        /* JADX WARN: Removed duplicated region for block: B:446:0x1b23  */
        /* JADX WARN: Removed duplicated region for block: B:449:0x1b93  */
        /* JADX WARN: Removed duplicated region for block: B:452:0x1b9f  */
        /* JADX WARN: Removed duplicated region for block: B:453:0x1ba3  */
        /* JADX WARN: Removed duplicated region for block: B:456:0x1bd1  */
        /* JADX WARN: Removed duplicated region for block: B:460:0x1be5 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:464:0x1c55  */
        /* JADX WARN: Removed duplicated region for block: B:46:0x02a9  */
        /* JADX WARN: Removed duplicated region for block: B:477:0x184c A[EDGE_INSN: B:477:0x184c->B:401:0x184c BREAK  A[LOOP:5: B:268:0x137e->B:399:0x1822], SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:490:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:50:0x034c  */
        /* JADX WARN: Removed duplicated region for block: B:54:0x035a A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:58:0x0439  */
        /* JADX WARN: Removed duplicated region for block: B:61:0x0445  */
        /* JADX WARN: Removed duplicated region for block: B:62:0x044b  */
        /* JADX WARN: Removed duplicated region for block: B:65:0x047e  */
        /* JADX WARN: Removed duplicated region for block: B:69:0x0494 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:73:0x0530  */
        /* JADX WARN: Removed duplicated region for block: B:74:0x0533  */
        /* JADX WARN: Removed duplicated region for block: B:77:0x0603  */
        /* JADX WARN: Removed duplicated region for block: B:81:0x0642  */
        /* JADX WARN: Removed duplicated region for block: B:85:0x064e A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:89:0x06a4  */
        /* JADX WARN: Removed duplicated region for block: B:93:0x06b0  */
        /* JADX WARN: Removed duplicated region for block: B:96:0x0732  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final void invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope r156, androidx.compose.runtime.Composer r157, int r158) {
            /*
                Method dump skipped, instructions count: 7257
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.C00441.invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope, androidx.compose.runtime.Composer, int):void");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Modifier raceDrift(Modifier $this$raceDrift, final ScrollState scroll, final int index, float depth, Composer $composer, int $changed, int i) {
        $composer.startReplaceGroup(-239600629);
        final float depth2 = (i & 4) != 0 ? 0.0f : depth;
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-239600629, $changed, -1, "explorer.raceDrift (Year.kt:4736)");
        }
        $composer.startReplaceGroup(1849434622);
        Object it$iv = $composer.rememberedValue();
        if (it$iv == Composer.Companion.getEmpty()) {
            Object value$iv = AnimatableKt.Animatable$default(scroll.getValue(), 0.0f, 2, (Object) null);
            $composer.updateRememberedValue(value$iv);
            it$iv = value$iv;
        }
        final Animatable lag = (Animatable) it$iv;
        $composer.endReplaceGroup();
        Integer numValueOf = Integer.valueOf(index);
        $composer.startReplaceGroup(-1746271574);
        boolean invalid$iv = (((($changed & 112) ^ 48) > 32 && $composer.changed(scroll)) || ($changed & 48) == 32) | $composer.changedInstance(lag) | (((($changed & 896) ^ 384) > 256 && $composer.changed(index)) || ($changed & 384) == 256);
        Object it$iv2 = $composer.rememberedValue();
        if (invalid$iv || it$iv2 == Composer.Companion.getEmpty()) {
            Object value$iv2 = (Function2) new YearKt$raceDrift$1$1(scroll, lag, index, null);
            $composer.updateRememberedValue(value$iv2);
            it$iv2 = value$iv2;
        }
        $composer.endReplaceGroup();
        EffectsKt.LaunchedEffect(scroll, numValueOf, (Function2) it$iv2, $composer, (($changed >> 3) & 14) | (($changed >> 3) & 112));
        $composer.startReplaceGroup(-1224400529);
        boolean invalid$iv2 = (((($changed & 112) ^ 48) > 32 && $composer.changed(scroll)) || ($changed & 48) == 32) | $composer.changedInstance(lag) | (((($changed & 896) ^ 384) > 256 && $composer.changed(index)) || ($changed & 384) == 256) | (((($changed & 7168) ^ 3072) > 2048 && $composer.changed(depth2)) || ($changed & 3072) == 2048);
        Object it$iv3 = $composer.rememberedValue();
        if (invalid$iv2 || it$iv3 == Composer.Companion.getEmpty()) {
            Object value$iv3 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$raceDrift$2$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                    invoke((GraphicsLayerScope) p1);
                    return Unit.INSTANCE;
                }

                public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                    Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                    float delta = (scroll.getValue() - ((Number) lag.getValue()).floatValue()) * (((index % 5) * 0.045f) + 0.13f);
                    int $this$dp$iv = index < 5 ? 21 : 10;
                    float limit = $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl($this$dp$iv));
                    $this$graphicsLayer.setTranslationY(RangesKt.coerceIn(delta, -limit, limit) + (Math.min(scroll.getValue(), $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(350))) * depth2));
                }
            };
            $composer.updateRememberedValue(value$iv3);
            it$iv3 = value$iv3;
        }
        $composer.endReplaceGroup();
        Modifier modifierGraphicsLayer = GraphicsLayerModifierKt.graphicsLayer($this$raceDrift, (Function1) it$iv3);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        $composer.endReplaceGroup();
        return modifierGraphicsLayer;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:92:0x03af  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.util.List<explorer.RaceKm> raceKm(explorer.Run r40) {
        /*
            Method dump skipped, instructions count: 957
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.raceKm(explorer.Run):java.util.List");
    }

    private static final String raceKm$mean(List<Sample> list, Function1<? super Sample, Double> function1) {
        String string;
        List<Sample> $this$mapNotNull$iv = list;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv$iv : $this$mapNotNull$iv) {
            Double dValid = valid((Double) function1.invoke((Sample) element$iv$iv$iv));
            if (dValid != null) {
                destination$iv$iv.add(dValid);
            }
        }
        List it = (List) destination$iv$iv;
        if (!(!it.isEmpty())) {
            it = null;
        }
        return (it == null || (string = Integer.valueOf(MathKt.roundToInt(CollectionsKt.averageOfDouble(it))).toString()) == null) ? "—" : string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<BibPoint> findPanel(Bitmap image) {
        float factor = Math.min(1.0f, 480.0f / Math.max(image.getWidth(), image.getHeight()));
        int w = Math.max(1, MathKt.roundToInt(image.getWidth() * factor));
        int h = Math.max(1, MathKt.roundToInt(image.getHeight() * factor));
        Bitmap small = Bitmap.createScaledBitmap(image, w, h, true);
        int[] pixels = new int[w * h];
        small.getPixels(pixels, 0, w, 0, 0, w, h);
        return BibKt.detectBib(w, h, pixels);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Path bibPath(List<BibPoint> list, float x, float y, float w, float h) {
        Path path = new Path();
        List<BibPoint> $this$forEachIndexed$iv = list;
        int i = 0;
        for (Object item$iv : $this$forEachIndexed$iv) {
            int index$iv = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            BibPoint p = (BibPoint) item$iv;
            float x2 = (p.getX() * w) + x;
            float y2 = (p.getY() * h) + y;
            if (i == 0) {
                path.moveTo(x2, y2);
            } else {
                path.lineTo(x2, y2);
            }
            i = index$iv;
        }
        path.close();
        return path;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String writeBib(File file, Bitmap source, List<BibPoint> list) {
        if (!BibKt.validBib(list)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        float w = source.getWidth();
        float h = source.getHeight();
        Iterator<T> it = list.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        BibPoint it2 = (BibPoint) it.next();
        float x = it2.getX();
        while (it.hasNext()) {
            BibPoint it3 = (BibPoint) it.next();
            x = Math.min(x, it3.getX());
        }
        float left = (float) Math.floor(x * w);
        Iterator<T> it4 = list.iterator();
        if (!it4.hasNext()) {
            throw new NoSuchElementException();
        }
        BibPoint it5 = (BibPoint) it4.next();
        float y = it5.getY();
        while (it4.hasNext()) {
            BibPoint it6 = (BibPoint) it4.next();
            y = Math.min(y, it6.getY());
        }
        float top = (float) Math.floor(y * h);
        Iterator<T> it7 = list.iterator();
        if (!it7.hasNext()) {
            throw new NoSuchElementException();
        }
        BibPoint it8 = (BibPoint) it7.next();
        float x2 = it8.getX();
        while (it7.hasNext()) {
            BibPoint it9 = (BibPoint) it7.next();
            x2 = Math.max(x2, it9.getX());
        }
        float width = ((float) Math.ceil(x2 * w)) - left;
        Iterator<T> it10 = list.iterator();
        if (!it10.hasNext()) {
            throw new NoSuchElementException();
        }
        BibPoint it11 = (BibPoint) it10.next();
        float y2 = it11.getY();
        while (it10.hasNext()) {
            BibPoint it12 = (BibPoint) it10.next();
            y2 = Math.max(y2, it12.getY());
        }
        float height = ((float) Math.ceil(y2 * h)) - top;
        Bitmap result = Bitmap.createBitmap(((int) width) + 4, ((int) height) + 4, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(result);
        canvas.translate(2.0f - left, 2.0f - top);
        Paint paint = new Paint(3);
        paint.setShader(new BitmapShader(source, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP));
        canvas.drawPath(bibPath(list, 0.0f, 0.0f, w, h), paint);
        OutputStream fileOutputStream = new FileOutputStream(file);
        BufferedOutputStream bufferedOutputStream = fileOutputStream instanceof BufferedOutputStream ? (BufferedOutputStream) fileOutputStream : new BufferedOutputStream(fileOutputStream, 8192);
        try {
            BufferedOutputStream it13 = bufferedOutputStream;
            if (!result.compress(Bitmap.CompressFormat.PNG, 100, it13)) {
                throw new IllegalStateException("Check failed.");
            }
            Unit unit = Unit.INSTANCE;
            CloseableKt.closeFinally(bufferedOutputStream, (Throwable) null);
            String name = file.getName();
            Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
            return name;
        } finally {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void BibEditor(final ColumnScope $this$BibEditor, final Bitmap image, final List<BibPoint> list, final Function1<? super List<BibPoint>, Unit> function1, Composer $composer, final int $changed) {
        Object it$iv;
        YearKt$BibEditor$1$1 value$iv;
        Function0 factory$iv$iv$iv;
        Composer $composer2 = $composer.startRestartGroup(96171596);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed($this$BibEditor) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changedInstance(image) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer2.changedInstance(list) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty |= $composer2.changedInstance(function1) ? 2048 : 1024;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 1171) == 1170 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(96171596, $dirty2, -1, "explorer.BibEditor (Year.kt:4829)");
            }
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv = $composer2.changed(image);
            Object it$iv2 = $composer2.rememberedValue();
            if (invalid$iv || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = list == null ? BibKt.bibBox(0.08f, 0.16f, 0.92f, 0.84f) : list;
                $composer2.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            final List initial = (List) it$iv2;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv2 = $composer2.changed(image);
            Object it$iv3 = $composer2.rememberedValue();
            if (invalid$iv2 || it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv3 = SnapshotStateKt.mutableStateOf$default(initial, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer2.updateRememberedValue(value$iv3);
                it$iv3 = value$iv3;
            }
            final MutableState points$delegate = (MutableState) it$iv3;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv3 = $composer2.changed(image);
            Object it$iv4 = $composer2.rememberedValue();
            if (invalid$iv3 || it$iv4 == Composer.Companion.getEmpty()) {
                Object value$iv4 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                $composer2.updateRememberedValue(value$iv4);
                it$iv4 = value$iv4;
            }
            final MutableState preview$delegate = (MutableState) it$iv4;
            $composer2.endReplaceGroup();
            final boolean valid = BibKt.validBib(BibEditor$lambda$876(points$delegate));
            $composer2.startReplaceGroup(1849434622);
            Object it$iv5 = $composer2.rememberedValue();
            if (it$iv5 == Composer.Companion.getEmpty()) {
                Object value$iv5 = AnimatableKt.Animatable$default(1.0f, 0.0f, 2, (Object) null);
                $composer2.updateRememberedValue(value$iv5);
                it$iv5 = value$iv5;
            }
            final Animatable scale = (Animatable) it$iv5;
            $composer2.endReplaceGroup();
            Boolean boolValueOf = Boolean.valueOf(BibEditor$lambda$879(preview$delegate));
            $composer2.startReplaceGroup(-1633490746);
            boolean invalid$iv4 = $composer2.changed(preview$delegate) | $composer2.changedInstance(scale);
            Object it$iv6 = $composer2.rememberedValue();
            if (invalid$iv4 || it$iv6 == Composer.Companion.getEmpty()) {
                it$iv = null;
                value$iv = new YearKt$BibEditor$1$1(scale, preview$delegate, null);
                $composer2.updateRememberedValue(value$iv);
            } else {
                value$iv = it$iv6;
                it$iv = null;
            }
            $composer2.endReplaceGroup();
            EffectsKt.LaunchedEffect(boolValueOf, (Function2) value$iv, $composer2, 0);
            m118LabelT042LqI(BibEditor$lambda$879(preview$delegate) ? "Check the transparent edges before saving." : !valid ? "The edges cross. Drag the handles apart." : list == null ? "No clear outline found. Drag the dots around your bib." : "Drag the corners and edge dots to refine the outline.", 14.0f, valid ? Color.Companion.getLightGray-0d7_KjU() : palette.get(1).unbox-impl(), null, false, $composer2, 48, 24);
            Modifier modifier = PaddingKt.padding-3ABfNKs(ColumnScope.weight$default($this$BibEditor, SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 1.0f, false, 2, (Object) null), Dp.constructor-impl(14));
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv5 = $composer2.changedInstance(scale);
            Object it$iv7 = $composer2.rememberedValue();
            if (invalid$iv5 || it$iv7 == Composer.Companion.getEmpty()) {
                Object value$iv6 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$BibEditor$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((GraphicsLayerScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        $this$graphicsLayer.setScaleX(((Number) scale.getValue()).floatValue());
                        $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
                    }
                };
                $composer2.updateRememberedValue(value$iv6);
                it$iv7 = value$iv6;
            }
            $composer2.endReplaceGroup();
            Modifier modifierGraphicsLayer = GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) it$iv7);
            Boolean boolValueOf2 = Boolean.valueOf(BibEditor$lambda$879(preview$delegate));
            $composer2.startReplaceGroup(-1746271574);
            boolean invalid$iv6 = $composer2.changed(preview$delegate) | $composer2.changedInstance(image) | $composer2.changed(points$delegate);
            Object it$iv8 = $composer2.rememberedValue();
            if (invalid$iv6 || it$iv8 == Composer.Companion.getEmpty()) {
                Object value$iv7 = (PointerInputEventHandler) new PointerInputEventHandler() { // from class: explorer.YearKt$BibEditor$3$1
                    public final Object invoke(PointerInputScope $this$pointerInput, Continuation<? super Unit> continuation) {
                        if (YearKt.BibEditor$lambda$879(preview$delegate)) {
                            return Unit.INSTANCE;
                        }
                        long arg0$iv = $this$pointerInput.getSize-YbymL2g();
                        long arg0$iv2 = $this$pointerInput.getSize-YbymL2g();
                        float k = Math.min(((int) (arg0$iv >> 32)) / image.getWidth(), ((int) (arg0$iv2 & 4294967295L)) / image.getHeight());
                        final float w = image.getWidth() * k;
                        final float h = image.getHeight() * k;
                        long arg0$iv3 = $this$pointerInput.getSize-YbymL2g();
                        float f = 2;
                        final float x = (((int) (arg0$iv3 >> 32)) - w) / f;
                        long arg0$iv4 = $this$pointerInput.getSize-YbymL2g();
                        final float y = (((int) (4294967295L & arg0$iv4)) - h) / f;
                        final Ref.IntRef handle = new Ref.IntRef();
                        handle.element = -1;
                        final MutableState<List<BibPoint>> mutableState = points$delegate;
                        Function1<Offset, Unit> function12 = new Function1<Offset, Unit>() { // from class: explorer.YearKt$BibEditor$3$1.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                                m140invokek4lQ0M(((Offset) p1).unbox-impl());
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke-k-4lQ0M, reason: not valid java name */
                            public final void m140invokek4lQ0M(long pos) {
                                Ref.IntRef intRef;
                                Object obj;
                                Ref.IntRef intRef2 = handle;
                                Iterable $this$minByOrNull$iv = CollectionsKt.getIndices(YearKt.BibEditor$lambda$876(mutableState));
                                float f2 = w;
                                float f3 = x;
                                float f4 = h;
                                float f5 = y;
                                MutableState<List<BibPoint>> mutableState2 = mutableState;
                                Iterator iterator$iv = $this$minByOrNull$iv.iterator();
                                if (iterator$iv.hasNext()) {
                                    Object minElem$iv = iterator$iv.next();
                                    if (iterator$iv.hasNext()) {
                                        int i = ((Number) minElem$iv).intValue();
                                        intRef = intRef2;
                                        int bits$iv$iv$iv = (int) (pos >> 32);
                                        int bits$iv$iv$iv2 = (int) (pos & 4294967295L);
                                        float minValue$iv = (float) Math.hypot(((((BibPoint) YearKt.BibEditor$lambda$876(mutableState2).get(i)).getX() * f2) + f3) - Float.intBitsToFloat(bits$iv$iv$iv), ((((BibPoint) YearKt.BibEditor$lambda$876(mutableState2).get(i)).getY() * f4) + f5) - Float.intBitsToFloat(bits$iv$iv$iv2));
                                        while (true) {
                                            Object e$iv = iterator$iv.next();
                                            int i2 = ((Number) e$iv).intValue();
                                            float x2 = (((BibPoint) YearKt.BibEditor$lambda$876(mutableState2).get(i2)).getX() * f2) + f3;
                                            float f6 = f2;
                                            float f7 = f3;
                                            int bits$iv$iv$iv3 = (int) (pos >> 32);
                                            float f8 = f4;
                                            int bits$iv$iv$iv4 = (int) (pos & 4294967295L);
                                            float v$iv = (float) Math.hypot(x2 - Float.intBitsToFloat(bits$iv$iv$iv3), ((((BibPoint) YearKt.BibEditor$lambda$876(mutableState2).get(i2)).getY() * f4) + f5) - Float.intBitsToFloat(bits$iv$iv$iv4));
                                            if (Float.compare(minValue$iv, v$iv) > 0) {
                                                minValue$iv = v$iv;
                                                minElem$iv = e$iv;
                                            }
                                            if (!iterator$iv.hasNext()) {
                                                break;
                                            }
                                            f4 = f8;
                                            f2 = f6;
                                            f3 = f7;
                                        }
                                        obj = minElem$iv;
                                    } else {
                                        intRef = intRef2;
                                        obj = minElem$iv;
                                    }
                                } else {
                                    obj = null;
                                    intRef = intRef2;
                                }
                                Integer num = (Integer) obj;
                                intRef.element = num != null ? num.intValue() : -1;
                            }
                        };
                        final MutableState<List<BibPoint>> mutableState2 = points$delegate;
                        Object objDetectDragGestures$default = DragGestureDetectorKt.detectDragGestures$default($this$pointerInput, function12, (Function0) null, (Function0) null, new Function2<PointerInputChange, Offset, Unit>() { // from class: explorer.YearKt$BibEditor$3$1.2
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(2);
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                                m141invokeUv8p0NA((PointerInputChange) p1, ((Offset) p2).unbox-impl());
                                return Unit.INSTANCE;
                            }

                            /* renamed from: invoke-Uv8p0NA, reason: not valid java name */
                            public final void m141invokeUv8p0NA(PointerInputChange pointerInputChange, long delta) {
                                Intrinsics.checkNotNullParameter(pointerInputChange, "<unused var>");
                                if (handle.element >= 0) {
                                    List next = CollectionsKt.toMutableList(YearKt.BibEditor$lambda$876(mutableState2));
                                    BibPoint old = (BibPoint) next.get(handle.element);
                                    int bits$iv$iv$iv = (int) (delta >> 32);
                                    int bits$iv$iv$iv2 = (int) (4294967295L & delta);
                                    BibPoint p = new BibPoint(RangesKt.coerceIn(old.getX() + (Float.intBitsToFloat(bits$iv$iv$iv) / w), 0.0f, 1.0f), RangesKt.coerceIn(old.getY() + (Float.intBitsToFloat(bits$iv$iv$iv2) / h), 0.0f, 1.0f));
                                    next.set(handle.element, p);
                                    if (handle.element % 2 == 0) {
                                        Iterator it = CollectionsKt.listOf(new Integer[]{Integer.valueOf((handle.element + 7) % 8), Integer.valueOf((handle.element + 1) % 8)}).iterator();
                                        while (it.hasNext()) {
                                            int j = ((Number) it.next()).intValue();
                                            BibPoint m = (BibPoint) next.get(j);
                                            next.set(j, new BibPoint(RangesKt.coerceIn(m.getX() + ((p.getX() - old.getX()) * 0.5f), 0.0f, 1.0f), RangesKt.coerceIn(m.getY() + ((p.getY() - old.getY()) * 0.5f), 0.0f, 1.0f)));
                                        }
                                    }
                                    mutableState2.setValue(next);
                                }
                            }
                        }, continuation, 6, (Object) null);
                        return objDetectDragGestures$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDetectDragGestures$default : Unit.INSTANCE;
                    }
                };
                $composer2.updateRememberedValue(value$iv7);
                it$iv8 = value$iv7;
            }
            $composer2.endReplaceGroup();
            Modifier modifierPointerInput = SuspendingPointerInputFilterKt.pointerInput(modifierGraphicsLayer, image, boolValueOf2, (PointerInputEventHandler) it$iv8);
            $composer2.startReplaceGroup(-1224400529);
            boolean invalid$iv7 = $composer2.changedInstance(image) | $composer2.changed(points$delegate) | $composer2.changed(preview$delegate) | $composer2.changed(valid);
            Object it$iv9 = $composer2.rememberedValue();
            if (invalid$iv7 || it$iv9 == Composer.Companion.getEmpty()) {
                Object value$iv8 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$BibEditor$4$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        float y;
                        float x;
                        float h;
                        RectF bounds;
                        Rect rect;
                        Paint paint;
                        char c;
                        int row;
                        int i;
                        DrawScope drawScope = $this$Canvas;
                        Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                        float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv) / image.getWidth();
                        long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv2 = (int) (arg0$iv2 & 4294967295L);
                        float k = Math.min(fIntBitsToFloat, Float.intBitsToFloat(bits$iv$iv$iv2) / image.getHeight());
                        float w = k * image.getWidth();
                        float h2 = k * image.getHeight();
                        long arg0$iv3 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv3 = (int) (arg0$iv3 >> 32);
                        float f = 2;
                        float x2 = (Float.intBitsToFloat(bits$iv$iv$iv3) - w) / f;
                        long arg0$iv4 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv4 = (int) (arg0$iv4 & 4294967295L);
                        float y2 = (Float.intBitsToFloat(bits$iv$iv$iv4) - h2) / f;
                        Path path = YearKt.bibPath(YearKt.BibEditor$lambda$876(points$delegate), x2, y2, w, h2);
                        Canvas c2 = AndroidCanvas_androidKt.getNativeCanvas($this$Canvas.getDrawContext().getCanvas());
                        Paint paint2 = new Paint(3);
                        RectF bounds2 = new RectF(x2, y2, x2 + w, y2 + h2);
                        if (YearKt.BibEditor$lambda$879(preview$delegate)) {
                            float step = drawScope.toPx-0680j_4(Dp.constructor-impl(13));
                            long arg0$iv5 = $this$Canvas.getSize-NH-jbRc();
                            RectF bounds3 = bounds2;
                            int bits$iv$iv$iv5 = (int) (arg0$iv5 & 4294967295L);
                            int iIntBitsToFloat = (int) (Float.intBitsToFloat(bits$iv$iv$iv5) / step);
                            if (0 <= iIntBitsToFloat) {
                                int row2 = 0;
                                while (true) {
                                    long arg0$iv6 = $this$Canvas.getSize-NH-jbRc();
                                    paint = paint2;
                                    int bits$iv$iv$iv6 = (int) (arg0$iv6 >> 32);
                                    int iIntBitsToFloat2 = (int) (Float.intBitsToFloat(bits$iv$iv$iv6) / step);
                                    if (0 <= iIntBitsToFloat2) {
                                        int col = 0;
                                        while (true) {
                                            c = 2;
                                            paint.setColor((row2 + col) % 2 == 0 ? -13619148 : -14540251);
                                            y = y2;
                                            h = h2;
                                            row = row2;
                                            i = iIntBitsToFloat;
                                            x = x2;
                                            bounds = bounds3;
                                            c2.drawRect(col * step, row2 * step, (col + 1) * step, (row2 + 1) * step, paint);
                                            if (col == iIntBitsToFloat2) {
                                                break;
                                            }
                                            col++;
                                            row2 = row;
                                            bounds3 = bounds;
                                            iIntBitsToFloat = i;
                                            y2 = y;
                                            x2 = x;
                                            h2 = h;
                                        }
                                    } else {
                                        y = y2;
                                        x = x2;
                                        h = h2;
                                        bounds = bounds3;
                                        c = 2;
                                        row = row2;
                                        i = iIntBitsToFloat;
                                    }
                                    if (row == i) {
                                        break;
                                    }
                                    row2 = row + 1;
                                    bounds3 = bounds;
                                    iIntBitsToFloat = i;
                                    y2 = y;
                                    x2 = x;
                                    h2 = h;
                                    paint2 = paint;
                                }
                                paint2 = paint;
                                rect = null;
                            } else {
                                y = y2;
                                x = x2;
                                h = h2;
                                bounds = bounds3;
                                rect = null;
                            }
                        } else {
                            y = y2;
                            x = x2;
                            h = h2;
                            bounds = bounds2;
                            paint2.setAlpha(84);
                            rect = null;
                            c2.drawBitmap(image, (Rect) null, bounds, paint2);
                        }
                        paint2.setAlpha(255);
                        c2.save();
                        c2.clipPath(path);
                        c2.drawBitmap(image, rect, bounds, paint2);
                        c2.restore();
                        if (YearKt.BibEditor$lambda$879(preview$delegate)) {
                            return;
                        }
                        paint2.setStyle(Paint.Style.STROKE);
                        paint2.setStrokeWidth(drawScope.toPx-0680j_4(Dp.constructor-impl(2)));
                        paint2.setColor(valid ? -8410 : -43232);
                        c2.drawPath(path, paint2);
                        Iterable $this$forEachIndexed$iv = YearKt.BibEditor$lambda$876(points$delegate);
                        int index$iv = 0;
                        for (Object item$iv : $this$forEachIndexed$iv) {
                            int index$iv2 = index$iv + 1;
                            if (index$iv < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            BibPoint p = (BibPoint) item$iv;
                            int i2 = index$iv;
                            float x$iv = x + (p.getX() * w);
                            float y$iv = y + (p.getY() * h);
                            long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                            long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                            long pos = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                            Paint paint3 = paint2;
                            Canvas c3 = c2;
                            Path path2 = path;
                            float y3 = y;
                            RectF bounds4 = bounds;
                            DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, Color.Companion.getBlack-0d7_KjU(), drawScope.toPx-0680j_4(Dp.constructor-impl(9)), pos, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                            DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, i2 % 2 == 0 ? ((Color) YearKt.palette.get(0)).unbox-impl() : Color.Companion.getWhite-0d7_KjU(), drawScope.toPx-0680j_4(Dp.constructor-impl(6)), pos, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                            drawScope = $this$Canvas;
                            w = w;
                            index$iv = index$iv2;
                            y = y3;
                            paint2 = paint3;
                            c2 = c3;
                            path = path2;
                            bounds = bounds4;
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv8);
                it$iv9 = value$iv8;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifierPointerInput, (Function1) it$iv9, $composer2, 0);
            Modifier modifier$iv = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getSpaceBetween();
            ComposerKt.sourceInformationMarkerStart($composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getTop();
            MeasurePolicy measurePolicy$iv = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer2, ((54 >> 3) & 14) | ((54 >> 3) & 112));
            int $changed$iv$iv = (54 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv);
            Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i2 = ((54 >> 6) & 112) | 6;
            if (BibEditor$lambda$879(preview$delegate)) {
                $composer2.startReplaceGroup(-1338815104);
                long j = palette.get(0).unbox-impl();
                Modifier modifier2 = Modifier.Companion;
                $composer2.startReplaceGroup(5004770);
                boolean invalid$iv8 = $composer2.changed(preview$delegate);
                Object it$iv10 = $composer2.rememberedValue();
                if (invalid$iv8 || it$iv10 == Composer.Companion.getEmpty()) {
                    Object value$iv9 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$BibEditor$5$1$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(0);
                        }

                        public /* bridge */ /* synthetic */ Object invoke() {
                            m142invoke();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: collision with other method in class */
                        public final void m142invoke() {
                            YearKt.BibEditor$lambda$880(preview$delegate, false);
                        }
                    };
                    $composer2.updateRememberedValue(value$iv9);
                    it$iv10 = value$iv9;
                }
                $composer2.endReplaceGroup();
                m118LabelT042LqI("Adjust outline", 16.0f, j, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier2, false, (String) null, (Role) null, (Function0) it$iv10, 7, (Object) null), Dp.constructor-impl(14)), false, $composer2, 54, 16);
                $composer2.endReplaceGroup();
            } else {
                $composer2.startReplaceGroup(1446509890);
                long j2 = Color.Companion.getWhite-0d7_KjU();
                Modifier modifier3 = Modifier.Companion;
                $composer2.startReplaceGroup(-1633490746);
                boolean invalid$iv9 = $composer2.changed(points$delegate) | $composer2.changedInstance(initial);
                Object it$iv11 = $composer2.rememberedValue();
                if (invalid$iv9 || it$iv11 == Composer.Companion.getEmpty()) {
                    Object value$iv10 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$BibEditor$5$2$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(0);
                        }

                        public /* bridge */ /* synthetic */ Object invoke() {
                            m143invoke();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: collision with other method in class */
                        public final void m143invoke() {
                            points$delegate.setValue(initial);
                        }
                    };
                    $composer2.updateRememberedValue(value$iv10);
                    it$iv11 = value$iv10;
                }
                $composer2.endReplaceGroup();
                m118LabelT042LqI("Reset", 16.0f, j2, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier3, false, (String) null, (Role) null, (Function0) it$iv11, 7, (Object) null), Dp.constructor-impl(14)), false, $composer2, 438, 16);
                long j3 = Color.Companion.getWhite-0d7_KjU();
                Modifier modifier4 = Modifier.Companion;
                $composer2.startReplaceGroup(5004770);
                boolean invalid$iv10 = $composer2.changed(points$delegate);
                Object it$iv12 = $composer2.rememberedValue();
                if (invalid$iv10 || it$iv12 == Composer.Companion.getEmpty()) {
                    Object value$iv11 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$BibEditor$5$3$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(0);
                        }

                        public /* bridge */ /* synthetic */ Object invoke() {
                            m144invoke();
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: collision with other method in class */
                        public final void m144invoke() {
                            points$delegate.setValue(BibKt.bibBox(0.0f, 0.0f, 1.0f, 1.0f));
                        }
                    };
                    $composer2.updateRememberedValue(value$iv11);
                    it$iv12 = value$iv11;
                }
                $composer2.endReplaceGroup();
                m118LabelT042LqI("Full photo", 16.0f, j3, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifier4, false, (String) null, (Role) null, (Function0) it$iv12, 7, (Object) null), Dp.constructor-impl(14)), false, $composer2, 438, 16);
                $composer2.endReplaceGroup();
            }
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            String str = BibEditor$lambda$879(preview$delegate) ? "USE BIB" : "PREVIEW CUTOUT";
            $composer2.startReplaceGroup(-1224400529);
            boolean invalid$iv11 = $composer2.changed(valid) | $composer2.changed(preview$delegate) | (($dirty2 & 7168) == 2048) | $composer2.changed(points$delegate);
            Object it$iv13 = $composer2.rememberedValue();
            if (invalid$iv11 || it$iv13 == Composer.Companion.getEmpty()) {
                Object value$iv12 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$BibEditor$6$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m145invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m145invoke() {
                        if (valid) {
                            if (YearKt.BibEditor$lambda$879(preview$delegate)) {
                                function1.invoke(YearKt.BibEditor$lambda$876(points$delegate));
                            } else {
                                YearKt.BibEditor$lambda$880(preview$delegate, true);
                            }
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv12);
                it$iv13 = value$iv12;
            }
            $composer2.endReplaceGroup();
            GoalAction(str, (Function0) it$iv13, $composer2, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.BibEditor.7
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i3) {
                    YearKt.BibEditor($this$BibEditor, image, list, function1, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List<BibPoint> BibEditor$lambda$876(MutableState<List<BibPoint>> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (List) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean BibEditor$lambda$879(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void BibEditor$lambda$880(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final RaceGlass addRaceGlass() {
        Bitmap b = Bitmap.createBitmap(720, 900, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        Paint p = new Paint(1);
        p.setShader(new RadialGradient(360.0f, 380.0f, 550.0f, -9934735, -15329767, Shader.TileMode.CLAMP));
        c.drawRoundRect(new RectF(0.0f, 0.0f, 720.0f, 900.0f), 91.0f, 91.0f, p);
        p.setShader(null);
        p.setColor(-38884);
        c.drawCircle(360.0f, 390.0f, 100.0f, p);
        p.setColor(-1);
        p.setStrokeWidth(12.0f);
        c.drawLine(310.0f, 390.0f, 410.0f, 390.0f, p);
        c.drawLine(360.0f, 340.0f, 360.0f, 440.0f, p);
        p.setTextSize(52.0f);
        p.setFakeBoldText(true);
        p.setTextAlign(Paint.Align.CENTER);
        c.drawText("ADD RACE", 360.0f, 600.0f, p);
        Intrinsics.checkNotNull(b);
        return new RaceGlass(b);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String eventKind(Finish $this$eventKind) {
        String it = $this$eventKind.getCategory();
        if (it != null) {
            return it;
        }
        String it2 = $this$eventKind.getName();
        Locale locale = Locale.US;
        Intrinsics.checkNotNullExpressionValue(locale, "US");
        String title = it2.toUpperCase(locale);
        Intrinsics.checkNotNullExpressionValue(title, "toUpperCase(...)");
        boolean z = false;
        if (StringsKt.contains$default(title, "HALF MARATHON", false, 2, (Object) null) || StringsKt.contains$default(title, "HALF-MARATHON", false, 2, (Object) null)) {
            return "HM";
        }
        double km = $this$eventKind.getKm();
        if (4.75d <= km && km <= 5.25d) {
            return "5K";
        }
        double km2 = $this$eventKind.getKm();
        if (9.5d <= km2 && km2 <= 10.5d) {
            return "10K";
        }
        double km3 = $this$eventKind.getKm();
        if (20.04d <= km3 && km3 <= 22.16d) {
            return "HM";
        }
        double km4 = $this$eventKind.getKm();
        if (40.08d <= km4 && km4 <= 44.31d) {
            z = true;
        }
        return z ? "FM" : "Other";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:101:0x04ba  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x04c6 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:109:0x05f7  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x0603  */
    /* JADX WARN: Removed duplicated region for block: B:113:0x0609  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x063a  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0650 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:124:0x0716  */
    /* JADX WARN: Removed duplicated region for block: B:86:0x03e8  */
    /* JADX WARN: Removed duplicated region for block: B:89:0x03f4  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x03fa  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x042d  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0443  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void RaceSummary(final explorer.RaceBook r79, androidx.compose.runtime.Composer r80, final int r81) {
        /*
            Method dump skipped, instructions count: 1843
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.RaceSummary(explorer.RaceBook, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:101:0x024b  */
    /* JADX WARN: Removed duplicated region for block: B:102:0x0287  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x02ba  */
    /* JADX WARN: Removed duplicated region for block: B:106:0x02bc  */
    /* JADX WARN: Removed duplicated region for block: B:113:0x02d1  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x02ec  */
    /* JADX WARN: Removed duplicated region for block: B:117:0x02f5  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0318  */
    /* JADX WARN: Removed duplicated region for block: B:127:0x032e  */
    /* JADX WARN: Removed duplicated region for block: B:130:0x03aa  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void TicketField(final java.lang.String r64, final java.lang.String r65, final java.lang.String r66, final androidx.compose.ui.Modifier r67, boolean r68, final kotlin.jvm.functions.Function1<? super java.lang.String, kotlin.Unit> r69, androidx.compose.runtime.Composer r70, final int r71, final int r72) {
        /*
            Method dump skipped, instructions count: 975
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.TicketField(java.lang.String, java.lang.String, java.lang.String, androidx.compose.ui.Modifier, boolean, kotlin.jvm.functions.Function1, androidx.compose.runtime.Composer, int, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Perforation(Composer $composer, final int $changed) {
        Composer $composer2 = $composer.startRestartGroup(-1596232471);
        if ($changed == 0 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1596232471, $changed, -1, "explorer.Perforation (Year.kt:5013)");
            }
            Modifier modifier = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(24));
            $composer2.startReplaceGroup(1849434622);
            Object it$iv = $composer2.rememberedValue();
            if (it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$Perforation$1$1
                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        float r = $this$Canvas.toPx-0680j_4(Dp.constructor-impl(11));
                        long j = Color.Companion.getBlack-0d7_KjU();
                        long arg0$iv = $this$Canvas.getCenter-F1C5BW0();
                        int bits$iv$iv$iv = (int) (arg0$iv & 4294967295L);
                        float y$iv = Float.intBitsToFloat(bits$iv$iv$iv);
                        long v1$iv$iv = Float.floatToRawIntBits(0.0f);
                        long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                        DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, j, r, Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                        long j2 = Color.Companion.getBlack-0d7_KjU();
                        long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv2 = (int) (arg0$iv2 >> 32);
                        float x$iv = Float.intBitsToFloat(bits$iv$iv$iv2);
                        long arg0$iv3 = $this$Canvas.getCenter-F1C5BW0();
                        int bits$iv$iv$iv3 = (int) (arg0$iv3 & 4294967295L);
                        float y$iv2 = Float.intBitsToFloat(bits$iv$iv$iv3);
                        long v1$iv$iv2 = Float.floatToRawIntBits(x$iv);
                        long v2$iv$iv2 = Float.floatToRawIntBits(y$iv2);
                        DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, j2, r, Offset.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                        float step = $this$Canvas.toPx-0680j_4(Dp.constructor-impl(8));
                        float f = 2;
                        float x = r * f;
                        while (true) {
                            long arg0$iv4 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv4 = (int) (arg0$iv4 >> 32);
                            if (x >= Float.intBitsToFloat(bits$iv$iv$iv4) - (r * f)) {
                                return;
                            }
                            long jColor = ColorKt.Color(4288322208L);
                            long arg0$iv5 = $this$Canvas.getCenter-F1C5BW0();
                            int bits$iv$iv$iv5 = (int) (arg0$iv5 & 4294967295L);
                            float y$iv3 = Float.intBitsToFloat(bits$iv$iv$iv5);
                            long v1$iv$iv3 = Float.floatToRawIntBits(x);
                            long v2$iv$iv3 = Float.floatToRawIntBits(y$iv3);
                            long j3 = Offset.constructor-impl((v1$iv$iv3 << 32) | (v2$iv$iv3 & 4294967295L));
                            float x$iv2 = x + (0.52f * step);
                            long arg0$iv6 = $this$Canvas.getCenter-F1C5BW0();
                            int bits$iv$iv$iv6 = (int) (arg0$iv6 & 4294967295L);
                            float y$iv4 = Float.intBitsToFloat(bits$iv$iv$iv6);
                            long v1$iv$iv4 = Float.floatToRawIntBits(x$iv2);
                            long v2$iv$iv4 = Float.floatToRawIntBits(y$iv4);
                            DrawScope.drawLine-NGM6Ib0$default($this$Canvas, jColor, j3, Offset.constructor-impl((v1$iv$iv4 << 32) | (v2$iv$iv4 & 4294967295L)), $this$Canvas.toPx-0680j_4(Dp.constructor-impl(1)), 0, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 496, (Object) null);
                            x += step;
                            f = f;
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifier, (Function1) it$iv, $composer2, 54);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.Perforation.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    YearKt.Perforation(composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:60:0x01e9  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x01ec  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x01f0  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x0292  */
    /* JADX WARN: Removed duplicated region for block: B:86:0x045b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void TicketBib(final explorer.RaceBook r61, final java.lang.String r62, final kotlin.jvm.functions.Function0<kotlin.Unit> r63, androidx.compose.runtime.Composer r64, final int r65) {
        /*
            Method dump skipped, instructions count: 1135
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.TicketBib(explorer.RaceBook, java.lang.String, kotlin.jvm.functions.Function0, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void TicketBarcode(final Instant link, final Function0<Unit> function0, Composer $composer, final int $changed) {
        Function0 factory$iv$iv$iv;
        Composer $composer2 = $composer.startRestartGroup(-559048725);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changedInstance(link) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changedInstance(function0) ? 32 : 16;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 19) == 18 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-559048725, $dirty2, -1, "explorer.TicketBarcode (Year.kt:5053)");
            }
            final boolean linked = link != null;
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv = $composer2.changed(link);
            Object it$iv = $composer2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Random random = new Random(link != null ? link.toEpochMilli() : 97L);
                ArrayList arrayList = new ArrayList(105);
                int i = 0;
                for (int i2 = 105; i < i2; i2 = 105) {
                    arrayList.add(Integer.valueOf(random.nextInt(4) + 1));
                    i++;
                }
                ArrayList value$iv = arrayList;
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            final List widths = (List) it$iv;
            $composer2.endReplaceGroup();
            Modifier modifier$iv$iv = PaddingKt.padding-VpY3zN4(ClickableKt.clickable-XHw0xAI$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), false, (String) null, Role.box-impl(Role.Companion.getButton-o7Vup1c()), function0, 3, (Object) null), Dp.constructor-impl(24), Dp.constructor-impl(9));
            Alignment.Horizontal centerHorizontally = Alignment.Companion.getCenterHorizontally();
            Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(9));
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(vertical, centerHorizontally, $composer2, ((432 >> 3) & 14) | ((432 >> 3) & 112));
            int $changed$iv$iv = (432 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap localMap$iv$iv = $composer2.getCurrentCompositionLocalMap();
            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer2, modifier$iv$iv);
            Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.createNode(factory$iv$iv$iv);
            } else {
                factory$iv$iv$iv = factory$iv$iv$iv2;
                $composer2.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer2);
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
            int i3 = ($changed$iv$iv$iv >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i4 = ((432 >> 6) & 112) | 6;
            m118LabelT042LqI(linked ? "Samsung Health linked  ·  Change run" : "Tap to link a Samsung Health run", 13.0f, ticketGray, null, false, $composer2, 432, 24);
            Modifier modifier = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(66));
            $composer2.startReplaceGroup(-1633490746);
            boolean invalid$iv2 = $composer2.changedInstance(widths) | $composer2.changed(linked);
            Object it$iv2 = $composer2.rememberedValue();
            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$TicketBarcode$1$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        int v;
                        boolean z;
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                        float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv);
                        Iterable $this$fold$iv = widths;
                        int accumulator$iv = 0;
                        for (Object element$iv : $this$fold$iv) {
                            int total = accumulator$iv;
                            accumulator$iv = total + ((Number) element$iv).intValue();
                        }
                        float step = fIntBitsToFloat / accumulator$iv;
                        Iterable $this$forEachIndexed$iv = widths;
                        boolean z2 = linked;
                        int index$iv = 0;
                        float x = 0.0f;
                        for (Object item$iv : $this$forEachIndexed$iv) {
                            int index$iv2 = index$iv + 1;
                            if (index$iv < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            int v2 = ((Number) item$iv).intValue();
                            int i5 = index$iv;
                            if (i5 % 2 == 0) {
                                long jColor = z2 ? YearKt.ticketOrange : ColorKt.Color(4286743179L);
                                float x$iv = x;
                                long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                                long v2$iv$iv = Float.floatToRawIntBits(0.0f);
                                long j = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                                float y$iv = v2;
                                float width$iv = y$iv * step;
                                long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                                int bits$iv$iv$iv2 = (int) (arg0$iv2 & 4294967295L);
                                float height$iv = Float.intBitsToFloat(bits$iv$iv$iv2);
                                long v1$iv$iv2 = Float.floatToRawIntBits(width$iv);
                                long v2$iv$iv2 = Float.floatToRawIntBits(height$iv);
                                v = v2;
                                z = z2;
                                DrawScope.drawRect-n-J9OG0$default($this$Canvas, jColor, j, Size.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                            } else {
                                v = v2;
                                z = z2;
                            }
                            x += v * step;
                            index$iv = index$iv2;
                            z2 = z;
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifier, (Function1) it$iv2, $composer2, 6);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.TicketBarcode.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i5) {
                    YearKt.TicketBarcode(link, function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void TrainingSections(final PagerState pager, final boolean enabled, Composer $composer, final int $changed) {
        Composer $composer2 = $composer.startRestartGroup(357553274);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(pager) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(enabled) ? 32 : 16;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 19) == 18 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(357553274, $dirty2, -1, "explorer.TrainingSections (Year.kt:5079)");
            }
            ComposerKt.sourceInformationMarkerStart($composer2, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart($composer2, -954203484, "CC(remember):Effects.kt#9igjgp");
            Object it$iv$iv = $composer2.rememberedValue();
            if (it$iv$iv == Composer.Companion.getEmpty()) {
                Object value$iv$iv = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, $composer2);
                $composer2.updateRememberedValue(value$iv$iv);
                it$iv$iv = value$iv$iv;
            }
            final CoroutineScope scope = (CoroutineScope) it$iv$iv;
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            BoxWithConstraintsKt.BoxWithConstraints(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), Alignment.Companion.getCenter(), false, ComposableLambdaKt.rememberComposableLambda(1835780324, true, new Function3<BoxWithConstraintsScope, Composer, Integer, Unit>() { // from class: explorer.YearKt.TrainingSections.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(3);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                    invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(BoxWithConstraintsScope $this$BoxWithConstraints, Composer $composer3, int $changed2) {
                    Intrinsics.checkNotNullParameter($this$BoxWithConstraints, "$this$BoxWithConstraints");
                    int $dirty3 = $changed2;
                    if (($changed2 & 6) == 0) {
                        $dirty3 |= $composer3.changed($this$BoxWithConstraints) ? 4 : 2;
                    }
                    int $dirty4 = $dirty3;
                    if (($dirty4 & 19) == 18 && $composer3.getSkipping()) {
                        $composer3.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1835780324, $dirty4, -1, "explorer.TrainingSections.<anonymous> (Year.kt:5082)");
                    }
                    Dp dp = Dp.box-impl(Dp.constructor-impl(104));
                    float arg0$iv = $this$BoxWithConstraints.getMaxWidth-D9Ej5fM();
                    float slot = ComparisonsKt.minOf(dp, Dp.box-impl(Dp.constructor-impl(arg0$iv / 3.0f))).unbox-impl();
                    PageSize fixed = new PageSize.Fixed(slot, (DefaultConstructorMarker) null);
                    PaddingValues paddingValues = PaddingKt.PaddingValues-YgX7TsA$default(slot, 0.0f, 2, (Object) null);
                    Modifier modifier = Modifier.Companion;
                    float other$iv = Dp.constructor-impl(slot * 3.0f);
                    Modifier modifierFillMaxHeight$default = SizeKt.fillMaxHeight$default(SizeKt.width-3ABfNKs(modifier, other$iv), 0.0f, 1, (Object) null);
                    boolean z = enabled;
                    final PagerState pagerState = pager;
                    final boolean z2 = enabled;
                    final CoroutineScope coroutineScope = scope;
                    PagerKt.HorizontalPager--8jOkeI(pager, modifierFillMaxHeight$default, paddingValues, fixed, 0, 0.0f, (Alignment.Vertical) null, (TargetedFlingBehavior) null, z, false, (Function1) null, (NestedScrollConnection) null, (SnapPosition) null, (OverscrollEffect) null, ComposableLambdaKt.rememberComposableLambda(-287877757, true, new Function4<PagerScope, Integer, Composer, Integer, Unit>() { // from class: explorer.YearKt.TrainingSections.1.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(4);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
                            invoke((PagerScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(PagerScope $this$HorizontalPager, final int it, Composer $composer4, int $changed3) {
                            Function0 factory$iv$iv$iv;
                            String str;
                            Intrinsics.checkNotNullParameter($this$HorizontalPager, "$this$HorizontalPager");
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-287877757, $changed3, -1, "explorer.TrainingSections.<anonymous>.<anonymous> (Year.kt:5085)");
                            }
                            final float d = (it - pagerState.getCurrentPage()) - pagerState.getCurrentPageOffsetFraction();
                            final float emphasis = 1.0f - YearKt.glassEase(Math.abs(d));
                            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
                            boolean z3 = z2;
                            $composer4.startReplaceGroup(-1746271574);
                            boolean invalid$iv = $composer4.changedInstance(coroutineScope) | $composer4.changed(pagerState) | (((($changed3 & 112) ^ 48) > 32 && $composer4.changed(it)) || ($changed3 & 48) == 32);
                            final CoroutineScope coroutineScope2 = coroutineScope;
                            final PagerState pagerState2 = pagerState;
                            Object it$iv = $composer4.rememberedValue();
                            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                                Object value$iv = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$TrainingSections$1$1$1$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(0);
                                    }

                                    /* compiled from: Year.kt */
                                    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                                    @DebugMetadata(c = "explorer.YearKt$TrainingSections$1$1$1$1$1", f = "Year.kt", i = {}, l = {5090}, m = "invokeSuspend", n = {}, s = {})
                                    /* renamed from: explorer.YearKt$TrainingSections$1$1$1$1$1, reason: invalid class name */
                                    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                                        final /* synthetic */ int $i;
                                        final /* synthetic */ PagerState $pager;
                                        int label;

                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        AnonymousClass1(PagerState pagerState, int i, Continuation<? super AnonymousClass1> continuation) {
                                            super(2, continuation);
                                            this.$pager = pagerState;
                                            this.$i = i;
                                        }

                                        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                                            return new AnonymousClass1(this.$pager, this.$i, continuation);
                                        }

                                        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                                            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
                                        }

                                        public final Object invokeSuspend(Object $result) {
                                            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                                            switch (this.label) {
                                                case 0:
                                                    ResultKt.throwOnFailure($result);
                                                    this.label = 1;
                                                    if (PagerState.animateScrollToPage$default(this.$pager, this.$i, 0.0f, AnimationSpecKt.spring$default(0.78f, 210.0f, (Object) null, 4, (Object) null), (Continuation) this, 2, (Object) null) == coroutine_suspended) {
                                                        return coroutine_suspended;
                                                    }
                                                    break;
                                                case 1:
                                                    ResultKt.throwOnFailure($result);
                                                    break;
                                                default:
                                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                            }
                                            return Unit.INSTANCE;
                                        }
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke() {
                                        m259invoke();
                                        return Unit.INSTANCE;
                                    }

                                    /* renamed from: invoke, reason: collision with other method in class */
                                    public final void m259invoke() {
                                        BuildersKt.launch$default(coroutineScope2, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(pagerState2, it, null), 3, (Object) null);
                                    }
                                };
                                $composer4.updateRememberedValue(value$iv);
                                it$iv = value$iv;
                            }
                            $composer4.endReplaceGroup();
                            Modifier modifier2 = ClickableKt.clickable-XHw0xAI$default(modifierFillMaxSize$default, z3, (String) null, (Role) null, (Function0) it$iv, 6, (Object) null);
                            $composer4.startReplaceGroup(-1746271574);
                            boolean invalid$iv2 = $composer4.changed(emphasis) | $composer4.changed(d) | $composer4.changed(z2);
                            final boolean z4 = z2;
                            Object it$iv2 = $composer4.rememberedValue();
                            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                                Object value$iv2 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$TrainingSections$1$1$2$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(1);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                                        invoke((GraphicsLayerScope) p1);
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                                        $this$graphicsLayer.setScaleX((emphasis * 0.24f) + 0.76f);
                                        $this$graphicsLayer.setScaleY($this$graphicsLayer.getScaleX());
                                        $this$graphicsLayer.setRotationY((-d) * 16.0f);
                                        $this$graphicsLayer.setAlpha(z4 ? (emphasis * 0.32f) + 0.68f : 0.45f);
                                    }
                                };
                                $composer4.updateRememberedValue(value$iv2);
                                it$iv2 = value$iv2;
                            }
                            $composer4.endReplaceGroup();
                            Modifier modifier$iv = GraphicsLayerModifierKt.graphicsLayer(modifier2, (Function1) it$iv2);
                            Alignment contentAlignment$iv = Alignment.Companion.getCenter();
                            ComposerKt.sourceInformationMarkerStart($composer4, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                            MeasurePolicy measurePolicy$iv = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
                            int $changed$iv$iv = (48 << 3) & 112;
                            ComposerKt.sourceInformationMarkerStart($composer4, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                            int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer4, 0);
                            CompositionLocalMap localMap$iv$iv = $composer4.getCurrentCompositionLocalMap();
                            Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer4, modifier$iv);
                            Function0 factory$iv$iv$iv2 = ComposeUiNode.Companion.getConstructor();
                            int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
                            ComposerKt.sourceInformationMarkerStart($composer4, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                            if (!($composer4.getApplier() instanceof Applier)) {
                                ComposablesKt.invalidApplier();
                            }
                            $composer4.startReusableNode();
                            if ($composer4.getInserting()) {
                                factory$iv$iv$iv = factory$iv$iv$iv2;
                                $composer4.createNode(factory$iv$iv$iv);
                            } else {
                                factory$iv$iv$iv = factory$iv$iv$iv2;
                                $composer4.useNode();
                            }
                            Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer4);
                            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
                            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                            Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
                            if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
                                $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
                                $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
                            }
                            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
                            int i = ($changed$iv$iv$iv >> 6) & 14;
                            ComposerKt.sourceInformationMarkerStart($composer4, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                            int i2 = ((48 >> 6) & 112) | 6;
                            BoxScope $this$invoke_u24lambda_u242 = BoxScopeInstance.INSTANCE;
                            switch (it) {
                                case 0:
                                    str = "WEEKLY";
                                    break;
                                case 1:
                                    str = "WEEKLY 2";
                                    break;
                                default:
                                    str = "MY RUNS";
                                    break;
                            }
                            YearKt.m118LabelT042LqI(str, 20.0f, ColorKt.lerp-jxsXWHM(Color.Companion.getLightGray-0d7_KjU(), ((Color) YearKt.palette.get(1)).unbox-impl(), emphasis), null, true, $composer4, 24624, 8);
                            Modifier modifier3 = PaddingKt.padding-qDBjuR0$default($this$invoke_u24lambda_u242.align(Modifier.Companion, Alignment.Companion.getBottomCenter()), 0.0f, 0.0f, 0.0f, Dp.constructor-impl(4), 7, (Object) null);
                            float arg0$iv2 = Dp.constructor-impl(24);
                            BoxKt.Box(BackgroundKt.background-bw27NRU(SizeKt.height-3ABfNKs(SizeKt.width-3ABfNKs(modifier3, Dp.constructor-impl(arg0$iv2 * emphasis)), Dp.constructor-impl(3)), ((Color) YearKt.palette.get(2)).unbox-impl(), RoundedCornerShapeKt.getCircleShape()), $composer4, 0);
                            ComposerKt.sourceInformationMarkerEnd($composer4);
                            $composer4.endNode();
                            ComposerKt.sourceInformationMarkerEnd($composer4);
                            ComposerKt.sourceInformationMarkerEnd($composer4);
                            ComposerKt.sourceInformationMarkerEnd($composer4);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, $composer3, 54), $composer3, 0, 24576, 16112);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, $composer2, 54), $composer2, 3126, 4);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.TrainingSections.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    YearKt.TrainingSections(pager, enabled, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: TrainingFold-Z3Oy47U, reason: not valid java name */
    public static final void m124TrainingFoldZ3Oy47U(final float height, final TrainingBounds bounds, final Animatable<Float, AnimationVector1D> animatable, final LocalDate shown, final int row, final LazyListState weeks, final Map<YearMonth, ? extends Map<LocalDate, DayRuns>> map, final LocalDate today, final LocalDate first, final LocalDate last, Composer $composer, final int $changed) {
        int i;
        Modifier modifier;
        Composer $composer2;
        Composer $composer3;
        Composer $composer4 = $composer.startRestartGroup(1053803874);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer4.changed(height) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer4.changedInstance(bounds) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= ($changed & 512) == 0 ? $composer4.changed(animatable) : $composer4.changedInstance(animatable) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty |= $composer4.changedInstance(shown) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty |= $composer4.changed(row) ? 16384 : 8192;
        }
        if ((196608 & $changed) == 0) {
            $dirty |= $composer4.changed(weeks) ? 131072 : 65536;
        }
        if (($changed & 1572864) == 0) {
            $dirty |= $composer4.changedInstance(map) ? 1048576 : 524288;
        }
        if (($changed & 12582912) == 0) {
            $dirty |= $composer4.changedInstance(today) ? 8388608 : 4194304;
        }
        if (($changed & 100663296) == 0) {
            $dirty |= $composer4.changedInstance(first) ? 67108864 : 33554432;
        }
        if (($changed & 805306368) == 0) {
            $dirty |= $composer4.changedInstance(last) ? 536870912 : 268435456;
        }
        if (($dirty & 306783379) == 306783378 && $composer4.getSkipping()) {
            $composer4.skipToGroupEnd();
            $composer3 = $composer4;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1053803874, $dirty, -1, "explorer.TrainingFold (Year.kt:5107)");
            }
            Modifier modifier2 = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), height);
            $composer4.startReplaceGroup(5004770);
            boolean invalid$iv = $composer4.changedInstance(bounds);
            Object value$iv = $composer4.rememberedValue();
            if (invalid$iv || value$iv == Composer.Companion.getEmpty()) {
                value$iv = (Function1) new Function1<LayoutCoordinates, Unit>() { // from class: explorer.YearKt$TrainingFold$1$1
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((LayoutCoordinates) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(LayoutCoordinates it) {
                        Intrinsics.checkNotNullParameter(it, "it");
                        bounds.m107setOrigink4lQ0M(LayoutCoordinatesKt.positionInRoot(it));
                    }
                };
                $composer4.updateRememberedValue(value$iv);
            }
            $composer4.endReplaceGroup();
            Modifier modifierOnGloballyPositioned = OnGloballyPositionedModifierKt.onGloballyPositioned(modifier2, (Function1) value$iv);
            Unit unit = Unit.INSTANCE;
            $composer4.startReplaceGroup(1849434622);
            Object it$iv = $composer4.rememberedValue();
            if (it$iv == Composer.Companion.getEmpty()) {
                Object value$iv2 = (PointerInputEventHandler) new PointerInputEventHandler() { // from class: explorer.YearKt$TrainingFold$2$1

                    /* compiled from: Year.kt */
                    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
                    @DebugMetadata(c = "explorer.YearKt$TrainingFold$2$1$1", f = "Year.kt", i = {0}, l = {5110}, m = "invokeSuspend", n = {"$this$awaitPointerEventScope"}, s = {"L$0"})
                    /* renamed from: explorer.YearKt$TrainingFold$2$1$1, reason: invalid class name */
                    static final class AnonymousClass1 extends RestrictedSuspendLambda implements Function2<AwaitPointerEventScope, Continuation<? super Unit>, Object> {
                        private /* synthetic */ Object L$0;
                        int label;

                        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
                            super(2, continuation);
                        }

                        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                            Continuation<Unit> anonymousClass1 = new AnonymousClass1(continuation);
                            anonymousClass1.L$0 = obj;
                            return anonymousClass1;
                        }

                        public final Object invoke(AwaitPointerEventScope awaitPointerEventScope, Continuation<? super Unit> continuation) {
                            return create(awaitPointerEventScope, continuation).invokeSuspend(Unit.INSTANCE);
                        }

                        /* JADX WARN: Removed duplicated region for block: B:10:0x0037 A[RETURN] */
                        /* JADX WARN: Removed duplicated region for block: B:11:0x0038  */
                        /* JADX WARN: Removed duplicated region for block: B:15:0x0051 A[LOOP:0: B:13:0x004b->B:15:0x0051, LOOP_END] */
                        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:11:0x0038 -> B:12:0x003e). Please report as a decompilation issue!!! */
                        /*
                            Code decompiled incorrectly, please refer to instructions dump.
                            To view partially-correct add '--show-bad-code' argument
                        */
                        public final java.lang.Object invokeSuspend(java.lang.Object r10) {
                            /*
                                r9 = this;
                                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                                int r1 = r9.label
                                switch(r1) {
                                    case 0: goto L1d;
                                    case 1: goto L11;
                                    default: goto L9;
                                }
                            L9:
                                java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                                r10.<init>(r0)
                                throw r10
                            L11:
                                java.lang.Object r1 = r9.L$0
                                androidx.compose.ui.input.pointer.AwaitPointerEventScope r1 = (androidx.compose.ui.input.pointer.AwaitPointerEventScope) r1
                                kotlin.ResultKt.throwOnFailure(r10)
                                r2 = r0
                                r3 = r1
                                r0 = r9
                                r1 = r10
                                goto L3e
                            L1d:
                                kotlin.ResultKt.throwOnFailure(r10)
                                java.lang.Object r1 = r9.L$0
                                androidx.compose.ui.input.pointer.AwaitPointerEventScope r1 = (androidx.compose.ui.input.pointer.AwaitPointerEventScope) r1
                                r2 = r1
                                r1 = r0
                                r0 = r10
                                r10 = r9
                            L28:
                                r3 = r10
                                kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3
                                r10.L$0 = r2
                                r4 = 1
                                r10.label = r4
                                r5 = 0
                                java.lang.Object r3 = androidx.compose.ui.input.pointer.AwaitPointerEventScope.awaitPointerEvent$default(r2, r5, r3, r4, r5)
                                if (r3 != r1) goto L38
                                return r1
                            L38:
                                r8 = r0
                                r0 = r10
                                r10 = r3
                                r3 = r2
                                r2 = r1
                                r1 = r8
                            L3e:
                                androidx.compose.ui.input.pointer.PointerEvent r10 = (androidx.compose.ui.input.pointer.PointerEvent) r10
                                java.util.List r10 = r10.getChanges()
                                java.lang.Iterable r10 = (java.lang.Iterable) r10
                                r4 = 0
                                java.util.Iterator r5 = r10.iterator()
                            L4b:
                                boolean r10 = r5.hasNext()
                                if (r10 == 0) goto L5d
                                java.lang.Object r10 = r5.next()
                                r6 = r10
                                androidx.compose.ui.input.pointer.PointerInputChange r6 = (androidx.compose.ui.input.pointer.PointerInputChange) r6
                                r7 = 0
                                r6.consume()
                                goto L4b
                            L5d:
                                r10 = r0
                                r0 = r1
                                r1 = r2
                                r2 = r3
                                goto L28
                            */
                            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$TrainingFold$2$1.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
                        }
                    }

                    public final Object invoke(PointerInputScope $this$pointerInput, Continuation<? super Unit> continuation) {
                        Object objAwaitPointerEventScope = $this$pointerInput.awaitPointerEventScope(new AnonymousClass1(null), continuation);
                        return objAwaitPointerEventScope == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objAwaitPointerEventScope : Unit.INSTANCE;
                    }
                };
                $composer4.updateRememberedValue(value$iv2);
                it$iv = value$iv2;
            }
            $composer4.endReplaceGroup();
            Modifier modifierPointerInput = SuspendingPointerInputFilterKt.pointerInput(modifierOnGloballyPositioned, unit, (PointerInputEventHandler) it$iv);
            $composer4.startReplaceGroup(-1224400529);
            boolean invalid$iv2 = ((458752 & $dirty) == 131072) | ((57344 & $dirty) == 16384) | (($dirty & 896) == 256 || (($dirty & 512) != 0 && $composer4.changedInstance(animatable))) | $composer4.changedInstance(shown) | $composer4.changedInstance(bounds) | $composer4.changedInstance(map) | $composer4.changedInstance(first) | $composer4.changedInstance(last) | $composer4.changedInstance(today);
            Object value$iv3 = $composer4.rememberedValue();
            if (invalid$iv2 || value$iv3 == Composer.Companion.getEmpty()) {
                i = 0;
                modifier = modifierPointerInput;
                $composer2 = $composer4;
                value$iv3 = new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$TrainingFold$3$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        Object element$iv;
                        int i2;
                        float f;
                        float f2;
                        float side;
                        YearKt$TrainingFold$3$1 yearKt$TrainingFold$3$1 = this;
                        DrawScope drawScope = $this$Canvas;
                        Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
                        LazyListLayoutInfo layout = weeks.getLayoutInfo();
                        Iterable $this$firstOrNull$iv = layout.getVisibleItemsInfo();
                        int i3 = row;
                        Iterator it = $this$firstOrNull$iv.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                element$iv = null;
                                break;
                            } else {
                                element$iv = it.next();
                                if (((LazyListItemInfo) element$iv).getIndex() == i3) {
                                    break;
                                }
                            }
                        }
                        LazyListItemInfo cell = (LazyListItemInfo) element$iv;
                        if (cell == null) {
                            return;
                        }
                        float side2 = cell.getSize();
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv & 4294967295L);
                        float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv);
                        int $this$dp$iv = drawScope.roundToPx-0680j_4(Dp.constructor-impl(30));
                        float f3 = fIntBitsToFloat - $this$dp$iv;
                        int $this$dp$iv2 = drawScope.roundToPx-0680j_4(Dp.constructor-impl(22));
                        float bottom = f3 - $this$dp$iv2;
                        float f4 = 2;
                        float destY = (bottom - cell.getOffset()) - (side2 / f4);
                        float progress = ((Number) animatable.getValue()).floatValue();
                        float f5 = 1.0f;
                        float opacity = YearKt.glassEase(progress / 0.19f) * (1.0f - YearKt.glassEase((progress - 0.85f) / 0.15f));
                        int i4 = 0;
                        while (i4 < 7) {
                            LocalDate date = shown.plusDays(i4);
                            Triple it2 = bounds.getRows()[i4];
                            if (it2 != null) {
                                if (!Intrinsics.areEqual(it2.getFirst(), date)) {
                                    it2 = null;
                                }
                                if (it2 == null) {
                                    i2 = i4;
                                    f = f5;
                                    f2 = f4;
                                    side = side2;
                                } else {
                                    Triple source = it2;
                                    androidx.compose.ui.geometry.Rect box = (androidx.compose.ui.geometry.Rect) source.getSecond();
                                    if (box.getRight() - box.getLeft() <= 0.0f) {
                                        i2 = i4;
                                        f = f5;
                                        f2 = f4;
                                        side = side2;
                                    } else if (box.getBottom() - box.getTop() <= 0.0f) {
                                        i2 = i4;
                                        f = f5;
                                        f2 = f4;
                                        side = side2;
                                    } else {
                                        long home = Offset.minus-MK-Hz9U(box.getCenter-F1C5BW0(), bounds.getOrigin());
                                        float t = RangesKt.coerceIn(((progress - 0.07f) - (Math.abs(3 - i4) * 0.026f)) / 0.69f, 0.0f, f5);
                                        float shrink = YearKt.glassEase(1.72f * t);
                                        float move = YearKt.glassEase((t - 0.18f) / 0.82f);
                                        float settle = ((float) Math.sin(3.1415927f * move)) * (f5 - move);
                                        long arg0$iv2 = $this$Canvas.getCenter-F1C5BW0();
                                        int bits$iv$iv$iv2 = (int) (arg0$iv2 >> 32);
                                        float destX = Float.intBitsToFloat(bits$iv$iv$iv2) + ((i4 - 3) * side2);
                                        int bits$iv$iv$iv3 = (int) (home >> 32);
                                        int bits$iv$iv$iv4 = (int) (home >> 32);
                                        float x = Float.intBitsToFloat(bits$iv$iv$iv3) + ((destX - Float.intBitsToFloat(bits$iv$iv$iv4)) * move) + ((i4 - 3) * side2 * 0.24f * settle);
                                        int bits$iv$iv$iv5 = (int) (home & 4294967295L);
                                        int bits$iv$iv$iv6 = (int) (home & 4294967295L);
                                        float y = (Float.intBitsToFloat(bits$iv$iv$iv5) + ((destY - Float.intBitsToFloat(bits$iv$iv$iv6)) * move)) - (side2 * settle);
                                        float w = (box.getRight() - box.getLeft()) + ((side2 - (box.getRight() - box.getLeft())) * shrink);
                                        float h = (box.getBottom() - box.getTop()) + ((side2 - (box.getBottom() - box.getTop())) * shrink);
                                        float radius = drawScope.toPx-0680j_4(Dp.constructor-impl(19)) * (f5 - move);
                                        Map month = map.get(YearMonth.from(date));
                                        DayRuns data = month != null ? month.get(date) : null;
                                        long color = (date.compareTo((ChronoLocalDate) first) < 0 || date.compareTo((ChronoLocalDate) last) > 0) ? Color.Companion.getBlack-0d7_KjU() : date.compareTo((ChronoLocalDate) today) > 0 ? ColorKt.Color(4279242770L) : month == null ? ColorKt.Color(4279834908L) : (data == null || data.getRunCount() == 0) ? ColorKt.Color(4280756010L) : data.m10getColor0d7_KjU();
                                        long j = ColorKt.lerp-jxsXWHM(((Color) source.getThird()).unbox-impl(), color, YearKt.glassEase((t - 0.38f) / 0.62f));
                                        float x$iv = x - (w / f4);
                                        float y$iv = y - (h / f4);
                                        long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                                        long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                                        long j2 = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                                        long v1$iv$iv2 = Float.floatToRawIntBits(w);
                                        long v2$iv$iv2 = Float.floatToRawIntBits(h);
                                        long v1$iv$iv3 = Size.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L));
                                        long v1$iv$iv4 = Float.floatToRawIntBits(radius);
                                        long color2 = Float.floatToRawIntBits(radius);
                                        i2 = i4;
                                        f = 1.0f;
                                        f2 = f4;
                                        side = side2;
                                        DrawScope.drawRoundRect-u-Aw5IA$default($this$Canvas, j, j2, v1$iv$iv3, CornerRadius.constructor-impl((v1$iv$iv4 << 32) | (color2 & 4294967295L)), (DrawStyle) null, opacity, (ColorFilter) null, 0, 208, (Object) null);
                                    }
                                }
                            } else {
                                i2 = i4;
                                f = f5;
                                f2 = f4;
                                side = side2;
                            }
                            i4 = i2 + 1;
                            yearKt$TrainingFold$3$1 = this;
                            drawScope = $this$Canvas;
                            f5 = f;
                            f4 = f2;
                            side2 = side;
                        }
                    }
                };
                $composer4.updateRememberedValue(value$iv3);
            } else {
                i = 0;
                modifier = modifierPointerInput;
                $composer2 = $composer4;
            }
            $composer2.endReplaceGroup();
            $composer3 = $composer2;
            CanvasKt.Canvas(modifier, (Function1) value$iv3, $composer3, i);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer3.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt$TrainingFold$4
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i2) {
                    YearKt.m124TrainingFoldZ3Oy47U(height, bounds, animatable, shown, row, weeks, map, today, first, last, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:112:0x032e  */
    /* JADX WARN: Removed duplicated region for block: B:113:0x0342  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0387  */
    /* JADX WARN: Removed duplicated region for block: B:117:0x038e  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x03af  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x03c3  */
    /* JADX WARN: Removed duplicated region for block: B:124:0x0409  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void TrainingSubtitle(final boolean r43, final java.lang.String r44, final java.lang.String r45, final float r46, final boolean r47, androidx.compose.runtime.Composer r48, final int r49) {
        /*
            Method dump skipped, instructions count: 1066
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.TrainingSubtitle(boolean, java.lang.String, java.lang.String, float, boolean, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean TrainingSubtitle$lambda$923(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void TrainingSubtitle$lambda$924(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PosterWeek(final Modifier modifier, final LocalDate start, final LocalDate today, final List<WeekSession> list, final Map<YearMonth, ? extends Map<LocalDate, ? extends List<SessionRef>>> map, final List<BreakDays> list2, final boolean live, final Function0<Unit> function0, final Function2<? super LocalDate, ? super Boolean, Unit> function2, final Function1<? super WeeklyRecord, Unit> function1, Composer $composer, final int $changed) {
        Object it$iv;
        YearKt$PosterWeek$2$1 value$iv;
        Composer $composer2;
        Composer $composer3 = $composer.startRestartGroup(-2046619079);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer3.changed(modifier) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer3.changedInstance(start) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer3.changedInstance(today) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty |= $composer3.changedInstance(list) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty |= $composer3.changedInstance(map) ? 16384 : 8192;
        }
        if ((196608 & $changed) == 0) {
            $dirty |= $composer3.changedInstance(list2) ? 131072 : 65536;
        }
        if ((1572864 & $changed) == 0) {
            $dirty |= $composer3.changed(live) ? 1048576 : 524288;
        }
        if ((12582912 & $changed) == 0) {
            $dirty |= $composer3.changedInstance(function0) ? 8388608 : 4194304;
        }
        if ((100663296 & $changed) == 0) {
            $dirty |= $composer3.changedInstance(function2) ? 67108864 : 33554432;
        }
        if (($changed & 805306368) == 0) {
            $dirty |= $composer3.changedInstance(function1) ? 536870912 : 268435456;
        }
        if (($dirty & 306783379) == 306783378 && $composer3.getSkipping()) {
            $composer3.skipToGroupEnd();
            $composer2 = $composer3;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-2046619079, $dirty, -1, "explorer.PosterWeek (Year.kt:5182)");
            }
            CompositionLocal this_$iv = AndroidCompositionLocals_androidKt.getLocalView();
            ComposerKt.sourceInformationMarkerStart($composer3, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer3.consume(this_$iv);
            ComposerKt.sourceInformationMarkerEnd($composer3);
            View view = (View) objConsume;
            $composer3.startReplaceGroup(1849434622);
            Object value$iv2 = $composer3.rememberedValue();
            if (value$iv2 == Composer.Companion.getEmpty()) {
                value$iv2 = view.getContext().getSharedPreferences("weekly-completion", 0);
                $composer3.updateRememberedValue(value$iv2);
            }
            SharedPreferences completion = (SharedPreferences) value$iv2;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv = $composer3.changed(start);
            Object it$iv2 = $composer3.rememberedValue();
            if (invalid$iv || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv3 = SnapshotIntStateKt.mutableIntStateOf(-1);
                $composer3.updateRememberedValue(value$iv3);
                it$iv2 = value$iv3;
            }
            final MutableIntState selected$delegate = (MutableIntState) it$iv2;
            $composer3.endReplaceGroup();
            boolean z = live && PosterWeek$lambda$933(selected$delegate) >= 0;
            $composer3.startReplaceGroup(5004770);
            boolean invalid$iv2 = $composer3.changed(selected$delegate);
            Object value$iv4 = $composer3.rememberedValue();
            if (invalid$iv2 || value$iv4 == Composer.Companion.getEmpty()) {
                value$iv4 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$PosterWeek$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m178invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m178invoke() {
                        YearKt.PosterWeek$lambda$934(selected$delegate, -1);
                    }
                };
                $composer3.updateRememberedValue(value$iv4);
            }
            $composer3.endReplaceGroup();
            BackHandlerKt.BackHandler(z, (Function0) value$iv4, $composer3, 0, 0);
            $composer3.startReplaceGroup(1849434622);
            Object it$iv3 = $composer3.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Animatable animatableAnimatable$default = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer3.updateRememberedValue(animatableAnimatable$default);
                it$iv3 = animatableAnimatable$default;
            }
            Animatable clock = (Animatable) it$iv3;
            $composer3.endReplaceGroup();
            Boolean boolValueOf = Boolean.valueOf(live);
            $composer3.startReplaceGroup(-1633490746);
            boolean invalid$iv3 = ((3670016 & $dirty) == 1048576) | $composer3.changedInstance(clock);
            Object it$iv4 = $composer3.rememberedValue();
            if (invalid$iv3 || it$iv4 == Composer.Companion.getEmpty()) {
                it$iv = null;
                value$iv = new YearKt$PosterWeek$2$1(live, clock, null);
                $composer3.updateRememberedValue(value$iv);
            } else {
                value$iv = it$iv4;
                it$iv = null;
            }
            $composer3.endReplaceGroup();
            EffectsKt.LaunchedEffect(boolValueOf, (Function2) value$iv, $composer3, ($dirty >> 18) & 14);
            $composer3.startReplaceGroup(294110729);
            int i = 7;
            ArrayList arrayList = new ArrayList(7);
            int i2 = 0;
            while (true) {
                int $dirty2 = 1065353216;
                if (i2 >= i) {
                    break;
                }
                int it = i2;
                if (PosterWeek$lambda$933(selected$delegate) != it) {
                    $dirty2 = 0;
                }
                ArrayList arrayList2 = arrayList;
                arrayList2.add(AnimateAsStateKt.animateFloatAsState($dirty2, AnimationSpecKt.spring(0.68f, 240.0f, Float.valueOf(0.001f)), 0.0f, (String) null, (Function1) null, $composer3, 48, 28));
                i2++;
                arrayList = arrayList2;
                it$iv = null;
                i = 7;
                clock = clock;
                $dirty = $dirty;
            }
            Animatable clock2 = clock;
            Object obj = it$iv;
            List progress = arrayList;
            $composer3.endReplaceGroup();
            $composer3.startReplaceGroup(1849434622);
            Object it$iv5 = $composer3.rememberedValue();
            if (it$iv5 == Composer.Companion.getEmpty()) {
                Object value$iv5 = SnapshotIntStateKt.mutableIntStateOf(0);
                $composer3.updateRememberedValue(value$iv5);
                it$iv5 = value$iv5;
            }
            MutableIntState last$delegate = (MutableIntState) it$iv5;
            $composer3.endReplaceGroup();
            State pressure$delegate = AnimateAsStateKt.animateFloatAsState(PosterWeek$lambda$933(selected$delegate) >= 0 ? 1.0f : 0.0f, AnimationSpecKt.spring$default(0.65f, 210.0f, obj, 4, obj), 0.0f, (String) null, (Function1) null, $composer3, 48, 28);
            List cuts = CollectionsKt.listOf(new Float[]{Float.valueOf(0.0f), Float.valueOf(0.226f), Float.valueOf(0.452f), Float.valueOf(0.724f), Float.valueOf(1.0f)});
            List splits = CollectionsKt.listOf(new Float[]{Float.valueOf(0.512f), Float.valueOf(0.407f), Float.valueOf(0.205f), Float.valueOf(1.0f)});
            $composer2 = $composer3;
            BoxWithConstraintsKt.BoxWithConstraints(PaddingKt.padding-VpY3zN4(ClipKt.clipToBounds(BackgroundKt.background-bw27NRU$default(modifier, Color.Companion.getBlack-0d7_KjU(), (Shape) null, 2, (Object) null)), Dp.constructor-impl(14), Dp.constructor-impl(5)), (Alignment) null, false, ComposableLambdaKt.rememberComposableLambda(2029961379, true, new C00383(list, start, list2, map, splits, cuts, progress, today, selected$delegate, clock2, completion, last$delegate, pressure$delegate, live, function2, view, function0, function1), $composer2, 54), $composer2, 3072, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.PosterWeek.4
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                    invoke((Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i3) {
                    YearKt.PosterWeek(modifier, start, today, list, map, list2, live, function0, function2, function1, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int PosterWeek$lambda$933(MutableIntState $selected$delegate) {
        IntState $this$getValue$iv = (IntState) $selected$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PosterWeek$lambda$934(MutableIntState $selected$delegate, int i) {
        $selected$delegate.setIntValue(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int PosterWeek$lambda$940(MutableIntState $last$delegate) {
        IntState $this$getValue$iv = (IntState) $last$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PosterWeek$lambda$941(MutableIntState $last$delegate, int i) {
        $last$delegate.setIntValue(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float PosterWeek$lambda$942(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.YearKt$PosterWeek$3, reason: invalid class name and case insensitive filesystem */
    static final class C00383 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
        final /* synthetic */ List<BreakDays> $breaks;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $clock;
        final /* synthetic */ SharedPreferences $completion;
        final /* synthetic */ List<Float> $cuts;
        final /* synthetic */ List<WeekSession> $days;
        final /* synthetic */ MutableIntState $last$delegate;
        final /* synthetic */ boolean $live;
        final /* synthetic */ Function0<Unit> $marked;
        final /* synthetic */ Function1<WeeklyRecord, Unit> $openRecord;
        final /* synthetic */ State<Float> $pressure$delegate;
        final /* synthetic */ List<State<Float>> $progress;
        final /* synthetic */ Map<YearMonth, Map<LocalDate, List<SessionRef>>> $recordings;
        final /* synthetic */ Function2<LocalDate, Boolean, Unit> $recover;
        final /* synthetic */ MutableIntState $selected$delegate;
        final /* synthetic */ List<Float> $splits;
        final /* synthetic */ LocalDate $start;
        final /* synthetic */ LocalDate $today;
        final /* synthetic */ View $view;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C00383(List<WeekSession> list, LocalDate localDate, List<BreakDays> list2, Map<YearMonth, ? extends Map<LocalDate, ? extends List<SessionRef>>> map, List<Float> list3, List<Float> list4, List<? extends State<Float>> list5, LocalDate localDate2, MutableIntState mutableIntState, Animatable<Float, AnimationVector1D> animatable, SharedPreferences sharedPreferences, MutableIntState mutableIntState2, State<Float> state, boolean z, Function2<? super LocalDate, ? super Boolean, Unit> function2, View view, Function0<Unit> function0, Function1<? super WeeklyRecord, Unit> function1) {
            super(3);
            this.$days = list;
            this.$start = localDate;
            this.$breaks = list2;
            this.$recordings = map;
            this.$splits = list3;
            this.$cuts = list4;
            this.$progress = list5;
            this.$today = localDate2;
            this.$selected$delegate = mutableIntState;
            this.$clock = animatable;
            this.$completion = sharedPreferences;
            this.$last$delegate = mutableIntState2;
            this.$pressure$delegate = state;
            this.$live = z;
            this.$recover = function2;
            this.$view = view;
            this.$marked = function0;
            this.$openRecord = function1;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean invoke$lambda$37$lambda$2(MutableState<Boolean> mutableState) {
            State $this$getValue$iv = (State) mutableState;
            return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invoke$lambda$37$lambda$3(MutableState<Boolean> mutableState, boolean z) {
            Object value$iv = Boolean.valueOf(z);
            mutableState.setValue(value$iv);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invoke$lambda$37$toggle(View view, boolean open, int $i, MutableIntState selected$delegate, MutableIntState last$delegate) {
            YearKt.selectionTick(view);
            if (open) {
                YearKt.PosterWeek$lambda$934(selected$delegate, -1);
            } else {
                YearKt.PosterWeek$lambda$941(last$delegate, $i);
                YearKt.PosterWeek$lambda$934(selected$delegate, $i);
            }
        }

        private static final boolean invoke$lambda$37$lambda$5(MutableState<Boolean> mutableState) {
            State $this$getValue$iv = (State) mutableState;
            return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invoke$lambda$37$lambda$6(MutableState<Boolean> mutableState, boolean z) {
            Object value$iv = Boolean.valueOf(z);
            mutableState.setValue(value$iv);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invoke$lambda$37$complete(BreakDays pause, Function2<? super LocalDate, ? super Boolean, Unit> function2, LocalDate date, List<SessionRef> list, boolean open, LocalDate $today, View view, SharedPreferences completion, String stamp, Function0<Unit> function0, int $i, MutableIntState selected$delegate, MutableIntState last$delegate, MutableState<Boolean> mutableState) {
            if (pause != null) {
                Intrinsics.checkNotNull(date);
                function2.invoke(date, true);
                return;
            }
            if (!list.isEmpty()) {
                if (!open) {
                    invoke$lambda$37$toggle(view, open, $i, selected$delegate, last$delegate);
                }
            } else {
                if (date.compareTo((ChronoLocalDate) $today) <= 0) {
                    invoke$lambda$37$lambda$3(mutableState, true ^ invoke$lambda$37$lambda$2(mutableState));
                    completion.edit().putBoolean(stamp, invoke$lambda$37$lambda$2(mutableState)).apply();
                    function0.invoke();
                    YearKt.actionTap(view);
                    return;
                }
                Toast.makeText(view.getContext(), "Future days are locked", 0).show();
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:117:0x0377  */
        /* JADX WARN: Removed duplicated region for block: B:121:0x0382  */
        /* JADX WARN: Removed duplicated region for block: B:124:0x0388  */
        /* JADX WARN: Removed duplicated region for block: B:125:0x038d  */
        /* JADX WARN: Removed duplicated region for block: B:136:0x03e8  */
        /* JADX WARN: Removed duplicated region for block: B:140:0x03f8 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:144:0x041e  */
        /* JADX WARN: Removed duplicated region for block: B:145:0x0421  */
        /* JADX WARN: Removed duplicated region for block: B:148:0x0492  */
        /* JADX WARN: Removed duplicated region for block: B:149:0x04a1  */
        /* JADX WARN: Removed duplicated region for block: B:152:0x04c2  */
        /* JADX WARN: Removed duplicated region for block: B:157:0x04e0  */
        /* JADX WARN: Removed duplicated region for block: B:160:0x0514  */
        /* JADX WARN: Removed duplicated region for block: B:164:0x0522 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:168:0x0588  */
        /* JADX WARN: Removed duplicated region for block: B:171:0x0592  */
        /* JADX WARN: Removed duplicated region for block: B:173:0x0596  */
        /* JADX WARN: Removed duplicated region for block: B:174:0x0599  */
        /* JADX WARN: Removed duplicated region for block: B:177:0x05ef  */
        /* JADX WARN: Removed duplicated region for block: B:181:0x05ff A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:185:0x06b6  */
        /* JADX WARN: Removed duplicated region for block: B:188:0x06c2  */
        /* JADX WARN: Removed duplicated region for block: B:189:0x06c8  */
        /* JADX WARN: Removed duplicated region for block: B:192:0x06f9  */
        /* JADX WARN: Removed duplicated region for block: B:196:0x070f A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:200:0x078d  */
        /* JADX WARN: Removed duplicated region for block: B:209:0x088e  */
        /* JADX WARN: Removed duplicated region for block: B:212:0x093a  */
        /* JADX WARN: Removed duplicated region for block: B:216:0x0949 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:220:0x0a01  */
        /* JADX WARN: Removed duplicated region for block: B:223:0x0a0d  */
        /* JADX WARN: Removed duplicated region for block: B:224:0x0a13  */
        /* JADX WARN: Removed duplicated region for block: B:227:0x0a46  */
        /* JADX WARN: Removed duplicated region for block: B:231:0x0a5c A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:235:0x0b26  */
        /* JADX WARN: Removed duplicated region for block: B:238:0x0b32  */
        /* JADX WARN: Removed duplicated region for block: B:239:0x0b38  */
        /* JADX WARN: Removed duplicated region for block: B:242:0x0b6b  */
        /* JADX WARN: Removed duplicated region for block: B:246:0x0b81 A[ADDED_TO_REGION] */
        /* JADX WARN: Removed duplicated region for block: B:250:0x0bdc  */
        /* JADX WARN: Removed duplicated region for block: B:274:0x0d5e  */
        /* JADX WARN: Removed duplicated region for block: B:277:0x0da4  */
        /* JADX WARN: Removed duplicated region for block: B:41:0x0120  */
        /* JADX WARN: Removed duplicated region for block: B:42:0x0126  */
        /* JADX WARN: Removed duplicated region for block: B:479:0x1dc9  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final void invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope r213, androidx.compose.runtime.Composer r214, int r215) {
            /*
                Method dump skipped, instructions count: 7746
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt.C00383.invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope, androidx.compose.runtime.Composer, int):void");
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private static final androidx.compose.ui.graphics.Path posterGlyph(char letter) {
        androidx.compose.ui.graphics.Path $this$posterGlyph_u24lambda_u24945 = AndroidPath_androidKt.Path();
        $this$posterGlyph_u24lambda_u24945.setFillType-oQ8Xj4U(PathFillType.Companion.getEvenOdd-Rg-k1Os());
        switch (letter) {
            case 'A':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 100, 22, 0, 78, 0, 100, 100, 65, 100, 62, 85, 38, 85, 35, 100);
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 41, 64, 50, 23, 59, 64);
                return $this$posterGlyph_u24lambda_u24945;
            case 'B':
            case 'C':
            case 'G':
            case 'J':
            case 'K':
            case 'L':
            case 'P':
            case 'Q':
            case 'V':
            default:
                return $this$posterGlyph_u24lambda_u24945;
            case 'D':
                $this$posterGlyph_u24lambda_u24945.moveTo(0.0f, 0.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(40.0f, 0.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(120.0f, 0.0f, 120.0f, 100.0f, 40.0f, 100.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(0.0f, 100.0f);
                $this$posterGlyph_u24lambda_u24945.close();
                $this$posterGlyph_u24lambda_u24945.moveTo(36.0f, 24.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(73.0f, 24.0f, 73.0f, 76.0f, 36.0f, 76.0f);
                $this$posterGlyph_u24lambda_u24945.close();
                return $this$posterGlyph_u24lambda_u24945;
            case 'E':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 0, 100, 0, 100, 24, 43, 24, 43, 39, 95, 39, 95, 61, 43, 61, 43, 76, 100, 76, 100, 100, 0, 100);
                return $this$posterGlyph_u24lambda_u24945;
            case 'F':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 0, 100, 0, 100, 25, 42, 25, 42, 40, 92, 40, 92, 64, 42, 64, 42, 100, 0, 100);
                return $this$posterGlyph_u24lambda_u24945;
            case 'H':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 0, 36, 0, 36, 37, 64, 37, 64, 0, 100, 0, 100, 100, 64, 100, 64, 62, 36, 62, 36, 100, 0, 100);
                return $this$posterGlyph_u24lambda_u24945;
            case 'I':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 0, 100, 0, 100, 100, 0, 100);
                return $this$posterGlyph_u24lambda_u24945;
            case 'M':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 100, 0, 0, 32, 0, 50, 42, 68, 0, 100, 0, 100, 100, 73, 100, 73, 51, 56, 88, 44, 88, 27, 51, 27, 100);
                return $this$posterGlyph_u24lambda_u24945;
            case 'N':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 100, 0, 0, 34, 0, 67, 51, 67, 0, 100, 0, 100, 100, 67, 100, 33, 49, 33, 100);
                return $this$posterGlyph_u24lambda_u24945;
            case 'O':
                androidx.compose.ui.graphics.Path.addOval$default($this$posterGlyph_u24lambda_u24945, new androidx.compose.ui.geometry.Rect(0.0f, 0.0f, 100.0f, 100.0f), (Path.Direction) null, 2, (Object) null);
                androidx.compose.ui.graphics.Path.addOval$default($this$posterGlyph_u24lambda_u24945, new androidx.compose.ui.geometry.Rect(35.0f, 24.0f, 65.0f, 76.0f), (Path.Direction) null, 2, (Object) null);
                return $this$posterGlyph_u24lambda_u24945;
            case 'R':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 0, 62, 0, 84, 5, 97, 16, 100, 32, 95, 48, 77, 59, 100, 100, 62, 100, 36, 62, 36, 100, 0, 100);
                $this$posterGlyph_u24lambda_u24945.moveTo(36.0f, 21.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(74.0f, 21.0f, 74.0f, 43.0f, 36.0f, 43.0f);
                $this$posterGlyph_u24lambda_u24945.close();
                return $this$posterGlyph_u24lambda_u24945;
            case 'S':
                $this$posterGlyph_u24lambda_u24945.moveTo(92.0f, 4.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(11.0f, -14.0f, -32.0f, 33.0f, 39.0f, 58.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(86.0f, 76.0f, 42.0f, 82.0f, 6.0f, 69.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(3.0f, 95.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(79.0f, 114.0f, 137.0f, 65.0f, 61.0f, 40.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(11.0f, 23.0f, 62.0f, 17.0f, 91.0f, 31.0f);
                $this$posterGlyph_u24lambda_u24945.close();
                return $this$posterGlyph_u24lambda_u24945;
            case 'T':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 0, 100, 0, 100, 25, 68, 25, 68, 100, 32, 100, 32, 25, 0, 25);
                return $this$posterGlyph_u24lambda_u24945;
            case 'U':
                $this$posterGlyph_u24lambda_u24945.moveTo(0.0f, 0.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(34.0f, 0.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(34.0f, 62.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(34.0f, 82.0f, 66.0f, 82.0f, 66.0f, 62.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(66.0f, 0.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(100.0f, 0.0f);
                $this$posterGlyph_u24lambda_u24945.lineTo(100.0f, 62.0f);
                $this$posterGlyph_u24lambda_u24945.cubicTo(100.0f, 113.0f, 0.0f, 113.0f, 0.0f, 62.0f);
                $this$posterGlyph_u24lambda_u24945.close();
                return $this$posterGlyph_u24lambda_u24945;
            case 'W':
                posterGlyph$lambda$945$polygon($this$posterGlyph_u24lambda_u24945, 0, 0, 24, 0, 30, 55, 40, 0, 60, 0, 70, 55, 76, 0, 100, 0, 85, 100, 60, 100, 50, 56, 40, 100, 15, 100);
                return $this$posterGlyph_u24lambda_u24945;
        }
    }

    private static final void posterGlyph$lambda$945$polygon(androidx.compose.ui.graphics.Path $this_apply, int... v) {
        $this_apply.moveTo(v[0], v[1]);
        IntProgression intProgressionStep = RangesKt.step(RangesKt.until(2, v.length), 2);
        int k = intProgressionStep.getFirst();
        int last = intProgressionStep.getLast();
        int step = intProgressionStep.getStep();
        if ((step > 0 && k <= last) || (step < 0 && last <= k)) {
            while (true) {
                $this_apply.lineTo(v[k], v[k + 1]);
                if (k == last) {
                    break;
                } else {
                    k += step;
                }
            }
        }
        $this_apply.close();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PosterWord(final int i, final State<Float> state, Composer $composer, final int $changed) {
        Composer $composer2 = $composer.startRestartGroup(-1424520859);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(i) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(state) ? 32 : 16;
        }
        if (($dirty & 19) == 18 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1424520859, $dirty, -1, "explorer.PosterWord (Year.kt:5396)");
            }
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv = ($dirty & 14) == 4;
            Object it$iv = $composer2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                CharSequence $this$map$iv = posterWords.get(i);
                Collection destination$iv$iv = new ArrayList($this$map$iv.length());
                int i2 = 0;
                while (i2 < $this$map$iv.length()) {
                    char item$iv$iv = $this$map$iv.charAt(i2);
                    destination$iv$iv.add(posterGlyph(item$iv$iv));
                    i2++;
                    invalid$iv = invalid$iv;
                }
                Object value$iv = (List) destination$iv$iv;
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            final List glyphs = (List) it$iv;
            $composer2.endReplaceGroup();
            final List widths = posterWidths.get(i);
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer2.startReplaceGroup(-1224400529);
            boolean invalid$iv2 = (($dirty & 14) == 4) | $composer2.changedInstance(glyphs) | $composer2.changedInstance(widths) | (($dirty & 112) == 32);
            Object it$iv2 = $composer2.rememberedValue();
            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$PosterWord$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        float[] fArr;
                        Object obj;
                        List list;
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        DrawScope.drawRect-n-J9OG0$default($this$Canvas, ((Color) YearKt.posterPaper.get(i)).unbox-impl(), 0L, 0L, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 126, (Object) null);
                        androidx.compose.ui.graphics.Canvas canvas = $this$Canvas.getDrawContext().getCanvas();
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                        float width = Float.intBitsToFloat(bits$iv$iv$iv) * (i == 6 ? 0.89f : 0.94f);
                        long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv2 = (int) (arg0$iv2 & 4294967295L);
                        float height = Float.intBitsToFloat(bits$iv$iv$iv2) * 0.91f;
                        long arg0$iv3 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv3 = (int) (arg0$iv3 >> 32);
                        float x = Float.intBitsToFloat(bits$iv$iv$iv3) * 0.03f;
                        Iterable $this$forEachIndexed$iv = glyphs;
                        List<Float> list2 = widths;
                        int i3 = i;
                        State<Float> state2 = state;
                        int index$iv = 0;
                        float x2 = x;
                        for (Object item$iv : $this$forEachIndexed$iv) {
                            int index$iv2 = index$iv + 1;
                            if (index$iv < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            androidx.compose.ui.graphics.Path path = (androidx.compose.ui.graphics.Path) item$iv;
                            int j = index$iv;
                            float cell = width * list2.get(j).floatValue();
                            float slant = i3 == 6 ? 0.14f : (i3 == 2 && j == 1) ? 0.23f : (i3 == 5 && j % 2 == 0) ? 0.11f : 0.0f;
                            canvas.save();
                            float force = ((Number) state2.getValue()).floatValue() * (j % 2 == 0 ? 1.0f : -0.7f);
                            long arg0$iv4 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv4 = (int) (arg0$iv4 & 4294967295L);
                            canvas.translate(x2 + (cell * slant), Float.intBitsToFloat(bits$iv$iv$iv4) * ((0.027f * force) + 0.045f));
                            AndroidCanvas_androidKt.getNativeCanvas(canvas).rotate(2.0f * force, cell * 0.5f, 0.5f * height);
                            canvas.scale(((0.956f - slant) * cell) / 100.0f, height / 100.0f);
                            AndroidCanvas_androidKt.getNativeCanvas(canvas).skew((-slant) / (0.956f - slant), 0.0f);
                            DrawScope.drawPath-LG529CI$default($this$Canvas, path, ((Color) YearKt.posterInk.get(i3)).unbox-impl(), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 60, (Object) null);
                            canvas.restore();
                            x2 += cell;
                            list2 = list2;
                            index$iv = index$iv2;
                            state2 = state2;
                            i3 = i3;
                        }
                        int index$iv3 = i;
                        switch (index$iv3) {
                            case 0:
                                fArr = new float[]{0.116f, 0.18f, 0.045f, 0.53f, 0.136f, 0.39f, 0.083f, 0.69f};
                                break;
                            case 1:
                            case 3:
                            case 4:
                            default:
                                fArr = null;
                                break;
                            case 2:
                                fArr = new float[]{0.13f, 0.26f, 0.042f, 0.51f, 0.147f, 0.42f, 0.056f, 0.72f};
                                break;
                            case 5:
                                fArr = new float[]{0.135f, 0.07f, 0.052f, 0.31f, 0.137f, 0.21f, 0.083f, 0.46f};
                                break;
                            case 6:
                                fArr = new float[]{0.946f, 0.052f, 0.895f, 0.21f, 0.957f, 0.142f, 0.94f, 0.46f};
                                break;
                        }
                        float[] mark = fArr;
                        if (mark != null) {
                            switch (i) {
                                case 0:
                                    obj = YearKt.posterInk.get(1);
                                    break;
                                case 2:
                                    list = YearKt.posterPaper;
                                    obj = list.get(0);
                                    break;
                                case 5:
                                    list = YearKt.posterInk;
                                    obj = list.get(0);
                                    break;
                                default:
                                    obj = YearKt.posterPaper.get(5);
                                    break;
                            }
                            long pen = ((Color) obj).unbox-impl();
                            androidx.compose.ui.graphics.Path line = AndroidPath_androidKt.Path();
                            long arg0$iv5 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv5 = (int) (arg0$iv5 >> 32);
                            float w = Float.intBitsToFloat(bits$iv$iv$iv5);
                            long arg0$iv6 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv6 = (int) (arg0$iv6 & 4294967295L);
                            float h = Float.intBitsToFloat(bits$iv$iv$iv6);
                            line.moveTo(mark[0] * w, mark[1] * h);
                            int k = 2;
                            int progressionLastElement = ProgressionUtilKt.getProgressionLastElement(2, 6, 2);
                            if (2 <= progressionLastElement) {
                                while (true) {
                                    float x0 = mark[k - 2];
                                    float y0 = mark[k - 1];
                                    float x1 = mark[k];
                                    float y1 = mark[k + 1];
                                    line.cubicTo(w * (((x0 * 0.65f) + (0.35f * x1)) - 0.012f), h * ((0.65f * y0) + (0.35f * y1)), w * ((0.15f * x0) + (0.85f * x1)), h * ((0.15f * y0) + (0.85f * y1) + 0.04f), w * x1, h * y1);
                                    if (k != progressionLastElement) {
                                        k += 2;
                                    }
                                }
                            }
                            DrawScope.drawPath-LG529CI$default($this$Canvas, line, pen, 0.0f, new Stroke(Math.min($this$Canvas.toPx-0680j_4(Dp.constructor-impl((float) 3.4d)), 0.031f * h), 0.0f, StrokeCap.Companion.getRound-KaPHkGw(), StrokeJoin.Companion.getRound-LxFBmk8(), (PathEffect) null, 18, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 52, (Object) null);
                        }
                        if (i == 6) {
                            long j2 = ((Color) YearKt.posterPaper.get(0)).unbox-impl();
                            long arg0$iv7 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv7 = (int) (arg0$iv7 >> 32);
                            float fIntBitsToFloat = Float.intBitsToFloat(bits$iv$iv$iv7) * 0.047f;
                            long arg0$iv8 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv8 = (int) (arg0$iv8 >> 32);
                            float x$iv = Float.intBitsToFloat(bits$iv$iv$iv8) * 0.936f;
                            long arg0$iv9 = $this$Canvas.getSize-NH-jbRc();
                            int bits$iv$iv$iv9 = (int) (arg0$iv9 & 4294967295L);
                            float y$iv = Float.intBitsToFloat(bits$iv$iv$iv9) * 0.805f;
                            long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                            long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                            DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, j2, fIntBitsToFloat, Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L)), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifierFillMaxSize$default, (Function1) it$iv2, $composer2, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.PosterWord.2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i3) {
                    YearKt.PosterWord(i, state, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Modifier paperEdge(Modifier $this$paperEdge, final PagerState pager, final int page) {
        return DrawModifierKt.drawWithContent($this$paperEdge, new Function1<ContentDrawScope, Unit>() { // from class: explorer.YearKt.paperEdge.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                invoke((ContentDrawScope) p1);
                return Unit.INSTANCE;
            }

            public final void invoke(ContentDrawScope $this$drawWithContent) {
                Intrinsics.checkNotNullParameter($this$drawWithContent, "$this$drawWithContent");
                float offset = (page - pager.getCurrentPage()) - pager.getCurrentPageOffsetFraction();
                float amount = (float) Math.sin(RangesKt.coerceIn(Math.abs(offset), 0.0f, 1.0f) * 3.1415925f);
                if (amount >= 0.01f) {
                    long arg0$iv = $this$drawWithContent.getSize-NH-jbRc();
                    int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                    float w = Float.intBitsToFloat(bits$iv$iv$iv);
                    long arg0$iv2 = $this$drawWithContent.getSize-NH-jbRc();
                    int bits$iv$iv$iv2 = (int) (4294967295L & arg0$iv2);
                    float h = Float.intBitsToFloat(bits$iv$iv$iv2);
                    androidx.compose.ui.graphics.Path edge = AndroidPath_androidKt.Path();
                    boolean left = offset > 0.0f;
                    edge.moveTo(left ? w : 0.0f, 0.0f);
                    for (int n = 0; n < 81; n++) {
                        float d = ($this$drawWithContent.toPx-0680j_4(Dp.constructor-impl(9)) + ((((n * 0.025f) / 80.0f) + 0.022f + (((float) Math.sin(n * 49.3f)) * 0.012f) + (((float) Math.cos(n * 11.1f)) * 0.006f)) * w)) * amount;
                        edge.lineTo(left ? d : w - d, (n * h) / 80.0f);
                    }
                    edge.lineTo(left ? w : 0.0f, h);
                    edge.close();
                    androidx.compose.ui.graphics.Canvas c = $this$drawWithContent.getDrawContext().getCanvas();
                    c.save();
                    androidx.compose.ui.graphics.Canvas.clipPath-mtrdD-E$default(c, edge, 0, 2, (Object) null);
                    $this$drawWithContent.drawContent();
                    DrawScope.drawPath-LG529CI$default((DrawScope) $this$drawWithContent, edge, ColorKt.Color(4294964187L), 0.0f, new Stroke($this$drawWithContent.toPx-0680j_4(Dp.constructor-impl(5)) * amount, 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 52, (Object) null);
                    c.restore();
                    return;
                }
                $this$drawWithContent.drawContent();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PosterNotes(final int i, final LocalDate date, final String label, final boolean rest, final boolean current, final boolean live, final Animatable<Float, AnimationVector1D> animatable, final Animatable<Float, AnimationVector1D> animatable2, final float expanded, Composer $composer, final int $changed) {
        Object value$iv;
        Boolean bool;
        int $dirty;
        Animatable ring;
        Animatable arrival;
        Modifier modifier;
        Composer $composer2;
        Composer $composer3;
        Composer $composer4 = $composer.startRestartGroup(1327357455);
        int $dirty2 = $changed;
        if (($changed & 6) == 0) {
            $dirty2 |= $composer4.changed(i) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty2 |= $composer4.changedInstance(date) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty2 |= $composer4.changed(label) ? 256 : 128;
        }
        if (($changed & 3072) == 0) {
            $dirty2 |= $composer4.changed(rest) ? 2048 : 1024;
        }
        if (($changed & 24576) == 0) {
            $dirty2 |= $composer4.changed(current) ? 16384 : 8192;
        }
        if (($changed & 196608) == 0) {
            $dirty2 |= $composer4.changed(live) ? 131072 : 65536;
        }
        if (($changed & 1572864) == 0) {
            $dirty2 |= ($changed & 2097152) == 0 ? $composer4.changed(animatable) : $composer4.changedInstance(animatable) ? 1048576 : 524288;
        }
        if (($changed & 12582912) == 0) {
            $dirty2 |= ($changed & 16777216) == 0 ? $composer4.changed(animatable2) : $composer4.changedInstance(animatable2) ? 8388608 : 4194304;
        }
        if (($changed & 100663296) == 0) {
            $dirty2 |= $composer4.changed(expanded) ? 67108864 : 33554432;
        }
        if (($dirty2 & 38347923) == 38347922 && $composer4.getSkipping()) {
            $composer4.skipToGroupEnd();
            $composer3 = $composer4;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1327357455, $dirty2, -1, "explorer.PosterNotes (Year.kt:5470)");
            }
            $composer4.startReplaceGroup(5004770);
            boolean invalid$iv = $composer4.changed(date);
            Object it$iv = $composer4.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv2 = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer4.updateRememberedValue(value$iv2);
                it$iv = value$iv2;
            }
            Animatable arrival2 = (Animatable) it$iv;
            $composer4.endReplaceGroup();
            $composer4.startReplaceGroup(5004770);
            boolean invalid$iv2 = $composer4.changed(date);
            Object it$iv2 = $composer4.rememberedValue();
            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                value$iv = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
                $composer4.updateRememberedValue(value$iv);
            } else {
                value$iv = it$iv2;
            }
            Animatable ring2 = (Animatable) value$iv;
            $composer4.endReplaceGroup();
            Boolean boolValueOf = Boolean.valueOf(live);
            Boolean boolValueOf2 = Boolean.valueOf(current);
            $composer4.startReplaceGroup(-1224400529);
            boolean z = false;
            boolean invalid$iv3 = (($dirty2 & 458752) == 131072) | $composer4.changedInstance(arrival2) | $composer4.changedInstance(ring2) | (($dirty2 & 14) == 4) | (($dirty2 & 57344) == 16384);
            Object value$iv3 = $composer4.rememberedValue();
            if (invalid$iv3 || value$iv3 == Composer.Companion.getEmpty()) {
                bool = boolValueOf;
                $dirty = $dirty2;
                ring = ring2;
                arrival = arrival2;
                value$iv3 = new YearKt$PosterNotes$1$1(live, arrival2, ring, i, current, null);
                $composer4.updateRememberedValue(value$iv3);
            } else {
                bool = boolValueOf;
                $dirty = $dirty2;
                ring = ring2;
                arrival = arrival2;
            }
            $composer4.endReplaceGroup();
            EffectsKt.LaunchedEffect(bool, boolValueOf2, (Function2) value$iv3, $composer4, (($dirty >> 15) & 14) | (($dirty >> 9) & 112));
            $composer4.startReplaceGroup(1849434622);
            Object it$iv3 = $composer4.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv4 = new Paint(3);
                $composer4.updateRememberedValue(value$iv4);
                it$iv3 = value$iv4;
            }
            final Paint p = (Paint) it$iv3;
            $composer4.endReplaceGroup();
            $composer4.startReplaceGroup(1849434622);
            Object it$iv4 = $composer4.rememberedValue();
            if (it$iv4 == Composer.Companion.getEmpty()) {
                Object value$iv5 = Typeface.create("sans-serif-condensed", 1);
                $composer4.updateRememberedValue(value$iv5);
                it$iv4 = value$iv5;
            }
            final Typeface face = (Typeface) it$iv4;
            $composer4.endReplaceGroup();
            $composer4.startReplaceGroup(1849434622);
            Object it$iv5 = $composer4.rememberedValue();
            if (it$iv5 == Composer.Companion.getEmpty()) {
                Object value$iv6 = new android.graphics.Path();
                $composer4.updateRememberedValue(value$iv6);
                it$iv5 = value$iv6;
            }
            final android.graphics.Path outline = (android.graphics.Path) it$iv5;
            $composer4.endReplaceGroup();
            $composer4.startReplaceGroup(5004770);
            boolean invalid$iv4 = ($dirty & 14) == 4;
            Object it$iv6 = $composer4.rememberedValue();
            if (invalid$iv4 || it$iv6 == Composer.Companion.getEmpty()) {
                Object value$iv7 = Float.valueOf(new float[]{-4.0f, 3.0f, 4.0f, -5.0f, -3.0f, 3.0f, -4.0f}[i]);
                $composer4.updateRememberedValue(value$iv7);
                it$iv6 = value$iv7;
            }
            final float tilt = ((Number) it$iv6).floatValue();
            $composer4.endReplaceGroup();
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer4.startReplaceGroup(-1224400529);
            final Animatable ring3 = ring;
            boolean zChangedInstance = (($dirty & 14) == 4) | ((3670016 & $dirty) == 1048576 || (($dirty & 2097152) != 0 && $composer4.changedInstance(animatable))) | $composer4.changedInstance(p) | $composer4.changedInstance(face) | $composer4.changedInstance(arrival) | (($dirty & 896) == 256) | $composer4.changed(tilt) | (($dirty & 7168) == 2048) | ((57344 & $dirty) == 16384) | ((234881024 & $dirty) == 67108864) | $composer4.changedInstance(ring3);
            if ((29360128 & $dirty) == 8388608 || (($dirty & 16777216) != 0 && $composer4.changedInstance(animatable2))) {
                z = true;
            }
            boolean invalid$iv5 = zChangedInstance | z | $composer4.changedInstance(outline);
            Object value$iv8 = $composer4.rememberedValue();
            if (invalid$iv5 || value$iv8 == Composer.Companion.getEmpty()) {
                modifier = modifierFillMaxSize$default;
                final Animatable animatable3 = arrival;
                $composer2 = $composer4;
                value$iv8 = new Function1<DrawScope, Unit>() { // from class: explorer.YearKt$PosterNotes$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        int i2;
                        int red;
                        Canvas c;
                        int i3;
                        float f;
                        int i4;
                        int i5;
                        long end;
                        long b;
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        Canvas c2 = AndroidCanvas_androidKt.getNativeCanvas($this$Canvas.getDrawContext().getCanvas());
                        long arg0$iv = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                        float w = Float.intBitsToFloat(bits$iv$iv$iv);
                        long arg0$iv2 = $this$Canvas.getSize-NH-jbRc();
                        int bits$iv$iv$iv2 = (int) (arg0$iv2 & 4294967295L);
                        float h = Float.intBitsToFloat(bits$iv$iv$iv2);
                        float u = Math.min(h / 90.0f, $this$Canvas.toPx-0680j_4(Dp.constructor-impl(1)) * 1.35f);
                        boolean z2 = false;
                        boolean narrow = i == 4 && w < 0.8f * h;
                        float t = ((Number) animatable.getValue()).floatValue();
                        if (i == 6 || i == 2 || i == 4) {
                            i2 = -2337;
                        } else {
                            i2 = -15593450;
                        }
                        int ink = i2;
                        p.reset();
                        p.setAntiAlias(true);
                        p.setStrokeCap(Paint.Cap.ROUND);
                        p.setStrokeJoin(Paint.Join.ROUND);
                        p.setTypeface(face);
                        p.setTextAlign(Paint.Align.CENTER);
                        float f2 = 0.65f;
                        if (t > 0.0f) {
                            float cx = w * (narrow ? 0.45f : 0.22f);
                            float n = 0.41f * h;
                            float span = Math.min(0.33f * w, 29 * u);
                            Canvas c3 = c2;
                            long a = invoke$point(cx, span, n, -0.88f, -0.12f);
                            long b2 = invoke$point(cx, span, n, -0.22f, 0.61f);
                            int pass = -708798;
                            long end2 = invoke$point(cx, span, n, 0.96f, -0.76f);
                            float m = RangesKt.coerceIn(5 * t, 0.0f, 1.0f);
                            float n2 = RangesKt.coerceIn((t - 0.2f) * 3.4f, 0.0f, 1.0f);
                            long a2 = end2;
                            int pass2 = 0;
                            for (int i6 = 2; pass2 < i6; i6 = 2) {
                                long color = ColorKt.Color(pass2 == 0 ? 4279702044L : 4294965998L);
                                float span2 = span;
                                float n3 = n2;
                                float width = (pass2 == 0 ? 7.0f : 4.0f) * u;
                                float cx2 = cx;
                                float cy = n;
                                float m2 = m;
                                long end3 = a2;
                                int red2 = pass;
                                int red3 = pass2;
                                long b3 = b2;
                                long a3 = a;
                                Canvas c4 = c3;
                                DrawScope.drawLine-NGM6Ib0$default($this$Canvas, color, a, Offset.plus-MK-Hz9U(a, Offset.times-tuRUvjQ(Offset.minus-MK-Hz9U(b2, a), m)), width, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                                if (n3 > 0.0f) {
                                    end = end3;
                                    b = b3;
                                    DrawScope.drawLine-NGM6Ib0$default($this$Canvas, color, b3, Offset.plus-MK-Hz9U(b3, Offset.times-tuRUvjQ(Offset.minus-MK-Hz9U(end3, b3), n3)), width, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                                } else {
                                    end = end3;
                                    b = b3;
                                }
                                pass2 = red3 + 1;
                                n2 = n3;
                                c3 = c4;
                                span = span2;
                                a = a3;
                                cx = cx2;
                                m = m2;
                                b2 = b;
                                n = cy;
                                pass = red2;
                                a2 = end;
                            }
                            float n4 = n2;
                            c = c3;
                            red = pass;
                            long end4 = a2;
                            if (t > 0.45f) {
                                int j = 0;
                                while (j < 12) {
                                    float time = (t - 0.45f) / 0.55f;
                                    float f3 = 1;
                                    float r = (((j % 5) * 3) + 4) * u * (f3 - ((f3 - time) * (f3 - time)));
                                    float x$iv = ((float) Math.cos(j * 2.4f)) * r;
                                    float y$iv = (((float) Math.sin(j * 2.4f)) * r) + (time * time * u * 3);
                                    long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                                    long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                                    long j2 = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                                    long end5 = end4;
                                    DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, ColorKt.Color(ink), (((j % 3) * 0.46f) + 0.65f) * u, Offset.plus-MK-Hz9U(end5, j2), 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 120, (Object) null);
                                    j++;
                                    n4 = n4;
                                    end4 = end5;
                                }
                                i3 = 4;
                            } else {
                                i3 = 4;
                            }
                        } else {
                            red = -708798;
                            c = c2;
                            i3 = 4;
                        }
                        float scale = RangesKt.coerceAtLeast(((Number) animatable3.getValue()).floatValue(), 0.001f);
                        c.save();
                        if (narrow && label.length() > 5) {
                            z2 = true;
                        }
                        boolean vertical = z2;
                        float f4 = 0.5f;
                        if (!narrow) {
                            switch (i) {
                                case 0:
                                case 3:
                                    f2 = 0.57f;
                                    break;
                                case 1:
                                case 2:
                                    f2 = 0.46f;
                                    break;
                                case 4:
                                default:
                                    f2 = 0.51f;
                                    break;
                                case 5:
                                    break;
                            }
                        } else {
                            f2 = 0.5f;
                        }
                        float mid = f2;
                        Canvas c5 = c;
                        c5.translate(w * mid, ((vertical ? 0.68f : i == 6 ? 0.71f : 0.76f) * h) + ((1 - scale) * h * 0.24f));
                        c5.rotate(tilt + (vertical ? -90.0f : 0.0f));
                        c5.scale(scale, scale);
                        p.setTextSize(13 * u);
                        if (!vertical) {
                            f = (narrow ? 0.93f : 0.79f) * w;
                        } else {
                            f = 0.58f * h;
                        }
                        float maxWidth = f;
                        float f5 = 9;
                        p.setTextScaleX(Math.min(1.0f, RangesKt.coerceAtLeast(maxWidth - (f5 * u), 1.0f) / p.measureText(label)));
                        float f6 = 2;
                        float half = (p.measureText(label) + (f5 * u)) / f6;
                        Paint paint = p;
                        if (!rest) {
                            i4 = -2337;
                        } else {
                            i4 = -15593450;
                        }
                        paint.setColor(i4);
                        float half2 = half;
                        c5.drawRect(-half, (-9) * u, half, f5 * u, p);
                        Paint paint2 = p;
                        if (rest) {
                            i5 = -2337;
                        } else {
                            i5 = -15593450;
                        }
                        paint2.setColor(i5);
                        c5.drawText(label, 0.0f, 4.5f * u, p);
                        p.setTextScaleX(1.0f);
                        if (t > 0.5f) {
                            p.setStrokeWidth(2.1f * u);
                            p.setColor(red);
                            c5.drawLine((-half2) - (f6 * u), f6 * u, (((f6 * half2) + (i3 * u)) * (t - 0.5f) * f6) + (-half2), (-2) * u, p);
                        }
                        c5.restore();
                        if (current && expanded < 0.1f) {
                            float r2 = ((Number) ring3.getValue()).floatValue();
                            float jitter = ((int) (((Number) animatable2.getValue()).floatValue() * ((float) 12))) % 2 == 0 ? 1.0f : -1.0f;
                            outline.reset();
                            int j3 = 0;
                            int i7 = (int) (152 * r2);
                            if (0 <= i7) {
                                while (true) {
                                    float a4 = (j3 * 0.084f) - 1.8f;
                                    float half3 = half2;
                                    float mid2 = mid;
                                    float x = (w * f4) + (((float) Math.cos(a4)) * ((0.52f * w) + (((((float) Math.sin(a4 * 3.3f)) * 1.9f) + jitter) * u)));
                                    float scale2 = scale;
                                    float r3 = r2;
                                    float y = ((h * 0.5f) + (((float) Math.sin(a4)) * ((0.495f * h) + ((u * 2.4f) * ((float) Math.cos(a4 * 2.6f)))))) - ((((float) Math.cos(a4)) * h) * 0.072f);
                                    android.graphics.Path path = outline;
                                    if (j3 == 0) {
                                        path.moveTo(x, y);
                                    } else {
                                        path.lineTo(x, y);
                                    }
                                    if (j3 != i7) {
                                        j3++;
                                        half2 = half3;
                                        scale = scale2;
                                        mid = mid2;
                                        r2 = r3;
                                        f4 = 0.5f;
                                    }
                                }
                            }
                            p.setStyle(Paint.Style.STROKE);
                            p.setStrokeWidth(4 * u);
                            p.setColor(-2011163608);
                            c5.drawPath(outline, p);
                            p.setStrokeWidth(2.5f * u);
                            p.setColor(-1);
                            c5.drawPath(outline, p);
                        }
                    }

                    private static final long invoke$point(float cx, float span, float cy, float x, float y) {
                        float x$iv = (span * x) + cx;
                        float y$iv = (span * y) + cy;
                        long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                        long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                        return Offset.constructor-impl((v1$iv$iv << 32) | (4294967295L & v2$iv$iv));
                    }
                };
                $composer4.updateRememberedValue(value$iv8);
            } else {
                $composer2 = $composer4;
                modifier = modifierFillMaxSize$default;
            }
            $composer2.endReplaceGroup();
            $composer3 = $composer2;
            CanvasKt.Canvas(modifier, (Function1) value$iv8, $composer3, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer3.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.YearKt.PosterNotes.3
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i2) {
                    YearKt.PosterNotes(i, date, label, rest, current, live, animatable, animatable2, expanded, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }
}
