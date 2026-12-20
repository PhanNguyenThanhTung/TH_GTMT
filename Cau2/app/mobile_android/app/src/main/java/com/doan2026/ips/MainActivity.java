package com.doan2026.ips;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothManager;
import android.bluetooth.le.BluetoothLeScanner;
import android.bluetooth.le.ScanCallback;
import android.bluetooth.le.ScanFilter;
import android.bluetooth.le.ScanRecord;
import android.bluetooth.le.ScanResult;
import android.bluetooth.le.ScanSettings;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelUuid;
import android.os.SystemClock;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Main screen for DoAn 2026 Cau 2 Android IPS app.
 * Scans BLE beacons DA26_N1 (AHT20), DA26_N2 (DHT11), DA26_N3 (MPU6050),
 * computes 2D indoor position + room (Phong 1..4), and displays all 3 sensors live.
 */
public final class MainActivity extends Activity {
    private static final int REQ_BLE_PERMS = 2026;
    private static final ParcelUuid LEGACY_SERVICE_UUID = ParcelUuid.fromString(BeaconDecoder.SERVICE_UUID);

    private final IpsEngine engine = new IpsEngine();
    private final Handler uiHandler = new Handler(Looper.getMainLooper());

    private BluetoothAdapter bluetoothAdapter;
    private BluetoothLeScanner bleScanner;
    private boolean scanning = false;
    private boolean simulationMode = false;
    private double simUserX = 3.0;
    private double simUserY = 6.0;

    private TextView tvStatusPill;
    private TextView tvRoomHeadline;
    private TextView tvCoordDetail;
    private TextView tvMapHint;
    private Button btnScan;
    private Button btnSim;
    private FloorMapView floorMapView;

    private final TextView[] tvNodeBadge = new TextView[4];
    private final TextView[] tvNodeSensor = new TextView[4];
    private final TextView[] tvNodeBle = new TextView[4];
    private final Boolean[] lastBadgeFresh = new Boolean[4];

    private final Runnable refreshRunnable = new Runnable() {
        @Override
        public void run() {
            long now = SystemClock.elapsedRealtime();
            if (simulationMode) {
                engine.emitSimulatedPackets(simUserX, simUserY, now, true);
            }
            renderState(now);
            uiHandler.postDelayed(this, 200L);
        }
    };

    private final ScanCallback scanCallback = new ScanCallback() {
        @Override
        public void onScanResult(int callbackType, ScanResult result) {
            handleScanResult(result);
        }

        @Override
        public void onBatchScanResults(List<ScanResult> results) {
            for (ScanResult r : results) {
                handleScanResult(r);
            }
        }

        @Override
        public void onScanFailed(int errorCode) {
            scanning = false;
            updateControlButtons();
            Toast.makeText(
                    MainActivity.this,
                    "Lỗi quét BLE (mã " + errorCode + ")",
                    Toast.LENGTH_SHORT
            ).show();
        }
    };

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        BluetoothManager bm = (BluetoothManager) getSystemService(Context.BLUETOOTH_SERVICE);
        if (bm != null) {
            bluetoothAdapter = bm.getAdapter();
        }

