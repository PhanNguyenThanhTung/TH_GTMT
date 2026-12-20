package com.doan2026.ips;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.MotionEvent;
import android.view.View;

import java.util.Locale;

/**
 * Interactive 8x8 m 4-room indoor positioning map matching DoAn 2026 (Cau 2, page 3).
 * Displays 4 rooms (Phong 1..4), 3 BLE beacons (green markers + RSSI circles),
 * localized user position (red marker + coordinates), and legend.
 */
public final class FloorMapView extends View {
    public interface OnMapTouchListener {
        void onMapTouched(double gridX, double gridY);
    }

    private IpsEngine.EstimateResult estimate;
    private boolean simulationMode = false;
    private double simTargetX = 3.0;
    private double simTargetY = 6.0;
    private OnMapTouchListener touchListener;

    private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint activeRoomPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint gridPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint wallPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint axisTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint roomBadgePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint roomTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint circlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint beaconFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint beaconOfflinePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint beaconStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint wavePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint beaconLabelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint userHaloPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint userFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint userCoordBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint userCoordTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint simCrossPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint legendBoxPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint legendTextPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    private float plotLeft;
    private float plotTop;
    private float plotSize;
    private final float density;

    public FloorMapView(Context context) {
        super(context);
        this.density = context.getResources().getDisplayMetrics().density;
        initPaints();
    }

    private float dp(float v) {
        return v * density;
    }

    private void initPaints() {
        bgPaint.setColor(Color.WHITE);
        bgPaint.setStyle(Paint.Style.FILL);

        activeRoomPaint.setColor(Color.parseColor("#E3F2FD"));
        activeRoomPaint.setStyle(Paint.Style.FILL);

        gridPaint.setColor(Color.parseColor("#CBD5E1"));
        gridPaint.setStrokeWidth(dp(1f));
        gridPaint.setStyle(Paint.Style.STROKE);

        wallPaint.setColor(Color.parseColor("#1E293B"));
        wallPaint.setStrokeWidth(dp(2.6f));
        wallPaint.setStyle(Paint.Style.STROKE);

        axisTextPaint.setColor(Color.parseColor("#475569"));
        axisTextPaint.setTextSize(dp(11f));
        axisTextPaint.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        axisTextPaint.setTextAlign(Paint.Align.CENTER);

        roomBadgePaint.setColor(Color.parseColor("#D5DCE4"));
        roomBadgePaint.setStyle(Paint.Style.FILL);

        roomTextPaint.setColor(Color.parseColor("#0F172A"));
        roomTextPaint.setTextSize(dp(12.5f));
        roomTextPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        roomTextPaint.setTextAlign(Paint.Align.CENTER);

        circlePaint.setColor(Color.parseColor("#660284C7"));
        circlePaint.setStyle(Paint.Style.STROKE);
        circlePaint.setStrokeWidth(dp(1.4f));
        circlePaint.setPathEffect(new DashPathEffect(new float[] { dp(6f), dp(4f) }, 0f));

        beaconFillPaint.setColor(Color.parseColor("#689F38"));
        beaconFillPaint.setStyle(Paint.Style.FILL);

        beaconOfflinePaint.setColor(Color.parseColor("#94A3B8"));
        beaconOfflinePaint.setStyle(Paint.Style.FILL);

        beaconStrokePaint.setColor(Color.parseColor("#1E293B"));
        beaconStrokePaint.setStyle(Paint.Style.STROKE);
        beaconStrokePaint.setStrokeWidth(dp(1.6f));

        wavePaint.setColor(Color.parseColor("#0284C7"));
        wavePaint.setStyle(Paint.Style.STROKE);
        wavePaint.setStrokeWidth(dp(1.5f));

        beaconLabelPaint.setColor(Color.parseColor("#0F172A"));
        beaconLabelPaint.setTextSize(dp(10.5f));
        beaconLabelPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        beaconLabelPaint.setTextAlign(Paint.Align.CENTER);

        userHaloPaint.setColor(Color.parseColor("#33E53935"));
        userHaloPaint.setStyle(Paint.Style.FILL);

        userFillPaint.setColor(Color.parseColor("#EF5350"));
        userFillPaint.setStyle(Paint.Style.FILL);

        userCoordBgPaint.setColor(Color.parseColor("#EE1E293B"));
        userCoordBgPaint.setStyle(Paint.Style.FILL);

        userCoordTextPaint.setColor(Color.WHITE);
        userCoordTextPaint.setTextSize(dp(11.5f));
        userCoordTextPaint.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        userCoordTextPaint.setTextAlign(Paint.Align.CENTER);

        simCrossPaint.setColor(Color.parseColor("#99475569"));
        simCrossPaint.setStyle(Paint.Style.STROKE);
        simCrossPaint.setStrokeWidth(dp(1.3f));

        legendBoxPaint.setColor(Color.parseColor("#F8FAFC"));
        legendBoxPaint.setStyle(Paint.Style.FILL);

        legendTextPaint.setColor(Color.parseColor("#1E293B"));
        legendTextPaint.setTextSize(dp(11f));
        legendTextPaint.setTextAlign(Paint.Align.LEFT);
    }

