#ifndef MYLIB_EXPORT_H
#define MYLIB_EXPORT_H

// 导出/导入宏定义，用于Windows DLL
#ifdef _WIN32
    #ifdef MYLIB_EXPORTS
        #define MYLIB_API __declspec(dllexport)
    #else
        #define MYLIB_API __declspec(dllimport)
    #endif
#else
    // 非Windows平台使用默认可见性
    #define MYLIB_API
#endif

// C语言兼容性宏
#ifdef __cplusplus
    #define MYLIB_C_API extern "C" MYLIB_API
#else
    #define MYLIB_C_API MYLIB_API
#endif

#endif // MYLIB_EXPORT_H
