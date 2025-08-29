# 编码问题解决方案 / Encoding Issue Solutions

## 问题描述 / Problem Description

在Windows系统中运行批处理脚本时，可能出现中文字符显示为乱码的情况。

When running batch scripts on Windows systems, Chinese characters may display as garbled text.

## 原因 / Cause

- Windows CMD/PowerShell 默认使用 GBK/ANSI 编码
- 脚本文件可能以 UTF-8 编码保存
- 编码不匹配导致乱码

## 解决方案 / Solutions

### 方案1: 使用UTF-8编码页（推荐）

所有批处理脚本已添加编码设置：
```batch
chcp 65001 >nul 2>&1
```

### 方案2: 使用英文版脚本

如果仍有编码问题，可使用英文版本：
- `build_vs2022_en.bat` - 英文版构建脚本

### 方案3: 手动设置编码页

在命令行中执行：
```cmd
chcp 65001
```
然后运行脚本。

## 验证编码设置 / Verify Encoding

测试中文显示：
```cmd
echo 测试中文显示
```

如果显示正常，说明编码设置成功。

## 备注 / Notes

- UTF-8编码页(65001)支持Unicode字符
- 设置后重启命令行可能需要重新设置
- 某些老版本Windows可能不完全支持UTF-8显示
