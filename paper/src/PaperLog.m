#import "PaperLog.h"
#import "PaperApp.h"

@implementation PaperLog

+ (void)log:(NSString *)message category:(nonnull NSString *)category {
  NSURL *logURLFile = [PaperApp logURL];
  if (!logURLFile) {
    return;
  }

  static NSDateFormatter *formatter = nil;
  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"HH:mm:ss";
  });

  NSString *timestamp = [formatter stringFromDate:[NSDate date]];
  NSString *line = [NSString stringWithFormat:@"[%@] [%@] %@\n", timestamp, category, message];

  FILE *file = fopen(logURLFile.fileSystemRepresentation, "a");
  if (file) {
    fputs(line.UTF8String, file);
    fclose(file);
  }
}

+ (void)error:(NSString *)errorMessage category:(nonnull NSString *)category {
  [self log:[NSString stringWithFormat:@"[ERROR] %@", errorMessage]
      category:category];
}

@end