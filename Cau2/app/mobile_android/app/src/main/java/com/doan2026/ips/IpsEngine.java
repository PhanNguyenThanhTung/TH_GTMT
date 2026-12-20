package com.doan2026.ips;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;

/**
 * Indoor Positioning System (IPS) engine for Cau 2:
 * EMA RSSI smoothing -> Log-Distance Path Loss -> 2D Trilateration (LS + Gauss-Newton) -> 4-Room mapping.
 */
public final class IpsEngine {
    public static final double GRID_WIDTH_M = 8.0;
    public static final double GRID_HEIGHT_M = 8.0;
    public static final long STALE_TIMEOUT_MS = 10_000L;

    public static final class RoomDef {
        public final int id;
        public final String name;
        public final double xMin;
        public final double xMax;
        public final double yMin;
        public final double yMax;

        public RoomDef(int id, String name, double xMin, double xMax, double yMin, double yMax) {
            this.id = id;
            this.name = name;
            this.xMin = xMin;
            this.xMax = xMax;
            this.yMin = yMin;
            this.yMax = yMax;
        }

        public boolean contains(double x, double y) {
            return x >= xMin && x <= xMax && y >= yMin && y <= yMax;
        }
    }

    public static final class NodeState {
        public final int id;
        public final String name;
        public final double x;
        public final double y;
        public final String roomLabel;
        public final String defaultSensor;
        public final String busInfo;

        public String address = "";
        public Integer rawRssi = null;
        public Double filteredRssi = null;
        public double rssi1m;
        public Double distanceM = null;
        public String sensorName;
        public Double tempC = null;
        public Double rhPct = null;
        public Double angleXDeg = null;
        public Double angleYDeg = null;
        public Double chipTempC = null;
        public String statusText = "Chờ tín hiệu";
        public String summary = "Chưa có dữ liệu";
        public int packets = 0;
        public int seq = 0;
        public long lastSeenMs = 0L;

        public NodeState(
                int id,
                String name,
                double x,
                double y,
                String roomLabel,
                String defaultSensor,
                String busInfo,
                double defaultRssi1m
        ) {
            this.id = id;
            this.name = name;
            this.x = x;
            this.y = y;
            this.roomLabel = roomLabel;
            this.defaultSensor = defaultSensor;
            this.sensorName = defaultSensor;
            this.busInfo = busInfo;
            this.rssi1m = defaultRssi1m;
        }

        public NodeSnapshot snapshot(long nowMs) {
            boolean fresh = lastSeenMs > 0L && (nowMs - lastSeenMs) <= STALE_TIMEOUT_MS;
            return new NodeSnapshot(
                    id, name, x, y, roomLabel, sensorName, busInfo, address,
                    rawRssi, filteredRssi, distanceM, tempC, rhPct, angleXDeg, angleYDeg, chipTempC,
                    statusText, summary, packets, seq, fresh
            );
        }
    }

    public static final class NodeSnapshot {
        public final int id;
        public final String name;
        public final double x;
        public final double y;
        public final String roomLabel;
        public final String sensorName;
        public final String busInfo;
        public final String address;
        public final Integer rawRssi;
        public final Double filteredRssi;
        public final Double distanceM;
        public final Double tempC;
        public final Double rhPct;
        public final Double angleXDeg;
        public final Double angleYDeg;
        public final Double chipTempC;
        public final String statusText;
        public final String summary;
        public final int packets;
        public final int seq;
        public final boolean fresh;

        public NodeSnapshot(
                int id, String name, double x, double y, String roomLabel, String sensorName,
                String busInfo, String address, Integer rawRssi, Double filteredRssi, Double distanceM,
                Double tempC, Double rhPct, Double angleXDeg, Double angleYDeg, Double chipTempC,
                String statusText, String summary, int packets, int seq, boolean fresh
        ) {
            this.id = id;
            this.name = name;
            this.x = x;
            this.y = y;
            this.roomLabel = roomLabel;
            this.sensorName = sensorName;
            this.busInfo = busInfo;
            this.address = address;
            this.rawRssi = rawRssi;
            this.filteredRssi = filteredRssi;
            this.distanceM = distanceM;
            this.tempC = tempC;
            this.rhPct = rhPct;
            this.angleXDeg = angleXDeg;
            this.angleYDeg = angleYDeg;
            this.chipTempC = chipTempC;
            this.statusText = statusText;
            this.summary = summary;
            this.packets = packets;
            this.seq = seq;
            this.fresh = fresh;
        }
    }

