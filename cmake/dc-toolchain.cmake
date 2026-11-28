# PacBrew dreamcast cmake toolchain, based on kos toolchain.
# kos environment must be set (source /opt/pacbrew/dc/dc-env, or use dc-cmake)
cmake_minimum_required(VERSION 3.13)

include($ENV{KOS_BASE}/utils/cmake/kallistios.toolchain.cmake)

set(DC_SYSROOT "$ENV{DC_SYSROOT}")
set(TARGET "sh-elf")
set(DREAMCAST TRUE CACHE BOOL "")
set(UNIX TRUE CACHE BOOL "")

# PacBrew portlibs are installed in DC_SYSROOT/usr (KOS_PORTS)
set(CMAKE_FIND_ROOT_PATH "${DC_SYSROOT}/usr")
list(APPEND CMAKE_SYSTEM_PREFIX_PATH "/")
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

# kos defaults to installing into kos-addons, use standard paths relative to CMAKE_INSTALL_PREFIX
set(CMAKE_INSTALL_BINDIR "bin")
set(CMAKE_INSTALL_INCLUDEDIR "include")
set(CMAKE_INSTALL_LIBDIR "lib")

set(BUILD_SHARED_LIBS OFF CACHE INTERNAL "Shared libs not available")

find_program(PKG_CONFIG_EXECUTABLE NAMES ${TARGET}-pkg-config HINTS "${DC_SYSROOT}/usr/bin")
if (NOT PKG_CONFIG_EXECUTABLE)
  message(WARNING "Could not find ${TARGET}-pkg-config: try installing dc-pkg-config package")
endif ()
