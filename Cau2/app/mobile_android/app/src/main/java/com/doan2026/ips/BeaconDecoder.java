package com.doan2026.ips;

import java.util.Locale;

/**
 * Decodes and packs Cau 2 BLE beacon payloads matching Cau2/common/beacon_protocol.c.
 * Supports 12-byte CustomAdv_t Manufacturer Data (Company ID 0x02FF) and legacy 10-byte Service Data.
 */
public final class BeaconDecoder {
    public static final int COMPANY_ID = 0x02FF;
    public static final String SERVICE_UUID = "9716d472-766d-4dae-95e1-b6ac2026c202";

    public static final int SENSOR_TYPE_GENERIC = 0;
    public static final int SENSOR_TYPE_AHT20 = 1;
    public static final int SENSOR_TYPE_DHT11 = 2;
    public static final int SENSOR_TYPE_MPU6050 = 3;

    public static final int STATUS_OK = 1;
    public static final int STATUS_TIMEOUT = 2;
    public static final int STATUS_CHECKSUM = 3;
    public static final int STATUS_BUS_ERROR = 4;
    public static final int STATUS_PENDING = 5;
    public static final int STATUS_DISABLED = 6;

    private BeaconDecoder() {
    }

    public static final class DecodedPacket {
        public final int version;
        public final int nodeId;
        public final int sensorType;
        public final String sensorName;
        public final int status;
        public final String statusText;
        public final Double tempC;
        public final Double rhPct;
        public final Double angleXDeg;
        public final Double angleYDeg;
        public final Double chipTempC;
        public final int rssi1m;
        public final double posXM;
        public final double posYM;
        public final int seq;

        public DecodedPacket(
                int version,
                int nodeId,
                int sensorType,
                String sensorName,
                int status,
                String statusText,
                Double tempC,
                Double rhPct,
                Double angleXDeg,
                Double angleYDeg,
                Double chipTempC,
                int rssi1m,
                double posXM,
                double posYM,
                int seq
        ) {
            this.version = version;
            this.nodeId = nodeId;
            this.sensorType = sensorType;
            this.sensorName = sensorName;
            this.status = status;
            this.statusText = statusText;
            this.tempC = tempC;
            this.rhPct = rhPct;
            this.angleXDeg = angleXDeg;
            this.angleYDeg = angleYDeg;
            this.chipTempC = chipTempC;
            this.rssi1m = rssi1m;
            this.posXM = posXM;
            this.posYM = posYM;
            this.seq = seq;
        }
    }

    public static String sensorTypeName(int sensorType) {
        switch (sensorType) {
            case SENSOR_TYPE_AHT20:
                return "AHT20";
            case SENSOR_TYPE_DHT11:
                return "DHT11";
            case SENSOR_TYPE_MPU6050:
                return "MPU6050";
            default:
                return "Sensor";
        }
    }

    public static String statusName(int status) {
        switch (status) {
            case STATUS_OK:
                return "OK";
            case STATUS_TIMEOUT:
                return "Timeout";
            case STATUS_CHECKSUM:
                return "Lỗi CRC";
            case STATUS_BUS_ERROR:
                return "Lỗi Bus";
            case STATUS_PENDING:
                return "Đang đo";
            case STATUS_DISABLED:
                return "Chưa gắn";
            default:
                return "Mã " + status;
        }
    }

    private static short readLeI16(byte[] buf, int offset) {
        return (short) ((buf[offset] & 0xFF) | ((buf[offset + 1] & 0xFF) << 8));
    }

    private static int readLeU16(byte[] buf, int offset) {
        return (buf[offset] & 0xFF) | ((buf[offset + 1] & 0xFF) << 8);
    }