    public static final class EstimateResult {
        public final boolean valid;
        public final double x;
        public final double y;
        public final String roomName;
        public final int roomId;
        public final int activeCount;
        public final double gridScale;
        public final List<NodeSnapshot> nodes;

        public EstimateResult(
                boolean valid,
                double x,
                double y,
                String roomName,
                int roomId,
                int activeCount,
                double gridScale,
                List<NodeSnapshot> nodes
        ) {
            this.valid = valid;
            this.x = x;
            this.y = y;
            this.roomName = roomName;
            this.roomId = roomId;
            this.activeCount = activeCount;
            this.gridScale = gridScale;
            this.nodes = nodes;
        }
    }

    private double defaultRssi1m = -48.0;
    private double pathLossN = 2.0;
    private double emaAlpha = 0.15;
    private double mapSpanM = 8.0;
    private int lastRoomId = 0;
    private int simSeq = 0;
    private final Random random = new Random();

    private final List<RoomDef> rooms = new ArrayList<>();
    private final Map<Integer, NodeState> nodes = new LinkedHashMap<>();

    public IpsEngine() {
        rooms.add(new RoomDef(1, "Phòng 1", 0.0, 4.0, 0.0, 4.0));
        rooms.add(new RoomDef(2, "Phòng 2", 4.0, 8.0, 0.0, 4.0));
        rooms.add(new RoomDef(3, "Phòng 3", 4.0, 8.0, 4.0, 8.0));
        rooms.add(new RoomDef(4, "Phòng 4", 0.0, 4.0, 4.0, 8.0));

        nodes.put(1, new NodeState(1, "DA26_N1", 0.0, 8.0, "Phòng 4", "AHT20", "I2C0 (0x38)", defaultRssi1m));
        nodes.put(2, new NodeState(2, "DA26_N2", 8.0, 8.0, "Phòng 3", "DHT11", "EXP_6 (PC01)", defaultRssi1m));
        nodes.put(3, new NodeState(3, "DA26_N3", 8.0, 0.0, "Phòng 2", "MPU6050", "I2C0 (0x68, AD0=0)", defaultRssi1m));
    }

    public static double rssiToDistance(double rssi, double rssi1m, double pathLossN) {
        double n = Math.max(1.0, pathLossN);
        double exp = (rssi1m - rssi) / (10.0 * n);
        double d = Math.pow(10.0, exp);
        return Math.max(0.1, Math.min(50.0, d));
    }

    public static double distanceToRssi(double distanceM, double rssi1m, double pathLossN) {
        double d = Math.max(0.1, distanceM);
        return rssi1m - 10.0 * pathLossN * Math.log10(d);
    }

    private static double calcCost(List<double[]> anchors, double[] weights, double px, double py) {
        double cost = 0.0;
        for (int i = 0; i < anchors.size(); i++) {
            double[] a = anchors.get(i);
            double err = Math.hypot(px - a[0], py - a[1]) - a[2];
            cost += weights[i] * err * err;
        }
        return cost;
    }

    private static double clampGrid(double v, double maxVal) {
        return Math.max(0.0, Math.min(maxVal, v));
    }

