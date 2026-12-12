#include <stdio.h>
#include <string.h>

char *ft_strcpy(char *restrict dst, const char *restrict src);

static void test(const char *src) {
    char dst1[128];
    char dst2[128];

    char *orig = strcpy(dst1, src);
    char *impl = ft_strcpy(dst2, src);

    if (!strcmp(orig, impl) && impl == dst2)
        printf("passed src: \"%s\"\n", src);
    else
        printf("failed src: \"%s\"\n", src);
}

int main(void)
{
    test("");
    test("a");
    test("hello");
    test("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
    test("he\tllo\nwor    ld");
    test("test\0test");

    return 0;
}
