#include <stdio.h>
#include <string.h>

size_t ft_strlen(const char *s);

static void test(const char *str) {
    size_t orig = strlen(str);
    size_t impl = ft_strlen(str);

    if (orig != impl)
        printf("fail: %s expected %lu, found %lu\n", str, orig, impl);
    else
        printf("passed for %s\n", str);
}

int main() {
    test("");
    test("a");
    test("hello");
    test("Hello, World!");
    test(" ");
    test("\t\n\r");
    test("\0");
    test("he\0llo");
    test("\0hello");
    test("hello\0world");

    return 0;
}
