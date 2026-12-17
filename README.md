# Collection of touchscreen drivers used by Sony Xperia devices
## Supported platforms

| Platform | Device | Touchscreen driver |
|:-:|:-:|:-:|
|[asahi](https://github.com/sonyxperiadev/device-sony-asahi)|[pdx245](https://github.com/sonyxperiadev/device-sony-pdx245)|lxs_ts|
|[columbia](https://github.com/sonyxperiadev/device-sony-columbia)|[pdx246](https://github.com/sonyxperiadev/device-sony-pdx246)|focaltech_touch|
|[elbe](https://github.com/sonyxperiadev/device-sony-elbe)|[pdx257](https://github.com/sonyxperiadev/device-sony-pdx257), [pdx268](https://github.com/sonyxperiadev/device-sony-pdx268)|focaltech_touch|
|[nagara](https://github.com/sonyxperiadev/device-sony-nagara)|[pdx223](https://github.com/sonyxperiadev/device-sony-pdx223), [pdx224](https://github.com/sonyxperiadev/device-sony-pdx224)|sec_ts|
|[yodo](https://github.com/sonyxperiadev/device-sony-yodo)|[pdx234](https://github.com/sonyxperiadev/device-sony-pdx234), [pdx237](https://github.com/sonyxperiadev/device-sony-pdx237)|lxs_ts|

## Build

Built with Kleaf as part of the Sony platform kernels: `touch.bzl` defines
`//modules/touch:sony_<platform>_touch` (driver and defines per platform) for
every platform kernel of `msm-kernel/somc/platforms.bzl`.
