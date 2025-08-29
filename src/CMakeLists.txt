# src/CMakeLists.txt - 构建动态库

# 设置库源文件
set(MYLIB_SOURCES
    mylib.cpp
    mylib_c.cpp
)

# 创建动态库目标
add_library(mylib SHARED ${MYLIB_SOURCES})

# 设置目标属性
set_target_properties(mylib PROPERTIES
    CXX_STANDARD 11
    CXX_STANDARD_REQUIRED ON
    VERSION 1.0.0
    SOVERSION 1
)

# 设置导出宏，告诉编译器我们正在构建DLL
target_compile_definitions(mylib PRIVATE MYLIB_EXPORTS)

# 包含头文件目录
target_include_directories(mylib 
    PRIVATE 
        ${CMAKE_CURRENT_SOURCE_DIR}/../include
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/../include>
        $<INSTALL_INTERFACE:include>
)

# Windows特定设置
if(WIN32)
    # 设置输出名称
    set_target_properties(mylib PROPERTIES
        OUTPUT_NAME "mylib"
        PREFIX ""
    )
    
    # 生成导入库
    set_target_properties(mylib PROPERTIES
        WINDOWS_EXPORT_ALL_SYMBOLS ON
    )
endif()

# 注意：本项目为简单示例，未使用第三方库

# 安装规则
install(TARGETS mylib
    EXPORT mylibTargets
    LIBRARY DESTINATION lib
    ARCHIVE DESTINATION lib
    RUNTIME DESTINATION bin
    INCLUDES DESTINATION include
)

install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../include/
    DESTINATION include
    FILES_MATCHING PATTERN "*.h" PATTERN "*.hpp"
)
