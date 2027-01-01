/*
 * probe_clio.c - libCLIO utility equivalence probe.
 * Exercises the state mask, string helpers, file readers and bit
 * readers against oracle vs reconstructed libCLIO.  Output must be
 * byte-identical.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <clio.h>

static const char* probe_path = "/tmp/clio_probe.bin";

int main(void)
{
    int b, i;
    FILE* f;
    char buf[256];
    char* s;
    unsigned short u16;
    unsigned int u32;

    /* --- feature state: dump initial mask bit-by-bit --- */
    for (b = 0; b < 32; b++)
        printf("bit%02d=%d\n", b, clioIsEnabled(1u << b));

    clioEnable(CLIO_VERBOSE);
    printf("enable verbose -> %d\n", clioIsEnabled(CLIO_VERBOSE));
    clioDisable(CLIO_VERBOSE);
    printf("disable verbose -> %d\n", clioIsEnabled(CLIO_VERBOSE));
    clioEnable(0xF0u);
    clioDisable(0xFFu);
    for (b = 24; b < 32; b++)
        printf("aftermask bit%02d=%d\n", b, clioIsEnabled(1u << b));
    clioDisable(0xFFFFFFFFu);
    clioEnable(0x55555555u);
    for (b = 0; b < 32; b++)
        printf("alt bit%02d=%d\n", b, clioIsEnabled(1u << b));

    /* --- string helpers --- */
    s = clio_string_substring("Hello, World!", 7, 11);
    printf("substr=[%s]\n", s); free(s);
    s = clio_string_substring("Hello, World!", 0, 4);
    printf("substr0=[%s]\n", s); free(s);
    printf("substrNULL=[%p]\n", (void*)clio_string_substring(NULL, 0, 3));
    s = clio_string_duplicate("dup me");
    printf("dup=[%s]\n", s); free(s);
    printf("dupNULL=[%p]\n", (void*)clio_string_duplicate(NULL));

    /* --- clio_fgets with CRLF / lone CR handling --- */
    f = fopen(probe_path, "wb");
    fputs("line one\r\nline two\rline three\nlast", f);
    fclose(f);
    f = fopen(probe_path, "rb");
    for (i = 0; i < 8; i++)
    {
        clio_fgets(buf, f);
        printf("fgets<%s>\n", buf);
        if (buf[0] == '\0') break;
    }
    fclose(f);

    /* --- clio_get_file_string (NUL-terminated reads) --- */
    f = fopen(probe_path, "wb");
    fwrite("abc\0de\0", 1, 7, f);
    fclose(f);
    f = fopen(probe_path, "rb");
    printf("gfs1=[%s]\n", clio_get_file_string(buf, f));
    printf("gfs2=[%s]\n", clio_get_file_string(buf, f));
    printf("pos=%ld\n", ftell(f));
    fclose(f);

    /* --- clio_peek_char --- */
    f = fopen(probe_path, "rb");
    printf("peek=%d pos=%ld\n", clio_peek_char(f), ftell(f));
    fgetc(f);
    printf("peek=%d pos=%ld\n", clio_peek_char(f), ftell(f));
    fclose(f);

    /* --- bit readers --- */
    {
        unsigned char pat[8] = {1,2,3,4,5,6,7,8};
        f = fopen(probe_path, "wb"); fwrite(pat, 1, 8, f); fclose(f);
    }
    f = fopen(probe_path, "rb");
    {
        unsigned char c8 = 0;
        clio_get_8_bits_big_endian(f, &c8);
        printf("b8lo=%u\n", c8);
        clio_get_8_bits_big_endian(f, &c8);
        printf("b8hi=%u\n", c8);
    }
    fclose(f);
    f = fopen(probe_path, "rb");
    clio_get_16_bits_big_endian(f, &u16);
    printf("16be=%04x\n", u16);
    clio_get_16_bits_little_endian(f, &u16);
    printf("16le=%04x\n", u16);
    clio_get_32_bits_big_endian(f, &u32);
    printf("32be=%08x\n", u32);
    fclose(f);

    /* --- save stub --- */
    printf("save=%d\n", clioSaveImage(NULL, NULL));

    return 0;
}
