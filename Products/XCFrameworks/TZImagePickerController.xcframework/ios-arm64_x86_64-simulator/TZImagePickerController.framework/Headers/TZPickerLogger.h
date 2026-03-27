#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

static NSString * const TAG_OF_TZPickerLogger = @"TZPicker";


#ifndef __FILENAME__
#define __FILENAME__ (strrchr(__FILE__,'/')+1)
#endif


#define __TZPICKER_LOG__(level, tag, file, line, func, format, ...) \
do { \
    if (TZPickerLogger.sharedInstance.verboseLogger != nil || TZPickerLogger.sharedInstance.simpleLogger != nil) { \
        NSString *msg = [NSString stringWithFormat:format, ##__VA_ARGS__, nil]; \
        if (TZPickerLogger.sharedInstance.verboseLogger) { \
            TZPickerLogger.sharedInstance.verboseLogger(level, tag, [NSString stringWithUTF8String:file], line, [NSString stringWithUTF8String:func], msg); \
        } else if (TZPickerLogger.sharedInstance.simpleLogger) { \
            TZPickerLogger.sharedInstance.simpleLogger(msg); \
        } \
    } \
} while(0)


#define TZPICKER_LOG_E(format, ...) __TZPICKER_LOG__(4, TAG_OF_TZPickerLogger, __FILENAME__, __LINE__, __FUNCTION__, format, ##__VA_ARGS__)
#define TZPICKER_LOG_W(format, ...) __TZPICKER_LOG__(3, TAG_OF_TZPickerLogger, __FILENAME__, __LINE__, __FUNCTION__, format, ##__VA_ARGS__)
#define TZPICKER_LOG_I(format, ...) __TZPICKER_LOG__(2, TAG_OF_TZPickerLogger, __FILENAME__, __LINE__, __FUNCTION__, format, ##__VA_ARGS__)
#define TZPICKER_LOG_D(format, ...) __TZPICKER_LOG__(1, TAG_OF_TZPickerLogger, __FILENAME__, __LINE__, __FUNCTION__, format, ##__VA_ARGS__)


@interface TZPickerLogger : NSObject

+ (instancetype)sharedInstance ;

// 在 define 中使用了，改名请谨慎。若 verboseLogger == nil, simpleLogger 才会被使用
@property (copy) void(^ _Nullable simpleLogger)(NSString * _Nonnull message);

// 在 define 中使用了，改名请谨慎。包含了 级别/模块名/文件名/行号/函数名/日志 信息
@property (copy) void(^ _Nullable verboseLogger)(int level, NSString * _Nonnull tag, NSString * _Nonnull file, int line, NSString * _Nonnull function, NSString * _Nonnull message);

@end


NS_ASSUME_NONNULL_END
