#include "mylib_c.h"
#include "mylib.hpp"
#include <cstring>
#include <memory>

// 全局StringProcessor实例，用于C接口调用
static std::unique_ptr<MyLib::StringProcessor> g_processor = nullptr;

// 初始化处理器（如果还未初始化）
static void ensure_processor_initialized() {
    if (!g_processor) {
        g_processor = std::make_unique<MyLib::StringProcessor>();
    }
}

// 安全复制字符串到缓冲区
static int safe_string_copy(const std::string& source, char* dest, size_t dest_size) {
    if (!dest || dest_size == 0) {
        return -1; // 无效参数
    }
    
    if (source.length() >= dest_size) {
        return -2; // 缓冲区太小
    }
    
    strcpy(dest, source.c_str());
    return 0; // 成功
}

extern "C" {

int mylib_to_upper(const char* input, char* output, size_t buffer_size) {
    if (!input || !output) {
        return -1; // 无效参数
    }
    
    ensure_processor_initialized();
    
    try {
        std::string result = g_processor->toUpper(std::string(input));
        return safe_string_copy(result, output, buffer_size);
    } catch (...) {
        return -3; // 异常处理
    }
}

int mylib_to_lower(const char* input, char* output, size_t buffer_size) {
    if (!input || !output) {
        return -1; // 无效参数
    }
    
    ensure_processor_initialized();
    
    try {
        std::string result = g_processor->toLower(std::string(input));
        return safe_string_copy(result, output, buffer_size);
    } catch (...) {
        return -3; // 异常处理
    }
}

int mylib_reverse(const char* input, char* output, size_t buffer_size) {
    if (!input || !output) {
        return -1; // 无效参数
    }
    
    ensure_processor_initialized();
    
    try {
        std::string result = g_processor->reverse(std::string(input));
        return safe_string_copy(result, output, buffer_size);
    } catch (...) {
        return -3; // 异常处理
    }
}

size_t mylib_get_length(const char* input) {
    if (!input) {
        return 0;
    }
    
    ensure_processor_initialized();
    
    try {
        return g_processor->getLength(std::string(input));
    } catch (...) {
        return 0; // 异常时返回0
    }
}

const char* mylib_get_version(void) {
    return "MyLib v1.0.0 - C++11/C99 Compatible";
}

} // extern "C"
