#import "PaperDatabase.h"
#import "PaperLog.h"
#import <Foundation/Foundation.h>
#import "PaperCopy.h"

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
    if (![self createTable])
      return nil;
  }
  return self;
}

- (BOOL)createTable {

  char *errorMessage = NULL;
  const char *sqlRequest = "CREATE TABLE IF NOT EXISTS history ("
                           "id INTEGER PRIMARY KEY,"
                           "app_name TEXT,"
                           "kind INTEGER NOT NULL,"
                           "path TEXT,"
                           "content TEXT,"
                           "timestamp REAL NOT NULL"
                           ");"
                           "CREATE INDEX IF NOT EXISTS order_by_timestamp ON history(timestamp)";

  if (sqlite3_exec(_database, sqlRequest, NULL, NULL, &errorMessage) !=
      SQLITE_OK) {
    NSLog(@"%s", errorMessage);
    sqlite3_free(errorMessage);
    return NO;
  }

  return YES;
}

- (BOOL)insertObject:(PaperCopy *)paperCopy {

  sqlite3_stmt *sqlStatement = NULL;
  int rc = SQLITE_OK;

  const char *sqlRequest =
      "INSERT INTO history (app_name, kind, path, content, timestamp) "
      "VALUES (?, ?, ?, ?, ?)";

  if (sqlite3_prepare_v2(_database, sqlRequest, -1, &sqlStatement, 0) ==
      SQLITE_OK) {
    rc |= sqlite3_bind_text(sqlStatement, 1, paperCopy.appName.UTF8String, -1,
                            SQLITE_TRANSIENT);
    rc |= sqlite3_bind_int(sqlStatement, 2, paperCopy.kind);
    rc |= sqlite3_bind_text(sqlStatement, 3, paperCopy.path.UTF8String, -1,
                            SQLITE_TRANSIENT);
    rc |= sqlite3_bind_text(sqlStatement, 4, paperCopy.content.UTF8String, -1,
                            SQLITE_TRANSIENT);
    rc |= sqlite3_bind_double(sqlStatement, 5,
                              [paperCopy.timestamp timeIntervalSince1970]);

    if (rc == SQLITE_OK) {
      if (sqlite3_step(sqlStatement) == SQLITE_DONE) {
        sqlite3_finalize(sqlStatement);
        return YES;
      }
    }
  }

  sqlite3_errmsg(_database);
  sqlite3_finalize(sqlStatement);
  return NO;
}

- (nullable PaperCopy *)getLastTextObject {

  // we only search the last object with text or link.
  PaperCopy *paperCopy = nil;
  sqlite3_stmt *sqlStatement = NULL;
  const char *sqlRequest = "SELECT app_name, kind, content, timestamp FROM "
                           "history WHERE kind IN (?, ?) ORDER "
                           "BY timestamp DESC LIMIT 1";

  if (sqlite3_prepare_v2(_database, sqlRequest, -1, &sqlStatement, 0) ==
      SQLITE_OK) {
    sqlite3_bind_int(sqlStatement, 1, PaperCopyTypeLink);
    sqlite3_bind_int(sqlStatement, 2, PaperCopyTypeText);
    while (sqlite3_step(sqlStatement) == SQLITE_ROW) {

      const unsigned char *rawAppName = sqlite3_column_text(sqlStatement, 0);
      NSString *appName =
          rawAppName ? [NSString stringWithUTF8String:(const char *)rawAppName]
                     : nil;

      PaperCopyType kind = sqlite3_column_int(sqlStatement, 1);

      const unsigned char *rawContent = sqlite3_column_text(sqlStatement, 2);
      NSString *content =
          rawContent ? [NSString stringWithUTF8String:(const char *)rawContent]
                     : nil;

      double rawTimestamp = sqlite3_column_double(sqlStatement, 3);
      NSDate *timestamp = [NSDate dateWithTimeIntervalSince1970:rawTimestamp];

      paperCopy = [[PaperCopy alloc] initWithAppName:appName
                                                kind:kind
                                                path:nil
                                             content:content
                                           timestamp:timestamp];
    }
  } else {
    [PaperLog error:[NSString stringWithUTF8String:sqlite3_errmsg(_database)] category:@"database"];
  }

  sqlite3_finalize(sqlStatement);
  return paperCopy;
}

