"""SDK-header compile check only: not generated-project link or board test.
Run:
  python3 check_firmware.py --sdk <SDK> [--reference <BLE-project>]
Compiles all Cau1 firmware + common C sources against Silicon Labs SDK headers
with -Wall -Wextra -Werror using temporary object outputs.
"""
import argparse
import pathlib
import re
import subprocess
import tempfile

DEFAULT_SDK = pathlib.Path("/home/artorius/SimplicityStudio/SDKs/gecko_sdk")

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


def collect_includes(sdk: pathlib.Path, reference: pathlib.Path | None, stub_dir: pathlib.Path) -> list[str]:
    includes: list[str] = []
    for rel in SDK_INCLUDE_DIRS:
        p = sdk / rel
        if p.is_dir():
            includes += ["-I", str(p)]
    if reference is not None:
        make = reference / "GNU ARM v12.2.1 - Default" / "subdir.mk"
        line = next(x for x in make.read_text(encoding="utf-8").splitlines() if "arm-none-eabi-gcc " in x)
        for old in re.findall(r'-I"([^"]+)"', line):
            if "/simplicity_sdk_5/" in old:
                rel = old.split("/simplicity_sdk_5/", 1)[1].lstrip("/")
                path = sdk / rel
            else:
                path = pathlib.Path(old)
            if path.is_dir():
                includes += ["-I", str(path)]
    else:
        for name, content in STUB_HEADERS.items():
            (stub_dir / name).write_text(content, encoding="utf-8")
        includes += ["-I", str(stub_dir)]

    return includes


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--sdk", type=pathlib.Path, default=DEFAULT_SDK)
    parser.add_argument("--reference", type=pathlib.Path, default=None)
    args = parser.parse_args()

    if not args.sdk.is_dir():
        raise SystemExit(f"SDK directory not found: {args.sdk}")

    root = pathlib.Path(__file__).resolve().parents[1]
    sources = [
        "firmware/main.c",
        "firmware/app.c",
        "firmware/custom_adv.c",
        "firmware/i2c.c",
        "firmware/aht20.c",
        "firmware/bme280.c",
        "firmware/sensors.c",
        "common/protocol.c",
        "common/sensor_math.c",
    ]

    with tempfile.TemporaryDirectory() as tmp:
        tmp_path = pathlib.Path(tmp)
        stub_dir = tmp_path / "stubs"
        obj_dir = tmp_path / "objs"
        stub_dir.mkdir()
        obj_dir.mkdir()

        includes = collect_includes(args.sdk, args.reference, stub_dir)
        includes += [
            "-I", str(root / "common"),
            "-I", str(root / "firmware"),
            "-I", str(root / "firmware" / "config"),
        ]

        base = [
            "arm-none-eabi-gcc",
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
            base += [
                "-DCMSIS_NVIC_VIRTUAL=1",
                '-DCMSIS_NVIC_VIRTUAL_HEADER_FILE="cmsis_nvic_virtual.h"',
            ]
        base += includes

        for rel in sources:
            out_obj = obj_dir / f"{pathlib.Path(rel).stem}.o"
            subprocess.run(base + ["-c", str(root / rel), "-o", str(out_obj)], check=True)

        # Also compile-check the unwired safety-gate branch (DA_WIRING_VERIFIED=0).
        subprocess.run(
            base + ["-UDA_WIRING_VERIFIED", "-DDA_WIRING_VERIFIED=0",
                    "-c", str(root / "firmware/sensors.c"),
                    "-o", str(obj_dir / "sensors_disabled.o")],
            check=True,
        )

    print(f"PASS: All {len(sources)} firmware/common C files compiled cleanly with -Wall -Wextra -Werror.")


if __name__ == "__main__":
    main()