    private static double[] runWeightedGn(
            List<double[]> anchors,
            double[] weights,
            double startX,
            double startY
    ) {
        double x = clampGrid(startX, GRID_WIDTH_M);
        double y = clampGrid(startY, GRID_HEIGHT_M);
        double cost = calcCost(anchors, weights, x, y);
        for (int iter = 0; iter < 25; iter++) {
            double j00 = 0.0, j01 = 0.0, j11 = 0.0;
            double g0 = 0.0, g1 = 0.0;
            for (int i = 0; i < anchors.size(); i++) {
                double[] a = anchors.get(i);
                double wi = weights[i];
                double dx = x - a[0];
                double dy = y - a[1];
                double dist = Math.hypot(dx, dy);
                if (dist < 1e-6) {
                    continue;
                }
                double r = dist - a[2];
                double jx = dx / dist;
                double jy = dy / dist;
                j00 += wi * jx * jx;
                j01 += wi * jx * jy;
                j11 += wi * jy * jy;
                g0 += wi * jx * r;
                g1 += wi * jy * r;
            }
            j00 += 1e-3;
            j11 += 1e-3;
            double hdet = j00 * j11 - j01 * j01;
            if (Math.abs(hdet) < 1e-9) {
                break;
            }
            double stepX = -(j11 * g0 - j01 * g1) / hdet;
            double stepY = -(j00 * g1 - j01 * g0) / hdet;
            double snorm = Math.hypot(stepX, stepY);
            if (snorm > 1.2) {
                stepX *= 1.2 / snorm;
                stepY *= 1.2 / snorm;
            }
            double alpha = 1.0;
            boolean accepted = false;
            for (int bt = 0; bt < 5; bt++) {
                double nx = clampGrid(x + alpha * stepX, GRID_WIDTH_M);
                double ny = clampGrid(y + alpha * stepY, GRID_HEIGHT_M);
                double nc = calcCost(anchors, weights, nx, ny);
                if (nc <= cost) {
                    x = nx;
                    y = ny;
                    cost = nc;
                    accepted = true;
                    break;
                }
                alpha *= 0.5;
            }
            if (!accepted || snorm * alpha < 1e-4) {
                break;
            }
        }
        return new double[] { cost, x, y };
    }

    public static double[] trilaterate2D(List<double[]> anchors) {
        if (anchors == null || anchors.size() < 3) {
            return null;
        }
        int n = anchors.size();
        double dmin = Double.MAX_VALUE;
        int bestIdx = 0;
        for (int i = 0; i < n; i++) {
            double d = Math.max(0.1, anchors.get(i)[2]);
            if (d < dmin) {
                dmin = d;
                bestIdx = i;
            }
        }
        double power = (dmin < 2.2) ? 2.8 : 1.5;
        double offset = (dmin < 2.2) ? 0.4 : 1.0;
        double[] weights = new double[n];
        double wsum = 0.0, wcx = 0.0, wcy = 0.0;
        for (int i = 0; i < n; i++) {
            double[] a = anchors.get(i);
            double d = Math.max(0.1, a[2]);
            double w = 1.0 / Math.pow(d + offset, power);
            weights[i] = w;
            wsum += w;
            wcx += a[0] * w;
            wcy += a[1] * w;
        }
        wcx /= wsum;
        wcy /= wsum;

        double x1 = anchors.get(0)[0];
        double y1 = anchors.get(0)[1];
        double d1 = anchors.get(0)[2];
        double ata00 = 0.0, ata01 = 0.0, ata11 = 0.0;
        double atb0 = 0.0, atb1 = 0.0;
        for (int i = 1; i < n; i++) {
            double xi = anchors.get(i)[0];
            double yi = anchors.get(i)[1];
            double di = anchors.get(i)[2];
            double wi = weights[i];
            double a0 = 2.0 * (xi - x1);
            double a1 = 2.0 * (yi - y1);
            double bi = (d1 * d1 - di * di) - (x1 * x1 - xi * xi) - (y1 * y1 - yi * yi);
            ata00 += wi * a0 * a0;
            ata01 += wi * a0 * a1;
            ata11 += wi * a1 * a1;
            atb0 += wi * a0 * bi;
            atb1 += wi * a1 * bi;
        }
        double det = ata00 * ata11 - ata01 * ata01;
        double lx = wcx;
        double ly = wcy;
        if (Math.abs(det) >= 1e-9) {
            lx = (ata11 * atb0 - ata01 * atb1) / det;
            ly = (ata00 * atb1 - ata01 * atb0) / det;
        }

        double[] best = runWeightedGn(anchors, weights, wcx, wcy);
        double[] room1Cand = runWeightedGn(anchors, weights, 2.0, 2.0);
        if (room1Cand[0] < best[0]) {
            best = room1Cand;
        }
        if (Double.isFinite(lx) && Double.isFinite(ly)
                && lx >= -2.0 && lx <= GRID_WIDTH_M + 2.0
                && ly >= -2.0 && ly <= GRID_HEIGHT_M + 2.0) {
            double[] linCand = runWeightedGn(anchors, weights, lx, ly);
            if (linCand[0] < best[0]) {
                best = linCand;
            }
        }
        double[] nearest = anchors.get(bestIdx);
        double[] anchorCand = runWeightedGn(
                anchors,
                weights,
                nearest[0] * 0.9 + wcx * 0.1,
                nearest[1] * 0.9 + wcy * 0.1
        );
        if (anchorCand[0] < best[0]) {
            best = anchorCand;
        }
        return new double[] { Math.round(best[1] * 100.0) / 100.0, Math.round(best[2] * 100.0) / 100.0 };
    }

