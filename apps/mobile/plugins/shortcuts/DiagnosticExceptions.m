// DIAGNOSTIC BUILD: send uncaught Objective-C exceptions to the local test receiver. Revert after the fix.
#import <Foundation/Foundation.h>

static void DiagnosticSend(NSString *text) {
  NSURL *url = [NSURL URLWithString:@"http://192.168.1.13:8787/diag"];
  NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
  request.HTTPMethod = @"POST";
  [request setValue:@"text/plain" forHTTPHeaderField:@"Content-Type"];
  request.HTTPBody = [text dataUsingEncoding:NSUTF8StringEncoding];
  dispatch_semaphore_t done = dispatch_semaphore_create(0);
  [[[NSURLSession sharedSession] dataTaskWithRequest:request
                                   completionHandler:^(NSData *d, NSURLResponse *r, NSError *e) {
                                     dispatch_semaphore_signal(done);
                                   }] resume];
  dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, 4 * NSEC_PER_SEC));
}

static void DiagnosticHandler(NSException *exception) {
  NSString *stack = [[exception.callStackSymbols subarrayWithRange:NSMakeRange(0, MIN(30, exception.callStackSymbols.count))] componentsJoinedByString:@"\n"];
  DiagnosticSend([NSString stringWithFormat:@"OBJC EXCEPTION %@: %@\n%@", exception.name, exception.reason ?: @"no reason", stack]);
}

__attribute__((constructor)) static void DiagnosticInstall(void) {
  NSSetUncaughtExceptionHandler(&DiagnosticHandler);
}