- (BOOL)clearHistory {
  char *errorMessage = NULL;
  const char *sqlRequest = "PRAGMA secure_delete = ON; DELETE FROM history";
  if (sqlite3_exec(_database, sqlRequest, NULL, NULL, &errorMessage) ==
      SQLITE_OK) {
    return YES;
  }
  [PaperLog error:[NSString stringWithUTF8String:sqlite3_errmsg(_database)] category:@"database"];
  return NO;
}

- (BOOL)deleteObjectWithId:(sqlite3_int64)objectId {
  const char *sqlRequest = "DELETE from history WHERE id = ?";
  sqlite3_stmt *sqlStatement = NULL;

  if (sqlite3_prepare_v2(_database, sqlRequest, -1, &sqlStatement, 0) ==
      SQLITE_OK) {
    sqlite3_bind_int64(sqlStatement, 1, objectId);
    if (sqlite3_step(sqlStatement) == SQLITE_DONE) {
      sqlite3_finalize(sqlStatement);
      if (sqlite3_changes(_database) > 0)
        return YES;
    }
  }

  [PaperLog error:[NSString stringWithUTF8String:"Unvailable to delete this item from the history"] category:@"database"];
  sqlite3_finalize(sqlStatement);
  return NO;
}

- (NSArray<PaperCopy *> *)searchObject:(NSString *)searchTerm
                                  type:(PaperCopyType)type {
  sqlite3_stmt *sqlStatement = NULL;
  char additionnalRequest[1024] = {0};
  NSMutableArray<PaperCopy *> *paperArray =
      [[NSMutableArray<PaperCopy *> alloc] initWithCapacity:10];
  NSArray<PaperCopy *> *result = nil;

  if (type != PaperCopyTypeAll) {
    snprintf(additionnalRequest, sizeof(additionnalRequest), "AND kind = %ld", (long)type);
  }

  NSLog(@"%s", additionnalRequest);
  NSString *sqlString = [NSString stringWithFormat:@"SELECT app_name, kind, substr(content, 1, 300), timestamp from history WHERE content LIKE ? %s LIMIT 200", additionnalRequest];
  const char *sqlRequest = sqlString.UTF8String;

  if (sqlite3_prepare_v2(_database, sqlRequest, -1, &sqlStatement, 0) ==
      SQLITE_OK) {
    NSString *likePattern = [NSString stringWithFormat:@"%%%@%%", searchTerm];
    sqlite3_bind_text(sqlStatement, 1, likePattern.UTF8String, -1,
                      SQLITE_TRANSIENT);

    while (sqlite3_step(sqlStatement) == SQLITE_ROW) {
      const unsigned char *rawAppName = sqlite3_column_text(sqlStatement, 0);
      NSString *appName =
          rawAppName ? [NSString stringWithUTF8String:(const char *)rawAppName]
                     : nil;

      PaperCopyType kind = sqlite3_column_int(sqlStatement, 1);

      const unsigned char *rawContent = sqlite3_column_text(sqlStatement, 2);
      NSString *content =
          rawContent ? [NSString stringWithUTF8String:(const char *)rawContent]
                     : nil;

      double rawTimestamp = sqlite3_column_double(sqlStatement, 3);
      NSDate *timestamp = [NSDate dateWithTimeIntervalSince1970:rawTimestamp];

      PaperCopy *copy = [[PaperCopy alloc] initWithAppName:appName kind:kind path:nil content:content timestamp:timestamp];
      [paperArray addObject:copy];
    }

    result = [paperArray copy];
  }

  sqlite3_finalize(sqlStatement);
  return result;
}

- (void)dealloc {
  if (_database)
    sqlite3_close(_database);
}

@end
