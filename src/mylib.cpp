#include "mylib.hpp"
#include <algorithm>
#include <cctype>

namespace MyLib {

StringProcessor::StringProcessor() {
    // 构造函数实现
}

StringProcessor::~StringProcessor() {
    // 析构函数实现
}

std::string StringProcessor::toUpper(const std::string& input) {
    std::string result = input;
    std::transform(result.begin(), result.end(), result.begin(), 
                   [](unsigned char c) { return std::toupper(c); });
    return result;
}

std::string StringProcessor::toLower(const std::string& input) {
    std::string result = input;
    std::transform(result.begin(), result.end(), result.begin(), 
                   [](unsigned char c) { return std::tolower(c); });
    return result;
}

std::string StringProcessor::reverse(const std::string& input) {
    std::string result = input;
    std::reverse(result.begin(), result.end());
    return result;
}

size_t StringProcessor::getLength(const std::string& input) {
    return input.length();
}

} // namespace MyLib
