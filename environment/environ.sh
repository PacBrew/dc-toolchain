# KallistiOS environment configuration for PacBrew.
# Based on https://github.com/KallistiOS/KallistiOS/blob/master/doc/environ.sh.sample
# The actual environment setup is done by kos itself (${KOS_BASE}/env).

if [ -z "${DC_HOME}" ]; then
    export DC_HOME="/opt/pacbrew/dc"
    export DC_SYSROOT="${DC_HOME}/target/sh-elf"
    export DC_HOST="${DC_HOME}/host/sh-elf"
fi

export KOS_TOOLCHAIN="gcc"
export KOS_ARCH="dreamcast"
if [ -z "${KOS_BASE}" ]; then
    export KOS_BASE="${DC_SYSROOT}/kos"
fi
# PacBrew portlibs are installed in the sysroot, use it as kos-ports
if [ -z "${KOS_PORTS}" ]; then
    export KOS_PORTS="${DC_SYSROOT}/usr"
fi
export KOS_CC_BASE="${DC_HOST}"
export KOS_CC_PREFIX="sh-elf"
export DC_ARM_BASE="${DC_HOME}/host/arm-eabi"
export DC_ARM_PREFIX="arm-eabi"
export DC_TOOLS_BASE="${DC_SYSROOT}/usr/bin"
export KOS_CMAKE_TOOLCHAIN="${KOS_BASE}/utils/cmake/kallistios.toolchain.cmake"
export KOS_GENROMFS="${KOS_BASE}/utils/genromfs/genromfs"
export KOS_MAKE="make"
export KOS_LOADER="dc-tool -x"

export KOS_INC_PATHS=""
export KOS_CFLAGS=""
export KOS_CPPFLAGS=""
export KOS_LDFLAGS=""
export KOS_AFLAGS=""
export DC_ARM_LDFLAGS=""

export KOS_CFLAGS="${KOS_CFLAGS} -O2"
export KOS_CFLAGS="${KOS_CFLAGS} -fno-PIC -fno-PIE"
export KOS_CFLAGS="${KOS_CFLAGS} -fomit-frame-pointer"
export KOS_SH4_PRECISION="-m4-single"

if [ -f "${KOS_BASE}/env/environ_base.sh" ]; then
    . "${KOS_BASE}/env/environ_base.sh"
else
    echo "WARNING: ${KOS_BASE}/env/environ_base.sh not found, is dc-kos installed?" >&2
fi