    public synchronized void setCalibration(double rssi1m, double pathLossN, double emaAlpha) {
        setNodeCalibration(rssi1m, rssi1m, rssi1m, pathLossN, emaAlpha, this.mapSpanM);
    }

    public synchronized void setNodeCalibration(
            double rssi1mN1,
            double rssi1mN2,
            double rssi1mN3,
            double pathLossN,
            double emaAlpha,
            double mapSpanM
    ) {
        double[] perNode = {
                Math.max(-95.0, Math.min(-25.0, rssi1mN1)),
                Math.max(-95.0, Math.min(-25.0, rssi1mN2)),
                Math.max(-95.0, Math.min(-25.0, rssi1mN3)),
        };
        this.defaultRssi1m = (perNode[0] + perNode[1] + perNode[2]) / 3.0;
        this.pathLossN = Math.max(1.2, Math.min(5.0, pathLossN));
        this.emaAlpha = Math.max(0.05, Math.min(1.0, emaAlpha));
        this.mapSpanM = Math.max(1.0, Math.min(25.0, mapSpanM));
        for (NodeState node : nodes.values()) {
            if (node.id >= 1 && node.id <= 3) {
                node.rssi1m = perNode[node.id - 1];
            }
            if (node.filteredRssi != null) {
                node.distanceM = rssiToDistance(node.filteredRssi, node.rssi1m, this.pathLossN);
            }
        }
    }

    public synchronized double getNodeRssi1m(int nodeId) {
        NodeState n = nodes.get(nodeId);
        return n != null ? n.rssi1m : defaultRssi1m;
    }

    public synchronized double getMapSpanM() {
        return mapSpanM;
    }

    public synchronized double getDefaultRssi1m() {
        return defaultRssi1m;
    }

    public synchronized double getPathLossN() {
        return pathLossN;
    }

    public synchronized double getEmaAlpha() {
        return emaAlpha;
    }

    public synchronized void resetReadings() {
        lastRoomId = 0;
        for (NodeState node : nodes.values()) {
            node.rawRssi = null;
            node.filteredRssi = null;
            node.distanceM = null;
            node.tempC = null;
            node.rhPct = null;
            node.angleXDeg = null;
            node.angleYDeg = null;
            node.chipTempC = null;
            node.statusText = "Chờ tín hiệu";
            node.summary = "Chưa có dữ liệu";
            node.packets = 0;
            node.seq = 0;
            node.lastSeenMs = 0L;
        }
    }

    private Integer matchNodeId(String name, BeaconDecoder.DecodedPacket decoded) {
        if (decoded != null && nodes.containsKey(decoded.nodeId)) {
            return decoded.nodeId;
        }
        if (name != null) {
            String upper = name.trim().toUpperCase(Locale.US);
            for (NodeState n : nodes.values()) {
                if (upper.equals(n.name.toUpperCase(Locale.US))) {
                    return n.id;
                }
            }
        }
        return null;
    }

