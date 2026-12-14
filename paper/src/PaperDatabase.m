#import "PaperDatabase.h"
#import <sqlite3.h>

@interface PaperDatabase ()
@property (nonatomic, assign) sqlite3 *database;
@end

@implementation PaperDatabase

- (instancetype)initWithPath:(NSString *)databaseURL {
  self = [super init];
  if (self) {
    if (sqlite3_open(databaseURL.UTF8String, &_database) != SQLITE_OK) {
      return nil;
    }
    [self createTables];
  }
  return self;
}

- (BOOL)createTables {

  //history
  
  /*sqlite3_exec(_database, "", int (*callback)(void *, int, char **, char **),
  void *, char **errmsg);*/

      return YES;
}

- (void)dealloc {
    if(_database) sqlite3_close(_database);
}

@end
