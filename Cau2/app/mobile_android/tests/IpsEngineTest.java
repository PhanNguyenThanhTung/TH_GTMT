import com.doan2026.ips.BeaconDecoder;
import com.doan2026.ips.IpsEngine;

import java.util.Arrays;
import java.util.List;

/**
 * Pure JVM unit tests verifying Android BeaconDecoder and IpsEngine parity with C/Python.
 */
public final class IpsEngineTest {
    private static void check(boolean cond, String msg) {
        if (!cond) {
            throw new AssertionError("FAILED: " + msg);
        }
    }

    public static void main(String[] args) {
        // 1. CustomAdv 12-byte decode (AHT20, DHT11, MPU6050 negative angle)
        byte[] aht = BeaconDecoder.packCustomAdv(1, BeaconDecoder.SENSOR_TYPE_AHT20, 1, 2540, 6120, 0, -55, 0, 80, 7);
        BeaconDecoder.DecodedPacket da = BeaconDecoder.decodeCustomAdv(aht);
        check(da != null && da.nodeId == 1 && "AHT20".equals(da.sensorName), "AHT20 header");
        check(Math.abs(da.tempC - 25.40) < 1e-6 && Math.abs(da.rhPct - 61.20) < 1e-6, "AHT20 values");

        byte[] mpu = BeaconDecoder.packCustomAdv(3, BeaconDecoder.SENSOR_TYPE_MPU6050, 1, -1235, 418, 2860, -55, 80, 0, 12);
        BeaconDecoder.DecodedPacket dm = BeaconDecoder.decodeCustomAdv(mpu);
        check(dm != null && dm.nodeId == 3 && "MPU6050".equals(dm.sensorName), "MPU6050 header");
        check(Math.abs(dm.angleXDeg - (-12.35)) < 1e-6 && Math.abs(dm.angleYDeg - 4.18) < 1e-6, "MPU6050 angles");
        check(Math.abs(dm.chipTempC - 28.60) < 1e-6, "MPU6050 chip temp");

        // 2. Legacy 10-byte Service Data backward compatibility
        byte[] legacy = new byte[] {
                (byte) (1 | (2 << 4)), 1,
                (byte) (2680 & 0xFF), (byte) ((2680 >> 8) & 0xFF),
                (byte) (5850 & 0xFF), (byte) ((5850 >> 8) & 0xFF),
                (byte) -55, 80, 80, 5
        };
        BeaconDecoder.DecodedPacket dl = BeaconDecoder.decodeLegacyServiceData(legacy);
        check(dl != null && dl.nodeId == 2 && Math.abs(dl.tempC - 26.80) < 1e-6, "Legacy 10B decode");

        // 3. Direct trilateration exact check at (3.0, 6.0)
        List<double[]> anchors = Arrays.asList(
                new double[] { 0.0, 8.0, Math.hypot(3.0 - 0.0, 6.0 - 8.0) },
                new double[] { 8.0, 8.0, Math.hypot(3.0 - 8.0, 6.0 - 8.0) },
                new double[] { 8.0, 0.0, Math.hypot(3.0 - 8.0, 6.0 - 0.0) }
        );
        double[] pos = IpsEngine.trilaterate2D(anchors);
        check(pos != null && Math.hypot(pos[0] - 3.0, pos[1] - 6.0) < 0.05, "Trilaterate (3,6)");

        // 4. Full 4-room localization check
        Object[][] cases = {
                { 1.5, 1.5, "Phòng 1" },
                { 6.5, 2.0, "Phòng 2" },
                { 6.2, 6.4, "Phòng 3" },
                { 2.0, 6.5, "Phòng 4" },
        };
        for (Object[] c : cases) {
            double tx = (Double) c[0];
            double ty = (Double) c[1];
            String expected = (String) c[2];
            IpsEngine eng = new IpsEngine();
            eng.emitSimulatedPackets(tx, ty, 1000L, false);
            IpsEngine.EstimateResult est = eng.estimatePosition(1200L);
            check(est.valid, "Valid estimate for " + expected);
            check(expected.equals(est.roomName), "Expected " + expected + ", got " + est.roomName);
            check(Math.hypot(est.x - tx, est.y - ty) < 0.6, "Position error for " + expected);
            check("AHT20".equals(est.nodes.get(0).sensorName), "Node 1 AHT20");
            check("DHT11".equals(est.nodes.get(1).sensorName), "Node 2 DHT11");
            check("MPU6050".equals(est.nodes.get(2).sensorName), "Node 3 MPU6050");
        }

        // 5. Small-room / near-Node1 & near-Node3 anti-collapse regression
        IpsEngine small = new IpsEngine();
        small.ingestAdvertisement("01", "DA26_N1", -40, null, null, 2000L);
        small.ingestAdvertisement("02", "DA26_N2", -60, null, null, 2000L);
        small.ingestAdvertisement("03", "DA26_N3", -64, null, null, 2000L);
        IpsEngine.EstimateResult rN1 = small.estimatePosition(2100L);
        check(rN1.valid && "Phòng 4".equals(rN1.roomName) && rN1.x < 4.0 && rN1.y > 4.0, "Near N1 lands in Phong 4");

        IpsEngine small3 = new IpsEngine();
        small3.ingestAdvertisement("01", "DA26_N1", -64, null, null, 2000L);
        small3.ingestAdvertisement("02", "DA26_N2", -60, null, null, 2000L);
        small3.ingestAdvertisement("03", "DA26_N3", -40, null, null, 2000L);
        IpsEngine.EstimateResult rN3 = small3.estimatePosition(2100L);
        check(rN3.valid && "Phòng 2".equals(rN3.roomName) && rN3.x > 4.0 && rN3.y < 4.0, "Near N3 lands in Phong 2");

        // 6. Per-node calibration + 4m room span scaling
        IpsEngine spanEng = new IpsEngine();
        spanEng.setNodeCalibration(-46.0, -48.0, -47.0, 2.0, 0.35, 4.0);
        spanEng.ingestAdvertisement("01", "DA26_N1", -42, null, null, 3000L);
        spanEng.ingestAdvertisement("02", "DA26_N2", -54, null, null, 3000L);
        spanEng.ingestAdvertisement("03", "DA26_N3", -58, null, null, 3000L);
        IpsEngine.EstimateResult rSpan = spanEng.estimatePosition(3100L);
        check(rSpan.valid && "Phòng 4".equals(rSpan.roomName), "4m span near N1 lands in Phong 4");

        // 7. Room 1 (no-board corner) stability across smaller spaces and weak equalized RSSIs
        int[][] room1Cases = {
                { -58, -64, -58 },
                { -55, -63, -56 },
                { -62, -63, -62 },
        };
        for (int[] rc : room1Cases) {
            IpsEngine r1Eng = new IpsEngine();
            r1Eng.ingestAdvertisement("01", "DA26_N1", rc[0], null, null, 4000L);
            r1Eng.ingestAdvertisement("02", "DA26_N2", rc[1], null, null, 4000L);
            r1Eng.ingestAdvertisement("03", "DA26_N3", rc[2], null, null, 4000L);
            IpsEngine.EstimateResult rr1 = r1Eng.estimatePosition(4100L);
            check(rr1.valid && "Phòng 1".equals(rr1.roomName), "Expected Phong 1 for weak/corner RSSI");
        }

        // 8. 10Hz jitter stays in Phong 1, then smoothly transitions when walking near N1 (Phong 4)
        IpsEngine walk = new IpsEngine();
        int[][] jitter = { { -61, -66, -63 }, { -64, -67, -61 }, { -62, -65, -63 }, { -61, -64, -62 } };
        for (int s = 0; s < jitter.length; s++) {
            long t = 5000L + s * 100L;
            walk.ingestAdvertisement("01", "DA26_N1", jitter[s][0], null, null, t);
            walk.ingestAdvertisement("02", "DA26_N2", jitter[s][1], null, null, t);
            walk.ingestAdvertisement("03", "DA26_N3", jitter[s][2], null, null, t);
            check("Phòng 1".equals(walk.estimatePosition(t + 50L).roomName), "Room 1 must stay stable under jitter");
        }
        for (int s = 0; s < 20; s++) {
            long t = 6000L + s * 100L;
            walk.ingestAdvertisement("01", "DA26_N1", -43, null, null, t);
            walk.ingestAdvertisement("02", "DA26_N2", -61, null, null, t);
            walk.ingestAdvertisement("03", "DA26_N3", -68, null, null, t);
        }
        check("Phòng 4".equals(walk.estimatePosition(8100L).roomName), "Walk near N1 switches to Phong 4");

        System.out.println("ANDROID JAVA IPS UNIT TESTS PASSED!");
    }
}