    public synchronized Integer ingestAdvertisement(
            String address,
            String name,
            Integer rssi,
            byte[] mfgData02FF,
            byte[] serviceData,
            long nowMs
    ) {
        BeaconDecoder.DecodedPacket decoded = BeaconDecoder.decodeCustomAdv(mfgData02FF);
        if (decoded == null) {
            decoded = BeaconDecoder.decodeLegacyServiceData(serviceData);
        }
        Integer nid = matchNodeId(name, decoded);
        if (nid == null) {
            return null;
        }
        NodeState node = nodes.get(nid);
        if (node == null) {
            return null;
        }

        node.address = address != null ? address : "";
        node.lastSeenMs = nowMs;
        node.packets++;

        if (decoded != null) {
            if (decoded.sensorType != BeaconDecoder.SENSOR_TYPE_GENERIC) {
                node.sensorName = decoded.sensorName;
            }
            node.tempC = decoded.tempC;
            node.rhPct = decoded.rhPct;
            node.angleXDeg = decoded.angleXDeg;
            node.angleYDeg = decoded.angleYDeg;
            node.chipTempC = decoded.chipTempC;
            node.statusText = decoded.statusText;
            node.summary = BeaconDecoder.formatSummary(decoded, node.defaultSensor);
            node.seq = decoded.seq;
        }

        if (rssi != null) {
            node.rawRssi = rssi;
            if (node.filteredRssi == null) {
                node.filteredRssi = (double) rssi;
            } else {
                node.filteredRssi = emaAlpha * rssi + (1.0 - emaAlpha) * node.filteredRssi;
            }
            node.distanceM = rssiToDistance(node.filteredRssi, node.rssi1m, pathLossN);
        }
        return nid;
    }

    public synchronized void emitSimulatedPackets(double userX, double userY, long nowMs, boolean addNoise) {
        simSeq = (simSeq + 1) & 0xFF;
        double scale = GRID_WIDTH_M / mapSpanM;
        double[][] simValues = {
                { BeaconDecoder.SENSOR_TYPE_AHT20, 2540, 6120, 0 },
                { BeaconDecoder.SENSOR_TYPE_DHT11, 2680, 5850, 0 },
                { BeaconDecoder.SENSOR_TYPE_MPU6050, 1235, -418, 2860 },
        };
        for (int i = 1; i <= 3; i++) {
            NodeState node = nodes.get(i);
            if (node == null) {
                continue;
            }
            double dist = Math.hypot(userX - node.x, userY - node.y) / scale;
            double noise = addNoise ? (random.nextDouble() * 1.4 - 0.7) : 0.0;
            int rssi = (int) Math.round(distanceToRssi(dist, node.rssi1m, pathLossN) + noise);
            double[] sv = simValues[i - 1];
            byte[] payload = BeaconDecoder.packCustomAdv(
                    i,
                    (int) sv[0],
                    BeaconDecoder.STATUS_OK,
                    (int) sv[1],
                    (int) sv[2],
                    (int) sv[3],
                    (int) Math.round(node.rssi1m),
                    (int) Math.round(node.x * 10.0),
                    (int) Math.round(node.y * 10.0),
                    simSeq
            );
            ingestAdvertisement(
                    String.format(Locale.US, "AA:BB:CC:20:26:0%d", i),
                    node.name,
                    rssi,
                    payload,
                    null,
                    nowMs
            );
        }
    }

    public RoomDef resolveRoom(double x, double y) {
        for (RoomDef r : rooms) {
            if (r.contains(x, y)) {
                return r;
            }
        }
        return rooms.get(0);
    }

    private RoomDef findRoomById(int id) {
        for (RoomDef r : rooms) {
            if (r.id == id) {
                return r;
            }
        }
        return rooms.get(0);
    }