        buildUi();
        renderState(SystemClock.elapsedRealtime());
    }

    @Override
    protected void onResume() {
        super.onResume();
        uiHandler.removeCallbacks(refreshRunnable);
        uiHandler.post(refreshRunnable);
    }

    @Override
    protected void onPause() {
        super.onPause();
        uiHandler.removeCallbacks(refreshRunnable);
    }

    @Override
    protected void onDestroy() {
        stopBleScan();
        super.onDestroy();
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private GradientDrawable roundedBox(int fillColor, int strokeColor, int radiusDp) {
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(fillColor);
        gd.setCornerRadius(dp(radiusDp));
        if (strokeColor != 0) {
            gd.setStroke(dp(1), strokeColor);
        }
        return gd;
    }

    private void buildUi() {
        ScrollView scroll = new ScrollView(this);
        scroll.setBackgroundColor(Color.parseColor("#F3F5F8"));
        scroll.setFillViewport(true);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(14), dp(14), dp(14), dp(22));
        scroll.addView(root, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
        ));

        // 1. Header Bar
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(14), dp(12), dp(14), dp(12));
        header.setBackground(roundedBox(Color.parseColor("#1B5E7A"), 0, 14));

        LinearLayout titleCol = new LinearLayout(this);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        TextView tvTitle = new TextView(this);
        tvTitle.setText("Định Vị Trong Nhà BLE");
        tvTitle.setTextColor(Color.WHITE);
        tvTitle.setTextSize(18f);
        tvTitle.setTypeface(null, Typeface.BOLD);
        titleCol.addView(tvTitle);

        TextView tvSub = new TextView(this);
        tvSub.setText("Đồ án 2026 - Câu 2 (DA26_N1 / N2 / N3)");
        tvSub.setTextColor(Color.parseColor("#D6ECF5"));
        tvSub.setTextSize(12f);
        titleCol.addView(tvSub);

        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        header.addView(titleCol, titleLp);

        tvStatusPill = new TextView(this);
        tvStatusPill.setText("ĐÃ DỪNG");
        tvStatusPill.setTextColor(Color.WHITE);
        tvStatusPill.setTextSize(11f);
        tvStatusPill.setTypeface(null, Typeface.BOLD);
        tvStatusPill.setPadding(dp(10), dp(5), dp(10), dp(5));
        tvStatusPill.setBackground(roundedBox(Color.parseColor("#475569"), 0, 12));
        header.addView(tvStatusPill);

        root.addView(header, marginLp(0, 0, 0, 10));

        // 2. Current Position Card
        LinearLayout posCard = new LinearLayout(this);
        posCard.setOrientation(LinearLayout.VERTICAL);
        posCard.setPadding(dp(14), dp(12), dp(14), dp(12));
        posCard.setBackground(roundedBox(Color.WHITE, Color.parseColor("#DCE2EA"), 14));

        tvRoomHeadline = new TextView(this);
        tvRoomHeadline.setText("Chờ đủ 3 thiết bị BLE (0/3)");
        tvRoomHeadline.setTextColor(Color.parseColor("#0F172A"));
        tvRoomHeadline.setTextSize(18f);
        tvRoomHeadline.setTypeface(null, Typeface.BOLD);
        posCard.addView(tvRoomHeadline);

        tvCoordDetail = new TextView(this);
        tvCoordDetail.setText("Tọa độ ước lượng: ( -- , -- ) m  |  RSSI 1m: -55 dBm, n: 2.2");
        tvCoordDetail.setTextColor(Color.parseColor("#475569"));
        tvCoordDetail.setTextSize(12.5f);
        tvCoordDetail.setPadding(0, dp(4), 0, 0);
        posCard.addView(tvCoordDetail);

        root.addView(posCard, marginLp(0, 0, 0, 10));

        // 3. Action Buttons Row
        LinearLayout btnRow = new LinearLayout(this);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);

        btnScan = makeActionButton("Quét BLE", Color.parseColor("#1B5E7A"), Color.WHITE);
        btnScan.setOnClickListener(v -> toggleBleScan());

        btnSim = makeActionButton("Mô phỏng", Color.parseColor("#FFFFFF"), Color.parseColor("#1B5E7A"));
        btnSim.setOnClickListener(v -> toggleSimulationMode());

        Button btnCalib = makeActionButton("Hiệu chuẩn", Color.parseColor("#FFFFFF"), Color.parseColor("#334155"));
        btnCalib.setOnClickListener(v -> showCalibrationDialog());

        btnRow.addView(btnScan, weightLp(0, 0, 6, 0));
        btnRow.addView(btnSim, weightLp(3, 0, 3, 0));
        btnRow.addView(btnCalib, weightLp(6, 0, 0, 0));
        root.addView(btnRow, marginLp(0, 0, 0, 10));

        // 4. 4-Room Floor Map Card
        LinearLayout mapCard = new LinearLayout(this);
        mapCard.setOrientation(LinearLayout.VERTICAL);
        mapCard.setPadding(dp(10), dp(10), dp(10), dp(10));
        mapCard.setBackground(roundedBox(Color.WHITE, Color.parseColor("#DCE2EA"), 14));

        tvMapHint = new TextView(this);
        tvMapHint.setText("Bản đồ lưới 8 x 8 m (4 phòng) - Bấm Quét BLE hoặc Mô phỏng");
        tvMapHint.setTextColor(Color.parseColor("#475569"));
        tvMapHint.setTextSize(12f);
        tvMapHint.setPadding(dp(4), 0, dp(4), dp(6));
        mapCard.addView(tvMapHint);

        floorMapView = new FloorMapView(this);
        floorMapView.setOnMapTouchListener((gx, gy) -> {
            simUserX = gx;
            simUserY = gy;
            long now = SystemClock.elapsedRealtime();
            engine.emitSimulatedPackets(simUserX, simUserY, now, false);
            renderState(now);
        });
        mapCard.addView(floorMapView, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
        ));

        root.addView(mapCard, marginLp(0, 0, 0, 12));

        // 5. Sensor Telemetry Section
        TextView tvSection = new TextView(this);
        tvSection.setText("DỮ LIỆU CẢM BIẾN TẠI 3 VỊ TRÍ QUẢNG BÁ");
        tvSection.setTextColor(Color.parseColor("#334155"));
        tvSection.setTextSize(12f);
        tvSection.setTypeface(null, Typeface.BOLD);
        tvSection.setPadding(dp(4), 0, 0, dp(6));
        root.addView(tvSection);

        String[][] nodeMeta = {
                { "1", "Node 1 - DA26_N1 (AHT20)", "Vị trí (0.0, 8.0) m | Phòng 4 | I2C0 (0x38)" },
                { "2", "Node 2 - DA26_N2 (DHT11)", "Vị trí (8.0, 8.0) m | Phòng 3 | EXP_6 (PC01)" },
                { "3", "Node 3 - DA26_N3 (MPU6050)", "Vị trí (8.0, 0.0) m | Phòng 2 | I2C0 (0x68, AD0=0)" },
        };
        for (String[] m : nodeMeta) {
            int nid = Integer.parseInt(m[0]);
            root.addView(buildNodeCard(nid, m[1], m[2]), marginLp(0, 0, 0, 8));
        }

        setContentView(scroll);
        updateControlButtons();
    }

    private LinearLayout.LayoutParams marginLp(int l, int t, int r, int b) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
        );
        lp.setMargins(dp(l), dp(t), dp(r), dp(b));
        return lp;
    }

    private LinearLayout.LayoutParams weightLp(int l, int t, int r, int b) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dp(42), 1f);
        lp.setMargins(dp(l), dp(t), dp(r), dp(b));
        return lp;
    }

    private Button makeActionButton(String text, int bgColor, int textColor) {
        Button btn = new Button(this);
        btn.setText(text);
        btn.setAllCaps(false);
        btn.setTextSize(13f);
        btn.setTypeface(null, Typeface.BOLD);
        btn.setTextColor(textColor);
        btn.setBackground(roundedBox(bgColor, Color.parseColor("#CBD5E1"), 10));
        btn.setPadding(dp(6), 0, dp(6), 0);
        return btn;
    }

    private View buildNodeCard(int nid, String title, String subtitle) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(12), dp(10), dp(12), dp(10));
        card.setBackground(roundedBox(Color.WHITE, Color.parseColor("#DCE2EA"), 12));

        LinearLayout topRow = new LinearLayout(this);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);

        TextView tvName = new TextView(this);
        tvName.setText(title);
        tvName.setTextColor(Color.parseColor("#0F172A"));
        tvName.setTextSize(14f);
        tvName.setTypeface(null, Typeface.BOLD);
        topRow.addView(tvName, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView badge = new TextView(this);
        badge.setText("OFFLINE");
        badge.setTextColor(Color.WHITE);
        badge.setTextSize(10.5f);
        badge.setTypeface(null, Typeface.BOLD);
        badge.setPadding(dp(8), dp(3), dp(8), dp(3));
        badge.setBackground(roundedBox(Color.parseColor("#94A3B8"), 0, 10));
        topRow.addView(badge);
        tvNodeBadge[nid] = badge;
        card.addView(topRow);

        TextView tvSub = new TextView(this);
        tvSub.setText(subtitle);
        tvSub.setTextColor(Color.parseColor("#64748B"));
        tvSub.setTextSize(11.5f);
        tvSub.setPadding(0, dp(2), 0, dp(6));
        card.addView(tvSub);

        TextView tvSensor = new TextView(this);
        tvSensor.setText("Chưa có dữ liệu cảm biến");
        tvSensor.setTextColor(Color.parseColor("#1B5E7A"));
        tvSensor.setTextSize(14f);
        tvSensor.setTypeface(null, Typeface.BOLD);
        card.addView(tvSensor);
        tvNodeSensor[nid] = tvSensor;

        TextView tvBle = new TextView(this);
        tvBle.setText("RSSI: -- dBm  |  KC: -- m  |  Gói: 0");
        tvBle.setTextColor(Color.parseColor("#475569"));
        tvBle.setTextSize(11.5f);
        tvBle.setTypeface(Typeface.MONOSPACE);
        tvBle.setPadding(0, dp(4), 0, 0);
        card.addView(tvBle);
        tvNodeBle[nid] = tvBle;

        return card;
    }

    private void updateControlButtons() {
        if (scanning) {
            btnScan.setText("Dừng BLE");
            btnScan.setBackground(roundedBox(Color.parseColor("#C62828"), 0, 10));
            btnScan.setTextColor(Color.WHITE);
        } else {
            btnScan.setText("Quét BLE");
            btnScan.setBackground(roundedBox(Color.parseColor("#1B5E7A"), 0, 10));
            btnScan.setTextColor(Color.WHITE);
        }

        if (simulationMode) {
            btnSim.setText("Tắt Mô phỏng");
            btnSim.setBackground(roundedBox(Color.parseColor("#2E7D32"), 0, 10));
            btnSim.setTextColor(Color.WHITE);
            tvStatusPill.setText("MÔ PHỎNG");
            tvStatusPill.setBackground(roundedBox(Color.parseColor("#2E7D32"), 0, 12));
            tvMapHint.setText("Chế độ Mô phỏng: chạm/kéo trực tiếp trên bản đồ 4 phòng để kiểm thử");
        } else if (scanning) {
            btnSim.setText("Mô phỏng");
            btnSim.setBackground(roundedBox(Color.WHITE, Color.parseColor("#CBD5E1"), 10));
            btnSim.setTextColor(Color.parseColor("#1B5E7A"));
            tvStatusPill.setText("BLE QUÉT");
            tvStatusPill.setBackground(roundedBox(Color.parseColor("#0284C7"), 0, 12));
            tvMapHint.setText("Đang quét trực tiếp DA26_N1, DA26_N2, DA26_N3 (Company ID 0x02FF)");
        } else {
            btnSim.setText("Mô phỏng");
            btnSim.setBackground(roundedBox(Color.WHITE, Color.parseColor("#CBD5E1"), 10));
            btnSim.setTextColor(Color.parseColor("#1B5E7A"));
            tvStatusPill.setText("ĐÃ DỪNG");
            tvStatusPill.setBackground(roundedBox(Color.parseColor("#475569"), 0, 12));
            tvMapHint.setText("Bản đồ lưới 8 x 8 m (4 phòng) - Bấm Quét BLE hoặc Mô phỏng");
        }
    }

    private void toggleSimulationMode() {
        if (simulationMode) {
            simulationMode = false;
            engine.resetReadings();
        } else {
            stopBleScan();
            engine.resetReadings();
            simulationMode = true;
            engine.emitSimulatedPackets(simUserX, simUserY, SystemClock.elapsedRealtime(), false);
        }
        updateControlButtons();
        renderState(SystemClock.elapsedRealtime());
    }

    private void toggleBleScan() {
        if (scanning) {
            stopBleScan();
            updateControlButtons();
            return;
        }
        if (simulationMode) {
            simulationMode = false;
            engine.resetReadings();
        }
        if (bluetoothAdapter == null) {
            Toast.makeText(this, "Thiết bị không hỗ trợ Bluetooth LE", Toast.LENGTH_LONG).show();
            return;
        }
        if (!bluetoothAdapter.isEnabled()) {
            Toast.makeText(this, "Hãy bật Bluetooth trên điện thoại trước khi quét", Toast.LENGTH_LONG).show();
            try {
                startActivity(new Intent(BluetoothAdapter.ACTION_REQUEST_ENABLE));
            } catch (Exception ignored) {
                // Ignore if permission prevents auto-prompt
            }
            return;
        }
        List<String> missing = getMissingBlePermissions();
        if (!missing.isEmpty()) {
            requestPermissions(missing.toArray(new String[0]), REQ_BLE_PERMS);
            return;
        }
        startBleScanInternal();
    }

    private List<String> getMissingBlePermissions() {
        List<String> needed = new ArrayList<>();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            if (checkSelfPermission(Manifest.permission.BLUETOOTH_SCAN) != PackageManager.PERMISSION_GRANTED) {
                needed.add(Manifest.permission.BLUETOOTH_SCAN);
            }
            if (checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) != PackageManager.PERMISSION_GRANTED) {
                needed.add(Manifest.permission.BLUETOOTH_CONNECT);
            }
            if (checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
                needed.add(Manifest.permission.ACCESS_FINE_LOCATION);
            }
        } else {
            if (checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
                needed.add(Manifest.permission.ACCESS_FINE_LOCATION);
            }
        }
        return needed;
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQ_BLE_PERMS) {
            if (getMissingBlePermissions().isEmpty()) {
                startBleScanInternal();
            } else {
                Toast.makeText(
                        this,
                        "Cần cấp quyền Bluetooth và Vị trí để quét 3 thiết bị BLE",
                        Toast.LENGTH_LONG
                ).show();
            }
        }
    }

    private void startBleScanInternal() {
        if (bluetoothAdapter == null) {
            return;
        }
        bleScanner = bluetoothAdapter.getBluetoothLeScanner();
        if (bleScanner == null) {
            Toast.makeText(this, "Không khởi tạo được BluetoothLeScanner", Toast.LENGTH_SHORT).show();
            return;
        }
        List<ScanFilter> filters = new ArrayList<>();
        filters.add(new ScanFilter.Builder()
                .setManufacturerData(BeaconDecoder.COMPANY_ID, new byte[] { 0x01 }, new byte[] { 0x0F })
                .build());
        filters.add(new ScanFilter.Builder()
                .setServiceData(LEGACY_SERVICE_UUID, new byte[] { 0x01 }, new byte[] { 0x0F })
                .build());
        filters.add(new ScanFilter.Builder().setDeviceName("DA26_N1").build());
        filters.add(new ScanFilter.Builder().setDeviceName("DA26_N2").build());
        filters.add(new ScanFilter.Builder().setDeviceName("DA26_N3").build());

        ScanSettings settings = new ScanSettings.Builder()
                .setScanMode(ScanSettings.SCAN_MODE_LOW_LATENCY)
                .setReportDelay(0L)
                .setMatchMode(ScanSettings.MATCH_MODE_AGGRESSIVE)
                .setNumOfMatches(ScanSettings.MATCH_NUM_MAX_ADVERTISEMENT)
                .build();
        try {
            bleScanner.startScan(filters, settings, scanCallback);
            scanning = true;
            updateControlButtons();
        } catch (SecurityException se) {
            Toast.makeText(this, "Thiếu quyền quét BLE: " + se.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private void stopBleScan() {
        if (scanning && bleScanner != null) {
            try {
                bleScanner.stopScan(scanCallback);
            } catch (SecurityException ignored) {
                // Safe shutdown
            }
        }
        scanning = false;
    }

    private void handleScanResult(ScanResult result) {
        if (result == null || simulationMode) {
            return;
        }
        ScanRecord record = result.getScanRecord();
        String name = record != null ? record.getDeviceName() : null;
        String address = "";
        if (result.getDevice() != null) {
            address = result.getDevice().getAddress();
            if (name == null || name.isEmpty()) {
                try {
                    name = result.getDevice().getName();
                } catch (SecurityException ignored) {
                    // Device name optional if manufacturer payload has nodeId
                }
            }
        }
        byte[] mfg = (record != null) ? record.getManufacturerSpecificData(BeaconDecoder.COMPANY_ID) : null;
        byte[] svc = (record != null) ? record.getServiceData(LEGACY_SERVICE_UUID) : null;

        engine.ingestAdvertisement(
                address,
                name != null ? name : "",
                result.getRssi(),
                mfg,
                svc,
                SystemClock.elapsedRealtime()
        );
    }

    private void renderState(long nowMs) {
        IpsEngine.EstimateResult est = engine.estimatePosition(nowMs);
        if (est.valid) {
            tvRoomHeadline.setText(String.format(Locale.US, "Vị trí hiện tại: %s  (%d/3 BLE)", est.roomName, est.activeCount));
            tvRoomHeadline.setTextColor(Color.parseColor("#1B5E7A"));
            tvCoordDetail.setText(String.format(
                    Locale.US,
                    "Tọa độ: (%.2f, %.2f) m | Phạm vi: %.1fm | RSSI 1m: %.0f | n: %.1f",
                    est.x, est.y, engine.getMapSpanM(), engine.getDefaultRssi1m(), engine.getPathLossN()
            ));
        } else {
            tvRoomHeadline.setText(String.format(Locale.US, "Đang chờ đủ 3 thiết bị BLE (%d/3)", est.activeCount));
            tvRoomHeadline.setTextColor(Color.parseColor("#0F172A"));
            tvCoordDetail.setText(String.format(
                    Locale.US,
                    "Tọa độ: ( -- , -- ) m | Phạm vi: %.1fm | RSSI 1m: %.0f | n: %.1f",
                    engine.getMapSpanM(), engine.getDefaultRssi1m(), engine.getPathLossN()
            ));
        }

        floorMapView.updateState(est, simulationMode, simUserX, simUserY);

        for (IpsEngine.NodeSnapshot n : est.nodes) {
            if (n.id < 1 || n.id > 3) {
                continue;
            }
            TextView badge = tvNodeBadge[n.id];
            if (lastBadgeFresh[n.id] == null || lastBadgeFresh[n.id] != n.fresh) {
                lastBadgeFresh[n.id] = n.fresh;
                if (n.fresh) {
                    badge.setText("ONLINE");
                    badge.setBackground(roundedBox(Color.parseColor("#2E7D32"), 0, 10));
                } else {
                    badge.setText("OFFLINE");
                    badge.setBackground(roundedBox(Color.parseColor("#94A3B8"), 0, 10));
                }
            }
            tvNodeSensor[n.id].setText(n.summary);

            String rssiStr = (n.filteredRssi != null)
                    ? String.format(Locale.US, "%.1f dBm", n.filteredRssi)
                    : "-- dBm";
            String distStr = (n.distanceM != null)
                    ? String.format(Locale.US, "%.2f m", n.distanceM)
                    : "-- m";
            tvNodeBle[n.id].setText(String.format(
                    Locale.US,
                    "RSSI: %s | KC: %s | Gói: %d | %s",
                    rssiStr, distStr, n.packets, n.statusText
            ));
        }
    }

    private void showCalibrationDialog() {
        IpsEngine.EstimateResult est = engine.estimatePosition(SystemClock.elapsedRealtime());

        ScrollView scroll = new ScrollView(this);
        LinearLayout form = new LinearLayout(this);
        form.setOrientation(LinearLayout.VERTICAL);
        form.setPadding(dp(18), dp(10), dp(18), dp(6));
        scroll.addView(form);

        TextView tvLive = new TextView(this);
        StringBuilder liveSb = new StringBuilder("RSSI đang thu:");
        for (IpsEngine.NodeSnapshot n : est.nodes) {
            String v = (n.filteredRssi != null) ? String.format(Locale.US, "%.1f", n.filteredRssi) : "--";
            liveSb.append(String.format(Locale.US, " N%d=%s", n.id, v));
        }
        tvLive.setText(liveSb.toString() + " dBm");
        tvLive.setTextSize(12f);
        tvLive.setTypeface(Typeface.MONOSPACE);
        tvLive.setTextColor(Color.parseColor("#1B5E7A"));
        tvLive.setPadding(0, 0, 0, dp(6));
        form.addView(tvLive);

        EditText etRssiN1 = addLabeledField(form, "RSSI 1m Node 1 (DA26_N1):", String.format(Locale.US, "%.1f", engine.getNodeRssi1m(1)));
        EditText etRssiN2 = addLabeledField(form, "RSSI 1m Node 2 (DA26_N2):", String.format(Locale.US, "%.1f", engine.getNodeRssi1m(2)));
        EditText etRssiN3 = addLabeledField(form, "RSSI 1m Node 3 (DA26_N3):", String.format(Locale.US, "%.1f", engine.getNodeRssi1m(3)));
        EditText etSpan = addLabeledField(form, "Khoảng cách thật giữa 2 góc map (m):", String.format(Locale.US, "%.1f", engine.getMapSpanM()));
        EditText etN = addLabeledField(form, "Hệ số suy hao môi trường (n):", String.format(Locale.US, "%.2f", engine.getPathLossN()));
        EditText etAlpha = addLabeledField(form, "Hệ số lọc mượt EMA (0.05..1.0):", String.format(Locale.US, "%.2f", engine.getEmaAlpha()));

        // Quick 1-tap capture buttons for holding phone 1m from each board
        LinearLayout capRow = new LinearLayout(this);
        capRow.setOrientation(LinearLayout.HORIZONTAL);
        EditText[] rssiEdits = { null, etRssiN1, etRssiN2, etRssiN3 };
        for (IpsEngine.NodeSnapshot n : est.nodes) {
            if (n.id < 1 || n.id > 3) {
                continue;
            }
            Button btnCap = makeActionButton("Lấy N" + n.id, Color.parseColor("#F1F5F9"), Color.parseColor("#0F172A"));
            final int nid = n.id;
            final Double val = n.filteredRssi;
            btnCap.setOnClickListener(v -> {
                if (val != null) {
                    rssiEdits[nid].setText(String.format(Locale.US, "%.1f", val));
                } else {
                    Toast.makeText(this, "Chưa có RSSI cho N" + nid, Toast.LENGTH_SHORT).show();
                }
            });
            capRow.addView(btnCap, weightLp(2, 6, 2, 2));
        }
        form.addView(capRow);

        // Quick environment presets: desk test (2m), small room (4m), full 8x8m map
        LinearLayout presetRow = new LinearLayout(this);
        presetRow.setOrientation(LinearLayout.HORIZONTAL);
        String[][] presets = {
                { "Bàn (2m)", "-46.0", "1.80", "2.0" },
                { "Phòng (4m)", "-48.0", "2.00", "4.0" },
                { "Chuẩn (8m)", "-48.0", "2.00", "8.0" },
        };
        for (String[] p : presets) {
            Button bp = makeActionButton(p[0], Color.parseColor("#E3F2FD"), Color.parseColor("#1B5E7A"));
            bp.setOnClickListener(v -> {
                etRssiN1.setText(p[1]);
                etRssiN2.setText(p[1]);
                etRssiN3.setText(p[1]);
                etN.setText(p[2]);
                etSpan.setText(p[3]);
            });
            presetRow.addView(bp, weightLp(2, 6, 2, 4));
        }
        form.addView(presetRow);

        new AlertDialog.Builder(this)
                .setTitle("Hiệu chuẩn bản đồ & RSSI")
                .setView(scroll)
                .setPositiveButton("Lưu", (d, w) -> {
                    try {
                        double r1 = Double.parseDouble(etRssiN1.getText().toString().trim());
                        double r2 = Double.parseDouble(etRssiN2.getText().toString().trim());
                        double r3 = Double.parseDouble(etRssiN3.getText().toString().trim());
                        double sp = Double.parseDouble(etSpan.getText().toString().trim());
                        double n = Double.parseDouble(etN.getText().toString().trim());
                        double a = Double.parseDouble(etAlpha.getText().toString().trim());
                        engine.setNodeCalibration(r1, r2, r3, n, a, sp);
                        renderState(SystemClock.elapsedRealtime());
                    } catch (NumberFormatException ex) {
                        Toast.makeText(this, "Giá trị số không hợp lệ", Toast.LENGTH_SHORT).show();
                    }
                })
                .setNeutralButton("Xóa dữ liệu cũ", (d, w) -> {
                    engine.resetReadings();
                    renderState(SystemClock.elapsedRealtime());
                })
                .setNegativeButton("Hủy", null)
                .show();
    }

    private EditText addLabeledField(LinearLayout parent, String label, String initialValue) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextSize(13f);
        tv.setPadding(0, dp(6), 0, dp(2));
        parent.addView(tv);

        EditText et = new EditText(this);
        et.setText(initialValue);
        et.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL | InputType.TYPE_NUMBER_FLAG_SIGNED);
        parent.addView(et);
        return et;
    }
}
