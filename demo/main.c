#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "mylib_c.h"

#define BUFFER_SIZE 256

void print_separator(const char* title) {
    printf("\n=== %s ===\n", title);
}

void test_string_operation(const char* operation_name, 
                         int (*operation)(const char*, char*, size_t),
                         const char* input) {
    char output[BUFFER_SIZE];
    int result = operation(input, output, BUFFER_SIZE);
    
    if (result == 0) {
        printf("%s: \"%s\" -> \"%s\"\n", operation_name, input, output);
    } else {
        printf("%s: Error %d for input \"%s\"\n", operation_name, result, input);
    }
}

int main() {
    printf("MyLib C Interface Demo\n");
    printf("======================\n");
    
    // ÏÔÊ¾¿â°æ±¾
    print_separator("Library Version");
    printf("Version: %s\n", mylib_get_version());
    
    // ²âÊÔ×Ö·û´®
    const char* test_strings[] = {
        "Hello, World!",
        "C Programming",
        "Dynamic Library Test",
        "1234567890",
        ""
    };
    
    size_t num_tests = sizeof(test_strings) / sizeof(test_strings[0]);
    
    for (size_t i = 0; i < num_tests; i++) {
        const char* test_str = test_strings[i];
        
        printf("\n--- Test Case %zu: \"%s\" ---\n", i + 1, test_str);
        
        // ²âÊÔ×Ö·û´®³¤¶È
        size_t length = mylib_get_length(test_str);
        printf("Length: %zu\n", length);
        
        // ²âÊÔ×ª´óÐ´
        test_string_operation("ToUpper", mylib_to_upper, test_str);
        
        // ²âÊÔ×ªÐ¡Ð´  
        test_string_operation("ToLower", mylib_to_lower, test_str);
        
        // ²âÊÔ·´×ª
        test_string_operation("Reverse", mylib_reverse, test_str);
    }
    
    // ´íÎó´¦Àí²âÊÔ
    print_separator("Error Handling Tests");
    
    // ²âÊÔNULLÊäÈë
    printf("Testing NULL input handling:\n");
    size_t null_length = mylib_get_length(NULL);
    printf("Length of NULL: %zu\n", null_length);
    
    // ²âÊÔ»º³åÇøÌ«Ð¡µÄÇé¿ö
    printf("\nTesting small buffer:\n");
    char small_buffer[5];
    int result = mylib_to_upper("This is a very long string", small_buffer, sizeof(small_buffer));
    printf("Small buffer test result: %d (expected: -2)\n", result);
    
    // ³É¹¦²âÊÔÓÃÀý
    print_separator("Interactive Test");
    printf("Enter a string to test (max 255 chars): ");
    char user_input[BUFFER_SIZE];
    
    if (fgets(user_input, sizeof(user_input), stdin)) {
        // ÒÆ³ý»»ÐÐ·û
        size_t len = strlen(user_input);
        if (len > 0 && user_input[len-1] == '\n') {
            user_input[len-1] = '\0';
        }
        
        printf("\nYour input: \"%s\"\n", user_input);
        printf("Length: %zu\n", mylib_get_length(user_input));
        
        test_string_operation("ToUpper", mylib_to_upper, user_input);
        test_string_operation("ToLower", mylib_to_lower, user_input);
        test_string_operation("Reverse", mylib_reverse, user_input);
    }
    
    print_separator("Demo Complete");
    printf("Press Enter to exit...");
    getchar();
    
    return 0;
}
