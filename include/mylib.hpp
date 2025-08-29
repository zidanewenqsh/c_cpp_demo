#ifndef MYLIB_HPP
#define MYLIB_HPP

#include "mylib_export.h"
#include <string>

namespace MyLib {

/**
 * @brief C++类封装，提供字符串处理功能
 */
class MYLIB_API StringProcessor {
public:
    StringProcessor();
    ~StringProcessor();

    /**
     * @brief 将字符串转换为大写
     * @param input 输入字符串
     * @return 转换为大写的字符串
     */
    std::string toUpper(const std::string& input);

    /**
     * @brief 将字符串转换为小写
     * @param input 输入字符串
     * @return 转换为小写的字符串
     */
    std::string toLower(const std::string& input);

    /**
     * @brief 反转字符串
     * @param input 输入字符串
     * @return 反转后的字符串
     */
    std::string reverse(const std::string& input);

    /**
     * @brief 获取字符串长度
     * @param input 输入字符串
     * @return 字符串长度
     */
    size_t getLength(const std::string& input);
};

} // namespace MyLib

#endif // MYLIB_HPP
