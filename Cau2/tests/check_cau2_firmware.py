#!/usr/bin/env python3
"""SDK-header compile check for all 3 Cau 2 nodes (AHT20, DHT11, MPU6050) + common/."""

from __future__ import annotations

import argparse
import pathlib
import shutil
import subprocess
import tempfile

DEFAULT_SDK = pathlib.Path("/home/artorius/SimplicityStudio/SDKs/simplicity_sdk_5")

SDK_INCLUDE_DIRS = [
    "platform/common/inc",
    "platform/common/config",
    "platform/common/toolchain/inc",
    "platform/CMSIS/Core/Include",
    "platform/Device/SiliconLabs/EFR32MG21/Include",
    "platform/emlib/inc",
    "platform/emlib/config",
    "platform/service/system/inc",
    "platform/service/power_manager/inc",
    "platform/service/power_manager/config",
    "platform/service/interrupt_manager/inc",
    "platform/service/interrupt_manager/inc/arm",
    "platform/service/sleeptimer/inc",
    "platform/service/sleeptimer/config",
    "platform/service/clock_manager/inc",
    "platform/service/clock_manager/config",
    "platform/service/device_manager/inc",
    "platform/service/device_init/inc",
    "platform/service/iostream/inc",
    "platform/service/udelay/inc",
    "platform/driver/i2cspm/inc",
    "platform/middleware/glib",
    "platform/middleware/glib/glib",
    "platform/middleware/glib/dmd",
    "platform/middleware/glib/config",
    "hardware/board/inc",
    "hardware/driver/memlcd/inc",
    "protocol/bluetooth/inc",
    "protocol/bluetooth/config",
    "app/common/util/app_assert",
    "app/common/util/app_assert/config",
    "app/common/util/app_log",
    "app/common/util/app_log/config",
    "app/common/util/app_timer",
    "app/common/util/app_timer/bm",
]

STUB_HEADERS = {
    "sl_component_catalog.h": """#pragma once
#define SL_CATALOG_APP_ASSERT_PRESENT 1
#define SL_CATALOG_APP_LOG_PRESENT 1
#define SL_CATALOG_APP_TIMER_PRESENT 1
#define SL_CATALOG_BLUETOOTH_FEATURE_CONNECTION_PRESENT 1
#define SL_CATALOG_GATT_CONFIGURATION_PRESENT 1
#define SL_CATALOG_POWER_MANAGER_PRESENT 1
#define SL_CATALOG_SLEEPTIMER_PRESENT 1
""",
    "sl_core_config.h": "#pragma once\n#define SL_CORE_DEFAULT_MAX_SYSCALL_INTERRUPT_PRIORITY 0\n",
    "sl_clock_manager_device_config.h": "#pragma once\n",
    "sl_clock_manager_oscillator_config.h": "#pragma once\n",
    "sl_clock_manager_tree_config.h": "#pragma once\n",
    "sl_system_init.h": "#pragma once\nvoid sl_system_init(void);\n",
    "sl_system_process_action.h": "#pragma once\nvoid sl_system_process_action(void);\n",
    "sl_bluetooth.h": '#pragma once\n#include "sl_bt_api.h"\n',
    "sl_i2cspm_instances.h": '#pragma once\n#include "sl_i2cspm.h"\nextern I2C_TypeDef *sl_i2cspm_inst;\n',
    "sl_iostream_handles.h": '#pragma once\n#include "sl_iostream.h"\nextern const sl_iostream_instance_info_t *sl_iostream_instances_info[];\nextern const uint32_t sl_iostream_instances_count;\n',
    "sl_iostream_init_usart_instances.h": '#pragma once\n#include "sl_iostream.h"\nextern sl_iostream_t *sl_iostream_vcom_handle;\n',
    "gatt_db.h": "#pragma once\n#define gattdb_device_name 3u\n#define gattdb_system_id 23u\n",
}

