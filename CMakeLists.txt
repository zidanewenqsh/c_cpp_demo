# CMakeLists.txt - MyProject 顶层构建文件
cmake_minimum_required(VERSION 3.15)

# 项目定义
project(MyProject 
    VERSION 1.0.0
    DESCRIPTION "C++ DLL Library with C Interface"
    LANGUAGES C CXX
)

# 设置语言标准
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)

# 设置默认安装前缀为项目根目录下的install文件夹（避免权限问题）
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
    set(CMAKE_INSTALL_PREFIX "${CMAKE_CURRENT_SOURCE_DIR}/install" CACHE PATH "Install directory" FORCE)
endif()

# 设置构建类型默认值
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

# 输出构建信息
message(STATUS "Build type: ${CMAKE_BUILD_TYPE}")
message(STATUS "C Compiler: ${CMAKE_C_COMPILER}")
message(STATUS "CXX Compiler: ${CMAKE_CXX_COMPILER}")

# 设置输出目录
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)

# 为多配置生成器（如Visual Studio）设置输出目录
foreach(OUTPUTCONFIG ${CMAKE_CONFIGURATION_TYPES})
    string(TOUPPER ${OUTPUTCONFIG} OUTPUTCONFIG)
    set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_${OUTPUTCONFIG} ${CMAKE_BINARY_DIR}/lib)
    set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_${OUTPUTCONFIG} ${CMAKE_BINARY_DIR}/lib)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_${OUTPUTCONFIG} ${CMAKE_BINARY_DIR}/bin)
endforeach()

# Windows特定设置
if(WIN32)
    # 设置Windows目标版本
    add_definitions(-D_WIN32_WINNT=0x0601)  # Windows 7+
    
    # Visual Studio特定设置
    if(MSVC)
        # 启用多处理器编译
        add_compile_options(/MP)
        
        # 设置警告级别
        add_compile_options(/W4)
        
        # 启用异常处理
        add_compile_options(/EHsc)
        
        # 设置运行时库
        set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>DLL")
        
        message(STATUS "Using MSVC compiler with /MP and /W4 flags")
    endif()
endif()

# GCC/Clang特定设置
if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    add_compile_options(-Wall -Wextra -pedantic)
    if(CMAKE_BUILD_TYPE STREQUAL "Debug")
        add_compile_options(-g -O0)
    else()
        add_compile_options(-O3 -DNDEBUG)
    endif()
endif()

# 注意：本项目为简单示例，未使用第三方库

# 添加lib目录到搜索路径（用于第三方静态库）
if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/lib")
    link_directories(${CMAKE_CURRENT_SOURCE_DIR}/lib)
    message(STATUS "Added lib/ directory to library search path")
endif()

# 包含自定义查找脚本的路径（如果存在）
if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
    list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
endif()

# 添加子目录
message(STATUS "Adding subdirectories...")

# 首先构建库
add_subdirectory(src)
message(STATUS "✓ Added src/ directory")

# 然后构建演示程序
add_subdirectory(demo)
message(STATUS "✓ Added demo/ directory")

# 创建构建总结
message(STATUS "")
message(STATUS "=== Build Configuration Summary ===")
message(STATUS "Project: ${PROJECT_NAME} v${PROJECT_VERSION}")
message(STATUS "Build Type: ${CMAKE_BUILD_TYPE}")
message(STATUS "C Standard: C${CMAKE_C_STANDARD}")
message(STATUS "C++ Standard: C++${CMAKE_CXX_STANDARD}")
message(STATUS "Install Prefix: ${CMAKE_INSTALL_PREFIX}")
message(STATUS "Binary Output: ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}")
message(STATUS "Library Output: ${CMAKE_LIBRARY_OUTPUT_DIRECTORY}")

# Windows特定信息
if(WIN32)
    message(STATUS "Target Platform: Windows")
    if(MSVC)
        message(STATUS "Toolchain: Visual Studio ${MSVC_VERSION}")
    endif()
endif()

message(STATUS "")
message(STATUS "Available targets:")
message(STATUS "  all       - Build library and demo")
message(STATUS "  mylib     - Build the dynamic library only")
message(STATUS "  demo_c    - Build the C demo program only")
message(STATUS "  install   - Install headers and binaries")
message(STATUS "")
message(STATUS "调试说明:")
message(STATUS "  库构建为Release模式（优化性能）")
message(STATUS "  Demo程序支持调试断点")
if(WIN32 AND MSVC)
    message(STATUS "  VS调试: scripts/debug_vs2022.bat")
endif()
message(STATUS "")

# 安装配置文件（可选）
include(CMakePackageConfigHelpers)

# 导出目标
install(EXPORT mylibTargets
    FILE mylibTargets.cmake
    NAMESPACE MyLib::
    DESTINATION lib/cmake/mylib
)

# 创建配置文件
configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/mylibConfig.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/mylibConfig.cmake"
    INSTALL_DESTINATION lib/cmake/mylib
    NO_SET_AND_CHECK_MACRO
    NO_CHECK_REQUIRED_COMPONENTS_MACRO
)

# 创建版本文件
write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/mylibConfigVersion.cmake"
    VERSION "${PROJECT_VERSION}"
    COMPATIBILITY SameMajorVersion
)

# 安装配置文件
install(FILES
    "${CMAKE_CURRENT_BINARY_DIR}/mylibConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/mylibConfigVersion.cmake"
    DESTINATION lib/cmake/mylib
)
