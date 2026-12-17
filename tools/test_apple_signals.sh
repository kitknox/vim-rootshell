#!/bin/bash
# Run after building the XCFrameworks on an Apple Silicon Mac.
set -eu
cd "$(dirname "$0")/.."
slice=ios-arm64_x86_64-maccatalyst
vim="$PWD/.build/vim.xcframework/$slice"
ios="$PWD/../ios_system/.build/ios_system/ios_system.xcframework/$slice"
tmp=$(mktemp -d)
trap 'rm -f "$tmp/check"; rmdir "$tmp"' EXIT

clang -target arm64-apple-ios15.0-macabi -isysroot "$(xcrun --sdk macosx --show-sdk-path)" \
    -F"$vim" -framework vim -Wl,-rpath,"$vim" -Wl,-rpath,"$ios" \
    -o "$tmp/check" -x c - <<'C'
#include <assert.h>
#include <pthread.h>
#include <signal.h>
#include <stdio.h>

extern void mch_init(void);
extern void reset_signals(void);

static sig_t handler(int sig)
{
    struct sigaction sa;
    assert(sigaction(sig, NULL, &sa) == 0);
    return sa.sa_handler;
}

static void *second_instance(void *arg)
{
    mch_init();
    // Vim initially defers SIGTERM. The handler should remain installed.
    assert(raise(SIGTERM) == 0);
    assert(handler(SIGTERM) == handler(SIGBUS));
    reset_signals();
    assert(handler(SIGTERM) != SIG_DFL);
    assert(raise(SIGTERM) == 0);
    return arg;
}

static void *outside_vim(void *arg)
{
    // Deliver the signals without causing a real memory fault.
    assert(handler(SIGBUS) != SIG_DFL && handler(SIGBUS) != SIG_IGN);
    assert(handler(SIGSEGV) == handler(SIGBUS));
    assert(raise(SIGBUS) == 0);
    assert(handler(SIGBUS) == SIG_DFL);
    assert(raise(SIGSEGV) == 0);
    assert(handler(SIGSEGV) == SIG_DFL);
    return arg;
}

int main(void)
{
    pthread_t thread;
    void *result;
    mch_init();
    assert(handler(SIGTERM) != SIG_DFL && handler(SIGTERM) != SIG_IGN);
    assert(raise(SIGTERM) == 0);
    assert(handler(SIGTERM) == handler(SIGBUS));
    assert(pthread_create(&thread, NULL, second_instance, &thread) == 0);
    assert(pthread_join(thread, &result) == 0);
    assert(result == &thread);
    if (handler(SIGTERM) != SIG_DFL)
    {
        puts("Vim intercepted a signal outside its lifetime");
        return 1;
    }
    assert(pthread_create(&thread, NULL, outside_vim, &thread) == 0);
    assert(pthread_join(thread, &result) == 0);
    assert(result == &thread);
    reset_signals();
    return 0;
}
C
"$tmp/check"
