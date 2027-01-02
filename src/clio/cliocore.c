/*
 * cliocore.c - libCLUT reconstruction: feature state + low-level file
 * utilities.  All functions reconstructed instruction-by-instruction from
 * libCLIO.so (addresses noted).
 *
 * Original source file names (from .symtab): clio.c cliointernal.c
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "clio.h"

/* ------------------------------------------------------------------ */
/* Feature state (clio.c: clioEnable/cliomask)                          */
/* The original stores the mask in a single static uint32 whose         */
/* .data initial value is 0 - not all-ones like the libCL feature mask.     */
/* ------------------------------------------------------------------ */

static unsigned int cliomask = 0x00000000U;
   /* runtime probe: initial mask = 0 (quiet). The 0x4728203a seen
     * in the raw .data image is unrelated heap-resident data. */

void clioEnable(unsigned int features)    { cliomask |= features; }
void clioDisable(unsigned int features)   { cliomask &= ~features; }
bool clioIsEnabled(unsigned int features) { return (cliomask & features) != 0; }

/* ------------------------------------------------------------------ */
/* Little file-reading helpers (cliointernal.c)                         */
/* ------------------------------------------------------------------ */

/* clio_peek_char @0x3794: tell, getc, seek back, return char */
int clio_peek_char(FILE* file)
{
    long pos;
    int c;

    pos = ftell(file);
    c = fgetc(file);
    fseek(file, pos, SEEK_SET);
    return c;
}

/*
 * clio_get_file_string @0x37dc: read 1 byte at a time into str until a NUL
 * byte is consumed (the NUL is stored).  Hard cap of 0x96 reads.
 */
char* clio_get_file_string(char* str, FILE* file)
{
    unsigned int i = 0;
    unsigned char c = 'a';

    do
    {
        fread(&c, 1, 1, file);
        str[i] = (char)c;
        i++;
    } while (c != 0 && i <= 0x95);

    return str;
}

/*
 * clio_fgets @0x3834: 1-byte read loop.
 *  '\n' -> store '\n', NUL, done.
 *  '\r' -> if the NEXT char is '\n' consume it; store '\n', NUL, done.
 *  other -> store, advance; stop when i > 0x94 (store NUL, done).
 *  EOF   -> store NUL, done.
 */
char* clio_fgets(char* str, FILE* file)
{
    unsigned int i = 0;
    unsigned char c = 'a';

    for (;;)
    {
        if (fread(&c, 1, 1, file) == 0)
            break;                       /* EOF */

        if (c == '\n')
        {
            str[i] = '\n';
            i++;
            str[i] = '\0';
            return str;
        }
        if (c == '\r')
        {
            if (clio_peek_char(file) == '\n')
                fread(&c, 1, 1, file);   /* consume the LF of CRLF */
            str[i] = '\n';
            i++;
            str[i] = '\0';
            return str;
        }

        str[i] = (char)c;
        i++;
        if (i > 0x94)
            break;
    }

    str[i] = '\0';
    return str;
}

/* ------------------------------------------------------------------ */
/* Binary readers.  NOTE the inconsistent argument order recovered     */
/* from the binary: big-endian variants take (file, out), little-       */
/* endian variants take (out, file) and fread straight through.         */
/* ------------------------------------------------------------------ */

unsigned char* clio_get_8_bits_big_endian(FILE* file, unsigned char* c)
{
    fread(c, 1, 1, file);
    return c;
}

void clio_get_16_bits_big_endian(FILE* file, unsigned short* s)
{
    unsigned char b[2];
    unsigned short v;

    *s = 0;
    fread(b, 2, 1, file);
    v = (unsigned short)((b[0] << 8) | b[1]);
    *s = v;
}

void clio_get_16_bits_little_endian(FILE* file, unsigned short* s)
{
    fread(s, 2, 1, file);
}

void clio_get_32_bits_little_endian(FILE* file, unsigned int* i)
{
    fread(i, 4, 1, file);
}

void clio_get_32_bits_big_endian(FILE* file, unsigned int* i)
{
    unsigned char b[4];
    unsigned int v;

    *i = 0;
    fread(b, 4, 1, file);
    v = ((unsigned int)b[0] << 24) | ((unsigned int)b[1] << 16) |
        ((unsigned int)b[2] << 8) | (unsigned int)b[3];
    *i = v;
}

/* ------------------------------------------------------------------ */
/* String helpers                                                       */
/* ------------------------------------------------------------------ */

/*
 * clio_string_substring @0x39ec.
 * Quirk: allocates len+2 bytes and terminates at dst[len+1].
 * Returns NULL for NULL input; prints a note when the span is empty but
 * still allocates (malloc(2) path).
 */
char* clio_string_substring(const char* string,
                            unsigned int start, unsigned int end)
{
    char* newstring;
    unsigned int len;

    if (string == NULL) return NULL;

    len = end - start;

    if (len + 1 == 0)
        printf("%s() : WARNING : substring of zero length\n",
               "clio_string_substring");

    newstring = (char*)malloc(len + 2);
    strncpy(newstring, string + start, len + 1);
    newstring[len + 1] = '\0';
    return newstring;
}

char* clio_string_duplicate(const char* string)
{
    char* newstring;
    size_t len;

    if (string == NULL) return NULL;

    len = strlen(string) + 1;
    newstring = (char*)malloc(len);
    strcpy(newstring, string);
    return newstring;
}

/* ------------------------------------------------------------------ */
/* clioSaveImage @0x291c: the original is a stub that always succeeds.  */
/* ------------------------------------------------------------------ */

bool clioSaveImage(const CLimage* image, const char* filename)
{
    return 1;
}