    public synchronized EstimateResult estimatePosition(long nowMs) {
        double scale = GRID_WIDTH_M / mapSpanM;
        List<double[]> anchors = new ArrayList<>();
        List<NodeSnapshot> snapshots = new ArrayList<>();
        NodeSnapshot[] activeById = new NodeSnapshot[4];
        for (NodeState node : nodes.values()) {
            NodeSnapshot snap = node.snapshot(nowMs);
            snapshots.add(snap);
            if (snap.fresh && snap.distanceM != null) {
                anchors.add(new double[] { snap.x, snap.y, snap.distanceM * scale });
                if (snap.id >= 1 && snap.id <= 3) {
                    activeById[snap.id] = snap;
                }
            }
        }
        if (anchors.size() >= 3 && activeById[1] != null && activeById[2] != null && activeById[3] != null) {
            double d1 = activeById[1].distanceM * scale;
            double d2 = activeById[2].distanceM * scale;
            double d3 = activeById[3].distanceM * scale;
            if (d2 > d1 * 1.08 && d2 > d3 * 1.08 && Math.min(d1, d3) >= 1.2 && (d1 + d3) < 11.31) {
                double scaleUp = Math.min(6.0, 11.8 / Math.max(0.5, d1 + d3));
                for (double[] a : anchors) {
                    a[2] *= scaleUp;
                }
            }
        }
        double[] pos = trilaterate2D(anchors);
        if (pos == null) {
            lastRoomId = 0;
            return new EstimateResult(false, 0.0, 0.0, null, 0, anchors.size(), scale, snapshots);
        }

        double bx = pos[0];
        double by = pos[1];
        RoomDef room = null;

        if (activeById[1] != null && activeById[2] != null && activeById[3] != null
                && activeById[1].filteredRssi != null
                && activeById[2].filteredRssi != null
                && activeById[3].filteredRssi != null) {
            double[] rel = {
                    activeById[1].filteredRssi - nodes.get(1).rssi1m,
                    activeById[2].filteredRssi - nodes.get(2).rssi1m,
                    activeById[3].filteredRssi - nodes.get(3).rssi1m,
            };
            java.util.Arrays.sort(rel);
            double top1 = rel[2];
            double top2 = rel[1];
            if (top1 <= -10.0 && (top1 - top2) < 4.5 && bx < 4.8 && by < 4.8) {
                bx = Math.round(Math.min(bx, 3.85) * 100.0) / 100.0;
                by = Math.round(Math.min(by, 3.85) * 100.0) / 100.0;
                room = findRoomById(1);
            }
        }

        if (room == null) {
            double margin = 0.55;
            int keptId = 0;
            if (lastRoomId == 1 && bx < 4.0 + margin && by < 4.0 + margin) {
                keptId = 1;
                bx = Math.round(Math.min(bx, 3.95) * 100.0) / 100.0;
                by = Math.round(Math.min(by, 3.95) * 100.0) / 100.0;
            } else if (lastRoomId == 2 && bx > 4.0 - margin && by < 4.0 + margin) {
                keptId = 2;
                bx = Math.round(Math.max(bx, 4.05) * 100.0) / 100.0;
                by = Math.round(Math.min(by, 3.95) * 100.0) / 100.0;
            } else if (lastRoomId == 3 && bx > 4.0 - margin && by > 4.0 - margin) {
                keptId = 3;
                bx = Math.round(Math.max(bx, 4.05) * 100.0) / 100.0;
                by = Math.round(Math.max(by, 4.05) * 100.0) / 100.0;
            } else if (lastRoomId == 4 && bx < 4.0 + margin && by > 4.0 - margin) {
                keptId = 4;
                bx = Math.round(Math.min(bx, 3.95) * 100.0) / 100.0;
                by = Math.round(Math.max(by, 4.05) * 100.0) / 100.0;
            }
            room = (keptId != 0) ? findRoomById(keptId) : resolveRoom(bx, by);
        }

        lastRoomId = room.id;
        return new EstimateResult(true, bx, by, room.name, room.id, anchors.size(), scale, snapshots);
    }
}
