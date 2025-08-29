# MyProject - C++ DLL with C Interface

一个现代化的C++工程模板，用于创建动态库（DLL），并提供C语言接口。支持Windows（Visual Studio 2022）和Unix/Linux平台。

## 🏗️ 项目结构

```
MyProject/
├── include/          # 公共头文件
│   ├── mylib.hpp     # C++接口
│   ├── mylib_c.h     # C接口（供C语言调用）
│   └── mylib_export.h # 导出/导入宏定义
├── src/              # 源文件
│   ├── mylib.cpp     # C++实现
│   ├── mylib_c.cpp   # C接口实现
│   └── CMakeLists.txt # 库构建配置
├── demo/             # 演示程序
│   ├── main.c        # C语言测试程序
│   └── CMakeLists.txt # 演示程序构建配置
├── lib/              # 第三方依赖库存放目录
├── scripts/          # 构建和运行脚本
│   ├── build_vs2022.bat  # Windows构建脚本
│   ├── run_demo.bat      # Windows运行脚本
│   ├── clean.bat         # Windows清理脚本
│   ├── install.bat       # Windows安装脚本
│   ├── build.sh          # Unix/Linux构建脚本
│   ├── run_demo.sh       # Unix/Linux运行脚本
│   ├── clean.sh          # Unix/Linux清理脚本
│   └── install.sh        # Unix/Linux安装脚本
├── cmake/            # CMake配置文件
└── CMakeLists.txt    # 顶层构建配置
```

## ✨ 特性

- **多平台支持**: Windows (VS2022)、Linux、macOS
- **现代C++标准**: C++11
- **C语言兼容**: 提供纯C接口，确保ABI兼容性
- **动态库构建**: 支持DLL/SO自动构建和部署
- **简洁设计**: 无第三方依赖，纯标准库实现
- **多级构建系统**: 清晰的CMake组织结构
- **自动化脚本**: 一键构建、运行、清理
- **错误处理**: 完善的错误检查和提示

## 🚀 快速开始

### Windows (Visual Studio 2022)

```bash
# 构建项目（库Release + Demo支持调试）
scripts\build_vs2022.bat

# 方式1: 直接运行演示
scripts\run_demo.bat

# 方式2: Visual Studio调试（支持断点）
scripts\debug_vs2022.bat

# 清理构建文件
scripts\clean.bat
```

### Unix/Linux/macOS

```bash
# 设置脚本执行权限（首次运行）
chmod +x scripts/*.sh

# 构建项目
./scripts/build.sh

# 运行演示
./scripts/run_demo.sh

# 清理构建文件
./scripts/clean.sh
```

## 📋 系统要求

### Windows
- Windows 10/11
- Visual Studio 2022 (Community/Professional/Enterprise)
- CMake 3.15+

### Unix/Linux
- GCC 5.0+ 或 Clang 6.0+
- CMake 3.15+
- Make 或 Ninja

### macOS
- Xcode Command Line Tools
- CMake 3.15+

## 🔧 构建选项

### 混合构建策略（推荐）
```bash
# Windows: 库Release + Demo支持调试
scripts\build_vs2022.bat

# Unix/Linux: 传统Debug构建
./scripts/build.sh debug
```

## 🐛 调试指南

### Visual Studio 2022调试
1. **一键启动调试环境**:
   ```bash
   scripts\debug_vs2022.bat
   ```

2. **手动调试步骤**:
   - 运行 `scripts\build_vs2022.bat`
   - 打开 `build\MyProject.sln`
   - 右键 `demo_c` → "设为启动项目"
   - 在 `demo/main.c` 中设置断点
   - 按 `F5` 开始调试

3. **调试特性**:
   - ✅ 支持断点调试
   - ✅ 变量监视
   - ✅ 调用堆栈查看
   - ✅ 逐步执行（F10/F11）

## 📦 安装

### 自动安装到项目目录
```bash
# Windows
scripts\install.bat

# Unix/Linux
./scripts/install.sh
```

安装后的目录结构：
```
MyProject/
├── install/          # 🆕 安装目录
│   ├── bin/          # 可执行文件和DLL
│   ├── lib/          # 库文件
│   └── include/      # 头文件
└── ...
```

### 自定义安装路径
```bash
cmake .. -DCMAKE_INSTALL_PREFIX=/your/install/path
```

## 📚 API文档

### C++ 接口 (mylib.hpp)

```cpp
#include "mylib.hpp"

MyLib::StringProcessor processor;
std::string result = processor.toUpper("hello world");
```

### C 接口 (mylib_c.h)

```c
#include "mylib_c.h"

char output[256];
int result = mylib_to_upper("hello world", output, sizeof(output));
```

### 可用函数

| 函数 | 描述 | 返回值 |
|------|------|--------|
| `mylib_to_upper` | 转换为大写 | 0=成功, 非0=错误 |
| `mylib_to_lower` | 转换为小写 | 0=成功, 非0=错误 |
| `mylib_reverse` | 反转字符串 | 0=成功, 非0=错误 |
| `mylib_get_length` | 获取字符串长度 | 字符串长度 |
| `mylib_get_version` | 获取库版本 | 版本字符串 |

### 错误代码

- `0`: 成功
- `-1`: 无效参数（NULL指针）
- `-2`: 缓冲区太小
- `-3`: 运行时异常

## 🔍 故障排除

### Windows常见问题

1. **中文乱码问题**
   ```
   现象: 批处理脚本中文显示为乱码
   解决方案1: 脚本已自动设置UTF-8编码页(chcp 65001)
   解决方案2: 使用英文版脚本 scripts\build_vs2022_en.bat
   解决方案3: 手动执行 chcp 65001 后运行脚本
   ```

2. **CMake配置失败**
   ```
   解决方案: 确保Visual Studio 2022已安装，包含C++工具链
   ```

3. **DLL找不到**
   ```
   解决方案: 构建系统会自动复制DLL，检查build/bin目录
   ```

### Unix/Linux常见问题

1. **编译器未找到**
   ```bash
   # Ubuntu/Debian
   sudo apt-get install build-essential
   
   # CentOS/RHEL
   sudo yum groupinstall 'Development Tools'
   ```

2. **权限问题**
   ```bash
   chmod +x scripts/*.sh
   ```

## 🎯 自定义扩展

### 添加新功能

1. 在`include/mylib.hpp`中声明C++接口
2. 在`src/mylib.cpp`中实现功能
3. 在`include/mylib_c.h`中声明C接口
4. 在`src/mylib_c.cpp`中实现C包装
5. 在`demo/main.c`中添加测试

### 集成第三方库

编辑`CMakeLists.txt`和`src/CMakeLists.txt`，添加：

```cmake
find_package(YourLib REQUIRED)
target_link_libraries(mylib PRIVATE YourLib::YourLib)
```

## 📄 许可证

本项目采用MIT许可证 - 详见LICENSE文件

## 🤝 贡献

欢迎提交Issue和Pull Request！

## 📞 支持

如需帮助，请：
- 查看构建日志和错误信息
- 检查系统要求
- 提交Issue并包含详细的错误信息

---

**Happy Coding! 🎉**