    public static DecodedPacket decodeCustomAdv(byte[] payload) {
        if (payload == null || payload.length < 12) {
            return null;
        }
        int version = payload[0] & 0x0F;
        int nodeId = (payload[0] >> 4) & 0x0F;
        if (version != 1 || nodeId == 0) {
            return null;
        }
        int status = payload[1] & 0x0F;
        int sensorType = (payload[1] >> 4) & 0x0F;
        short val1 = readLeI16(payload, 2);
        short val2 = readLeI16(payload, 4);
        short extra = readLeI16(payload, 6);
        int rssi1m = payload[8];
        double posXM = (payload[9] & 0xFF) / 10.0;
        double posYM = (payload[10] & 0xFF) / 10.0;
        int seq = payload[11] & 0xFF;

        Double tempC = null;
        Double rhPct = null;
        Double angleX = null;
        Double angleY = null;
        Double chipTemp = null;
        if (status == STATUS_OK) {
            if (sensorType == SENSOR_TYPE_MPU6050) {
                angleX = Math.round(val1) / 100.0;
                angleY = Math.round(val2) / 100.0;
                chipTemp = Math.round(extra) / 100.0;
                tempC = chipTemp;
            } else {
                tempC = Math.round(val1) / 100.0;
                rhPct = (val2 & 0xFFFF) / 100.0;
            }
        }
        return new DecodedPacket(
                version,
                nodeId,
                sensorType,
                sensorTypeName(sensorType),
                status,
                statusName(status),
                tempC,
                rhPct,
                angleX,
                angleY,
                chipTemp,
                rssi1m,
                posXM,
                posYM,
                seq
        );
    }

    public static DecodedPacket decodeLegacyServiceData(byte[] payload) {
        if (payload == null || payload.length < 10) {
            return null;
        }
        int version = payload[0] & 0x0F;
        int nodeId = (payload[0] >> 4) & 0x0F;
        if (version != 1 || nodeId == 0) {
            return null;
        }
        int status = payload[1] & 0x0F;
        short tempRaw = readLeI16(payload, 2);
        int rhRaw = readLeU16(payload, 4);
        int rssi1m = payload[6];
        double posXM = (payload[7] & 0xFF) / 10.0;
        double posYM = (payload[8] & 0xFF) / 10.0;
        int seq = payload[9] & 0xFF;

        Double tempC = (status == STATUS_OK) ? (tempRaw / 100.0) : null;
        Double rhPct = (status == STATUS_OK) ? (rhRaw / 100.0) : null;
        return new DecodedPacket(
                version,
                nodeId,
                SENSOR_TYPE_GENERIC,
                "Sensor",
                status,
                statusName(status),
                tempC,
                rhPct,
                null,
                null,
                null,
                rssi1m,
                posXM,
                posYM,
                seq
        );
    }

    public static byte[] packCustomAdv(
            int nodeId,
            int sensorType,
            int status,
            int val1X100,
            int val2X100,
            int extraX100,
            int rssi1m,
            int posXDm,
            int posYDm,
            int seq
    ) {
        byte[] out = new byte[12];
        out[0] = (byte) (1 | ((nodeId & 0x0F) << 4));
        out[1] = (byte) ((status & 0x0F) | ((sensorType & 0x0F) << 4));
        out[2] = (byte) (val1X100 & 0xFF);
        out[3] = (byte) ((val1X100 >> 8) & 0xFF);
        out[4] = (byte) (val2X100 & 0xFF);
        out[5] = (byte) ((val2X100 >> 8) & 0xFF);
        out[6] = (byte) (extraX100 & 0xFF);
        out[7] = (byte) ((extraX100 >> 8) & 0xFF);
        out[8] = (byte) rssi1m;
        out[9] = (byte) (posXDm & 0xFF);
        out[10] = (byte) (posYDm & 0xFF);
        out[11] = (byte) (seq & 0xFF);
        return out;
    }

    public static String formatSummary(DecodedPacket p, String fallbackSensor) {
        String label = (p.sensorType != SENSOR_TYPE_GENERIC) ? p.sensorName : fallbackSensor;
        if (p.status != STATUS_OK) {
            return String.format(Locale.US, "%s: -- (%s)", label, p.statusText);
        }
        if (p.sensorType == SENSOR_TYPE_MPU6050 && p.angleXDeg != null && p.angleYDeg != null && p.chipTempC != null) {
            return String.format(
                    Locale.US,
                    "Góc X: %+.1f° | Y: %+.1f° | Chip: %.1f°C",
                    p.angleXDeg,
                    p.angleYDeg,
                    p.chipTempC
            );
        }
        if (p.tempC != null && p.rhPct != null) {
            return String.format(
                    Locale.US,
                    "Nhiệt độ: %.2f°C | Độ ẩm: %.2f%%",
                    p.tempC,
                    p.rhPct
            );
        }
        return String.format(Locale.US, "%s: -- (%s)", label, p.statusText);
    }
}