    public void setOnMapTouchListener(OnMapTouchListener listener) {
        this.touchListener = listener;
    }

    public void updateState(IpsEngine.EstimateResult estimate, boolean simulationMode, double simX, double simY) {
        this.estimate = estimate;
        this.simulationMode = simulationMode;
        this.simTargetX = simX;
        this.simTargetY = simY;
        invalidate();
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int width = MeasureSpec.getSize(widthMeasureSpec);
        // Square grid + bottom legend bar
        int desiredHeight = (int) (width + dp(34f));
        setMeasuredDimension(width, desiredHeight);
    }

    private float toPxX(double gx) {
        return (float) (plotLeft + (gx / IpsEngine.GRID_WIDTH_M) * plotSize);
    }

    private float toPxY(double gy) {
        return (float) (plotTop + (1.0 - gy / IpsEngine.GRID_HEIGHT_M) * plotSize);
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (!simulationMode || touchListener == null || plotSize <= 0f) {
            return super.onTouchEvent(event);
        }
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_MOVE) {
            if (getParent() != null) {
                getParent().requestDisallowInterceptTouchEvent(true);
            }
            double gx = ((event.getX() - plotLeft) / plotSize) * IpsEngine.GRID_WIDTH_M;
            double gy = (1.0 - (event.getY() - plotTop) / plotSize) * IpsEngine.GRID_HEIGHT_M;
            gx = Math.max(0.1, Math.min(IpsEngine.GRID_WIDTH_M - 0.1, gx));
            gy = Math.max(0.1, Math.min(IpsEngine.GRID_HEIGHT_M - 0.1, gy));
            touchListener.onMapTouched(gx, gy);
            return true;
        }
        return super.onTouchEvent(event);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }

        float padLeft = dp(28f);
        float padRight = dp(24f);
        float padTop = dp(24f);
        float legendH = dp(38f);
        float padBottom = dp(22f) + legendH;

        plotSize = Math.min(w - padLeft - padRight, h - padTop - padBottom);
        if (plotSize < dp(120f)) {
            return;
        }
        plotLeft = (w - plotSize) / 2f + dp(4f);
        plotTop = padTop;
        float plotRight = plotLeft + plotSize;
        float plotBottom = plotTop + plotSize;

        // 1. White map base
        canvas.drawRect(plotLeft, plotTop, plotRight, plotBottom, bgPaint);

        // 2. Highlight active room
        if (estimate != null && estimate.valid) {
            float rx1 = 0f, ry1 = 0f, rx2 = 0f, ry2 = 0f;
            switch (estimate.roomId) {
                case 1:
                    rx1 = toPxX(0); ry1 = toPxY(4); rx2 = toPxX(4); ry2 = toPxY(0);
                    break;
                case 2:
                    rx1 = toPxX(4); ry1 = toPxY(4); rx2 = toPxX(8); ry2 = toPxY(0);
                    break;
                case 3:
                    rx1 = toPxX(4); ry1 = toPxY(8); rx2 = toPxX(8); ry2 = toPxY(4);
                    break;
                case 4:
                    rx1 = toPxX(0); ry1 = toPxY(8); rx2 = toPxX(4); ry2 = toPxY(4);
                    break;
                default:
                    break;
            }
            if (rx2 > rx1) {
                canvas.drawRect(rx1, ry1, rx2, ry2, activeRoomPaint);
            }
        }

        // 3. 1x1 m grid lines + axis labels (0..8)
        for (int i = 0; i <= 8; i++) {
            float gx = toPxX(i);
            float gy = toPxY(i);
            canvas.drawLine(gx, plotTop, gx, plotBottom, gridPaint);
            canvas.drawLine(plotLeft, gy, plotRight, gy, gridPaint);

            canvas.drawText(String.valueOf(i), gx, plotBottom + dp(15f), axisTextPaint);
            canvas.drawText(String.valueOf(i), plotLeft - dp(12f), gy + dp(4f), axisTextPaint);
        }

        // 4. Room labels matching Page 3 diagram (Phong 1 bottom-left, 2 bottom-right, 3 top-right, 4 top-left)
        drawRoomLabel(canvas, "Phòng 1", 1.5, 0.7, estimate != null && estimate.valid && estimate.roomId == 1);
        drawRoomLabel(canvas, "Phòng 2", 5.5, 0.7, estimate != null && estimate.valid && estimate.roomId == 2);
        drawRoomLabel(canvas, "Phòng 3", 5.5, 4.7, estimate != null && estimate.valid && estimate.roomId == 3);
        drawRoomLabel(canvas, "Phòng 4", 1.5, 4.7, estimate != null && estimate.valid && estimate.roomId == 4);

        // 5. Thick walls (outer border + cross dividers at x=4, y=4)
        canvas.drawRect(plotLeft, plotTop, plotRight, plotBottom, wallPaint);
        canvas.drawLine(toPxX(4), plotTop, toPxX(4), plotBottom, wallPaint);
        canvas.drawLine(plotLeft, toPxY(4), plotRight, toPxY(4), wallPaint);

        // 6. Clipped RSSI distance circles
        if (estimate != null) {
            canvas.save();
            canvas.clipRect(plotLeft, plotTop, plotRight, plotBottom);
            float pxPerMeter = plotSize / (float) IpsEngine.GRID_WIDTH_M;
            for (IpsEngine.NodeSnapshot n : estimate.nodes) {
                if (n.fresh && n.distanceM != null) {
                    canvas.drawCircle(
                            toPxX(n.x),
                            toPxY(n.y),
                            (float) (n.distanceM * estimate.gridScale * pxPerMeter),
                            circlePaint
                    );
                }
            }
            canvas.restore();
        }

        // 7. Simulation touch crosshair
        if (simulationMode) {
            float sx = toPxX(simTargetX);
            float sy = toPxY(simTargetY);
            float arm = dp(7f);
            canvas.drawLine(sx - arm, sy, sx + arm, sy, simCrossPaint);
            canvas.drawLine(sx, sy - arm, sx, sy + arm, simCrossPaint);
        }

        // 8. 3 BLE Beacons (green circles + wave arcs + label)
        if (estimate != null) {
            for (IpsEngine.NodeSnapshot n : estimate.nodes) {
                drawBeaconMarker(canvas, n);
            }
        }

        // 9. Estimated User Position (red circle + coordinate tag)
        if (estimate != null && estimate.valid) {
            float ux = toPxX(estimate.x);
            float uy = toPxY(estimate.y);
            canvas.drawCircle(ux, uy, dp(16f), userHaloPaint);
            canvas.drawCircle(ux, uy, dp(9.5f), userFillPaint);
            canvas.drawCircle(ux, uy, dp(9.5f), beaconStrokePaint);

            String coordStr = String.format(Locale.US, "(%.2f, %.2f)", estimate.x, estimate.y);
            float tw = userCoordTextPaint.measureText(coordStr) + dp(12f);
            float th = dp(20f);
            float tagY = uy + dp(14f);
            if (tagY + th > plotBottom - dp(4f)) {
                tagY = uy - dp(14f) - th;
            }
            float tagLeft = Math.max(plotLeft + dp(2f), Math.min(plotRight - tw - dp(2f), ux - tw / 2f));
            RectF tagRect = new RectF(tagLeft, tagY, tagLeft + tw, tagY + th);
            canvas.drawRoundRect(tagRect, dp(6f), dp(6f), userCoordBgPaint);
            canvas.drawText(coordStr, tagRect.centerX(), tagRect.centerY() + dp(4f), userCoordTextPaint);
        }

        // 10. Legend box at bottom (matching Page 3 of DoAn 2026 PDF)
        float legTop = plotBottom + dp(22f);
        float legBottom = legTop + dp(30f);
        RectF legRect = new RectF(plotLeft, legTop, plotRight, legBottom);
        canvas.drawRoundRect(legRect, dp(8f), dp(8f), legendBoxPaint);
        canvas.drawRoundRect(legRect, dp(8f), dp(8f), gridPaint);

        float cy = legRect.centerY();
        float g1x = plotLeft + dp(16f);
        canvas.drawCircle(g1x, cy, dp(6.5f), beaconFillPaint);
        canvas.drawCircle(g1x, cy, dp(6.5f), beaconStrokePaint);
        canvas.drawText("Thiết bị BLE", g1x + dp(11f), cy + dp(4f), legendTextPaint);

        float g2x = plotLeft + plotSize * 0.48f;
        canvas.drawCircle(g2x, cy, dp(6.5f), userFillPaint);
        canvas.drawCircle(g2x, cy, dp(6.5f), beaconStrokePaint);
        canvas.drawText("Vị trí người dùng", g2x + dp(11f), cy + dp(4f), legendTextPaint);
    }

    private void drawRoomLabel(Canvas canvas, String name, double gx, double gy, boolean active) {
        float cx = toPxX(gx);
        float cy = toPxY(gy);
        float bw = dp(76f);
        float bh = dp(24f);
        RectF r = new RectF(cx - bw / 2f, cy - bh / 2f, cx + bw / 2f, cy + bh / 2f);
        roomBadgePaint.setColor(active ? Color.parseColor("#1B5E7A") : Color.parseColor("#CBD5E1"));
        roomTextPaint.setColor(active ? Color.WHITE : Color.parseColor("#0F172A"));
        canvas.drawRoundRect(r, dp(6f), dp(6f), roomBadgePaint);
        canvas.drawText(name, cx, cy + dp(4.5f), roomTextPaint);
    }

    private void drawBeaconMarker(Canvas canvas, IpsEngine.NodeSnapshot n) {
        float bx = toPxX(n.x);
        float by = toPxY(n.y);
        float rad = dp(9.5f);

        // Draw subtle BLE wave arcs pointing toward center of room
        if (n.fresh) {
            float startAngle;
            if (n.x < 4 && n.y > 4) {
                startAngle = 15f; // top-left -> bottom-right
            } else if (n.x > 4 && n.y > 4) {
                startAngle = 105f; // top-right -> bottom-left
            } else {
                startAngle = 195f; // bottom-right -> top-left
            }
            for (int k = 1; k <= 2; k++) {
                float r = rad + dp(4.5f * k);
                RectF arc = new RectF(bx - r, by - r, bx + r, by + r);
                canvas.drawArc(arc, startAngle, 60f, false, wavePaint);
            }
        }

        canvas.drawCircle(bx, by, rad, n.fresh ? beaconFillPaint : beaconOfflinePaint);
        canvas.drawCircle(bx, by, rad, beaconStrokePaint);

        // Node short ID inside green dot
        beaconLabelPaint.setColor(Color.WHITE);
        beaconLabelPaint.setTextSize(dp(9.5f));
        canvas.drawText("N" + n.id, bx, by + dp(3.5f), beaconLabelPaint);

        // Compact sensor tag near corner
        String tag = n.name;
        if (n.fresh) {
            if (n.angleXDeg != null) {
                tag = String.format(Locale.US, "N%d %+.0f°", n.id, n.angleXDeg);
            } else if (n.tempC != null) {
                tag = String.format(Locale.US, "N%d %.1f°C", n.id, n.tempC);
            }
        }
        beaconLabelPaint.setColor(Color.parseColor("#0F172A"));
        beaconLabelPaint.setTextSize(dp(10f));
        float ty = (n.y > 4) ? (by - dp(12f)) : (by + dp(18f));
        float tx = (n.x < 4) ? (bx + dp(26f)) : (bx - dp(26f));
        canvas.drawText(tag, tx, ty, beaconLabelPaint);
    }
}
