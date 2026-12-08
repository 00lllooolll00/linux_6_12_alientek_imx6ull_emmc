cross_compile := "arm-linux-gnueabihf-"

config:
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} imx_v7_defconfig

build: 
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} -j{{num_cpus()}} zImage 
    make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} compile_commands.json 
    
rebuild:clean config build
    
clean:
    make O=build clean

menuconfig: 
        make O=build ARCH=arm CROSS_COMPILE={{cross_compile}} nconfig
