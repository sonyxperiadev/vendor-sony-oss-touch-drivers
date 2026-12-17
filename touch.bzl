"""
Collection of touchscreen drivers used by Sony Xperia devices.
"""

load("//build/kernel/kleaf:kernel.bzl", "ddk_module")
load("//build:somc.bzl", "KERNEL", KERNELS = "PLATFORMS")

MODULES = {
    "focaltech_fts": struct(
        srcs = [
            "focaltech_touch/focaltech_core.c",
            "focaltech_touch/focaltech_debug.c",
            "focaltech_touch/focaltech_esdcheck.c",
            "focaltech_touch/focaltech_ex_fun.c",
            "focaltech_touch/focaltech_ex_mode.c",
            "focaltech_touch/focaltech_flash.c",
            "focaltech_touch/focaltech_gesture.c",
            "focaltech_touch/focaltech_hp.c",
            "focaltech_touch/focaltech_i2c.c",
            "focaltech_touch/focaltech_point_report_check.c",
            "focaltech_touch/focaltech_proximity.c",
            "focaltech_touch/focaltech_flash/focaltech_upgrade_ft3610.c",
            "focaltech_touch/focaltech_test/focaltech_test.c",
            "focaltech_touch/focaltech_test/focaltech_test_ini.c",
            "focaltech_touch/focaltech_test/supported_ic/focaltech_test_ft3519t.c",
            "focaltech_touch/focaltech_test/supported_ic/focaltech_test_ft3610.c",
        ],
        hdrs = [":focaltech_headers"],
        incell = False,
    ),

    "lxs_touchscreen": struct(
        srcs = [
            "lxs_ts/lxs_ts.c",
            "lxs_ts/lxs_ts_fn.c",
            "lxs_ts/lxs_ts_hal.c",
            "lxs_ts/lxs_ts_hal_fw.c",
            "lxs_ts/lxs_ts_hal_prd.c",
            "lxs_ts/lxs_ts_hal_abt.c",
            "lxs_ts/lxs_ts_sysfs.c",
        ],
        hdrs = [":lxs_headers"],
        incell = True,
    ),

    "sec_touchscreen": struct(
        srcs = [
            "sec_ts/sec_ts.c",
            "sec_ts/sec_ts_fn.c",
            "sec_ts/sec_ts_fw.c",
            "sec_ts/sec_ts_only_vendor.c",
            "sec_ts/sec_cmd.c",
        ],
        hdrs = [":sec_headers"],
        incell = True,
    ),
}

PLATFORMS = {
    "asahi": struct(
        module = "lxs_touchscreen",
        srcs = ["lxs_ts/touch_lx82907a.c"],
        config_options = [
            "CONFIG_TOUCHSCREEN_LXS_LX82907A",
            "__SOMC_CUSTOM_DRM_NOTIF",
            "__SOMC_CUSTOM_INPUT_CTRL",
            "__SOMC_CUSTOM_POWER_CTRL",
            "__SOMC_CUSTOM_GPIO_SHARE",
        ],
    ),

    "columbia": struct(
        module = "focaltech_fts",
        config_options = ["FTS_CHIP_TYPE=_FT3519T"],
    ),

    "elbe": struct(
        module = "focaltech_fts",
        config_options = ["FTS_CHIP_TYPE=_FT3610"],
    ),

    "nagara": struct(
        module = "sec_touchscreen",
        config_options = [],
    ),

    "yodo": struct(
        module = "lxs_touchscreen",
        srcs = ["lxs_ts/touch_sw82907.c"],
        config_options = [
            "CONFIG_TOUCHSCREEN_LXS_SW82907",
            "__SOMC_CUSTOM_DRM_NOTIF",
            "__SOMC_CUSTOM_INPUT_CTRL",
            "__SOMC_CUSTOM_POWER_CTRL",
            "__SOMC_CUSTOM_GPIO_SHARE",
        ],
    ),
}

def define_touch():
    for platform in KERNELS:
        if platform not in PLATFORMS:
            continue

        cfg = PLATFORMS[platform]
        module = MODULES[cfg.module]
        kernel = "{}_{}".format(KERNELS[platform].soc, platform)

        deps = [KERNEL + ":all_headers"]
        if module.incell:
            deps += [
                "//modules/display:linux_includes",
                "//modules/display:{}_display_drivers".format(kernel),
            ]

        ddk_module(
            name = "{}_touch".format(kernel),
            srcs = module.srcs + getattr(cfg, "srcs", []),
            out = "{}.ko".format(cfg.module),
            kernel_build = "{}:{}".format(KERNEL, kernel),
            deps = deps + module.hdrs,
            local_defines = cfg.config_options,
        )
