cross_compile := "arm-linux-gnueabihf-"

config:
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} imx6ull_alientek_defconfig

build: dtb
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} -j{{num_cpus()}} zImage 
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} compile_commands.json 

dtb:
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} nxp/imx/imx6ull-alientek-emmc.dtb
        
rebuild:clean config build
    
clean:
    make O=build clean

xconfig:
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} xconfig
    
olddefconfig: 
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} olddefconfig

savedefconfig: 
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} savedefconfig

enable *args:
    ./scripts/config --file build/.config --enable {{args}}

module *args:
    ./scripts/config --file build/.config --module {{args}}

disable *args:
    ./scripts/config --file build/.config --disable {{args}}

state *args:
    ./scripts/config --file build/.config --state {{args}}
    
set *args:
    ./scripts/config --file build/.config {{args}}
