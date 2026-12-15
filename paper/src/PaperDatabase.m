#import "PaperDatabase.h"
#import <sqlite3.h>

@interface PaperDatabase ()
@property(nonatomic, assign) sqlite3 *database;
@end

@implementation PaperDatabase

- (instancetype)initWithPath:(NSString *)databaseURL {
  self = [super init];
  if (self) {
    if (sqlite3_open(databaseURL.UTF8String, &_database) != SQLITE_OK) {
      return nil;
    }
    [self createTable];
  }
  return self;
}

- (BOOL)createTable {

  char *errorMessage;
  const char *sqlRequest = "CREATE TABLE IF NOT EXISTS history ("
                           "id INTEGER PRIMARY KEY,"
                           "app_name TEXT,"
                           "kind INTEGER,"
                           "path TEXT,"
                           "content TEXT,"
                           "timestamp REAL"
                           ");";

  if (sqlite3_exec(_database, sqlRequest, NULL, NULL, &errorMessage) !=
      SQLITE_OK) {
    NSLog(@"%s", errorMessage);
    sqlite3_free(errorMessage);
    return NO;
  }

  return YES;
}

- (BOOL)insertObject:(PaperCopy *)paperCopy {

  NSString *appName =
      paperCopy.appName ? [NSString stringWithFormat:@"'%@'", paperCopy.appName]
                        : @"NULL";
  NSString *path = paperCopy.path
                       ? [NSString stringWithFormat:@"'%@'", paperCopy.path]
                       : @"NULL";

  NSString *content =
      paperCopy.content ? [NSString stringWithFormat:@"'%@'", paperCopy.content]
                        : @"NULL";

  char *errorMessage;
  const NSString *sqlRequest = [NSString
      stringWithFormat:
          @"INSERT INTO history (app_name, kind, path, content, timestamp)"
          @"VALUES (%@, %lu, %@, %@, %f)",
          appName, paperCopy.kind, path,
          content,
          [paperCopy.timestamp timeIntervalSince1970]];

  if (sqlite3_exec(_database, sqlRequest.UTF8String, NULL, NULL,
                   &errorMessage) != SQLITE_OK) {
    NSLog(@"%s", errorMessage);
    sqlite3_free(errorMessage);
    return NO;
  }

  return YES;
}

- (void)dealloc {
  if (_database)
    sqlite3_close(_database);
}

@end
