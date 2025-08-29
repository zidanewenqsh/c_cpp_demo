# demo/CMakeLists.txt - 构建C语言演示程序

# 创建演示程序可执行文件
add_executable(demo_c main.c)

# 设置C语言标准
set_target_properties(demo_c PROPERTIES
    C_STANDARD 99
    C_STANDARD_REQUIRED ON
)

# Demo程序支持调试：强制生成调试信息（支持断点）
if(MSVC)
    target_compile_options(demo_c PRIVATE /Zi /Od)  # 生成调试信息，禁用优化
    set_target_properties(demo_c PROPERTIES
        LINK_FLAGS "/DEBUG"
    )
else()
    target_compile_options(demo_c PRIVATE -g -O0)   # 生成调试信息，禁用优化
endif()

# 链接到我们的动态库
target_link_libraries(demo_c PRIVATE mylib)

# 包含头文件目录
target_include_directories(demo_c PRIVATE 
    ${CMAKE_CURRENT_SOURCE_DIR}/../include
)

# Windows特定设置
if(WIN32)
    # 在Windows上，我们需要确保DLL在运行时能被找到
    # 添加自定义命令，在构建后将DLL复制到demo可执行文件目录
    add_custom_command(TARGET demo_c POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            $<TARGET_FILE:mylib>
            $<TARGET_FILE_DIR:demo_c>
        COMMENT "Copying mylib.dll to demo directory"
    )
    
    # 同时复制导入库（.lib文件）以便链接
    add_custom_command(TARGET demo_c POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            $<TARGET_LINKER_FILE:mylib>
            $<TARGET_FILE_DIR:demo_c>
        COMMENT "Copying mylib.lib to demo directory"
    )
endif()

# 为了调试方便，也复制到构建输出目录
add_custom_command(TARGET demo_c POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
        $<TARGET_FILE:mylib>
        ${CMAKE_BINARY_DIR}/bin
    COMMENT "Copying mylib to bin directory"
)

# 安装规则
install(TARGETS demo_c
    RUNTIME DESTINATION bin
)