NODE_TARGETS = {
    "node1_aht20": [
        "node1_aht20/main.c",
        "node1_aht20/app.c",
        "node1_aht20/aht20.c",
        "node1_aht20/i2c.c",
        "node1_aht20/custom_adv.c",
        "node1_aht20/beacon_protocol.c",
        "node1_aht20/beacon_lcd.c",
    ],
    "node2_dht11": [
        "node2_dht11/main.c",
        "node2_dht11/app.c",
        "node2_dht11/dht11.c",
        "node2_dht11/custom_adv.c",
        "node2_dht11/beacon_protocol.c",
        "node2_dht11/beacon_lcd.c",
    ],
    "node3_mpu6050": [
        "node3_mpu6050/main.c",
        "node3_mpu6050/app.c",
        "node3_mpu6050/mpu6050.c",
        "node3_mpu6050/i2c.c",
        "node3_mpu6050/custom_adv.c",
        "node3_mpu6050/beacon_protocol.c",
        "node3_mpu6050/beacon_lcd.c",
    ],
}


def find_arm_gcc() -> str:
    found = shutil.which("arm-none-eabi-gcc")
    if found:
        return found
    ss5_root = pathlib.Path("/home/artorius/SimplicityStudio_v5/developer/toolchains/gnu_arm")
    if ss5_root.is_dir():
        candidates = sorted(ss5_root.glob("*/bin/arm-none-eabi-gcc"), reverse=True)
        if candidates:
            return str(candidates[0])
    raise SystemExit("arm-none-eabi-gcc not found in PATH or SimplicityStudio_v5 toolchains")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--sdk", type=pathlib.Path, default=DEFAULT_SDK)
    args = parser.parse_args()

    if not args.sdk.is_dir():
        raise SystemExit(f"SDK directory not found: {args.sdk}")

    gcc = find_arm_gcc()
    cau2_root = pathlib.Path(__file__).resolve().parents[1]

    with tempfile.TemporaryDirectory() as tmp:
        tmp_path = pathlib.Path(tmp)
        stub_dir = tmp_path / "stubs"
        stub_dir.mkdir()
        for name, content in STUB_HEADERS.items():
            (stub_dir / name).write_text(content, encoding="utf-8")

        sdk_includes: list[str] = []
        for rel in SDK_INCLUDE_DIRS:
            p = args.sdk / rel
            if p.is_dir():
                sdk_includes += ["-I", str(p)]
        sdk_includes += ["-I", str(stub_dir)]

        total_units = 0
        for node_dir, sources in NODE_TARGETS.items():
            obj_dir = tmp_path / node_dir
            obj_dir.mkdir()
            node_inc = ["-I", str(cau2_root / node_dir)]
            cfg_dir = cau2_root / node_dir / "config"
            if cfg_dir.is_dir():
                node_inc += ["-I", str(cfg_dir)]

            cmd_base = [
                gcc,
                "-std=c11",
                "-mcpu=cortex-m33",
                "-mthumb",
                "-mfpu=fpv5-sp-d16",
                "-mfloat-abi=hard",
                "-Wall",
                "-Wextra",
                "-Werror",
                "-DEFR32MG21A020F1024IM32=1",
                "-DSL_COMPONENT_CATALOG_PRESENT=1",
                "-DSL_CODE_COMPONENT_CORE=core",
                "-DSL_CODE_COMPONENT_SLEEPTIMER=sleeptimer",
                "-imacros",
                "sl_gcc_preinclude.h",
            ]
            if (args.sdk / "platform/service/interrupt_manager/inc").is_dir():
                cmd_base += [
                    "-DCMSIS_NVIC_VIRTUAL=1",
                    '-DCMSIS_NVIC_VIRTUAL_HEADER_FILE="cmsis_nvic_virtual.h"',
                ]
            cmd_base += sdk_includes + node_inc

            for rel in sources:
                out_obj = obj_dir / f"{pathlib.Path(rel).stem}.o"
                subprocess.run(cmd_base + ["-c", str(cau2_root / rel), "-o", str(out_obj)], check=True)
                total_units += 1

    print(f"PASS: Compiled {total_units} C translation units across all 3 Cau 2 nodes (-Wall -Wextra -Werror).")


if __name__ == "__main__":
    main()
