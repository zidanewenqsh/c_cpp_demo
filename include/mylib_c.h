#ifndef MYLIB_C_H
#define MYLIB_C_H

#include "mylib_export.h"

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @brief C语言接口：将字符串转换为大写
 * @param input 输入字符串（不能为NULL）
 * @param output 输出缓冲区（不能为NULL）
 * @param buffer_size 输出缓冲区大小
 * @return 0表示成功，非0表示错误
 */
MYLIB_C_API int mylib_to_upper(const char* input, char* output, size_t buffer_size);

/**
 * @brief C语言接口：将字符串转换为小写
 * @param input 输入字符串（不能为NULL）
 * @param output 输出缓冲区（不能为NULL）
 * @param buffer_size 输出缓冲区大小
 * @return 0表示成功，非0表示错误
 */
MYLIB_C_API int mylib_to_lower(const char* input, char* output, size_t buffer_size);

/**
 * @brief C语言接口：反转字符串
 * @param input 输入字符串（不能为NULL）
 * @param output 输出缓冲区（不能为NULL）
 * @param buffer_size 输出缓冲区大小
 * @return 0表示成功，非0表示错误
 */
MYLIB_C_API int mylib_reverse(const char* input, char* output, size_t buffer_size);

/**
 * @brief C语言接口：获取字符串长度
 * @param input 输入字符串（不能为NULL）
 * @return 字符串长度，如果input为NULL则返回0
 */
MYLIB_C_API size_t mylib_get_length(const char* input);

/**
 * @brief 获取库版本信息
 * @return 版本字符串
 */
MYLIB_C_API const char* mylib_get_version(void);

#ifdef __cplusplus
}
#endif

#endif // MYLIB_C_H
