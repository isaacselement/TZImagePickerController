#import "TZPickerLogger.h"

@implementation TZPickerLogger

+ (instancetype)sharedInstance {
    static TZPickerLogger *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (!instance) {
            instance = [[TZPickerLogger alloc] init];
        }
    });
    return instance;
}

@end
