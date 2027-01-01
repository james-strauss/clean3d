# Clean3D reconstruction - top level
#
# Phase 1: value/resource families of libCL + utility types of libCLU.

CC       ?= gcc
ARCH     ?= -m32
CFLAGS   ?= $(ARCH) -O2 -Wall -Wextra -Wno-unused-parameter -fPIC -Iinclude
LDFLAGS  := $(ARCH) -shared

SRCDIR   := src
LIBDIR   := lib

# Library sources, one directory per library.
CL_SRCS   := $(wildcard $(SRCDIR)/cl/*.c)
CLU_SRCS  := $(wildcard $(SRCDIR)/clu/*.c)
CLIO_SRCS := $(wildcard $(SRCDIR)/clio/*.c)
CLUT_SRCS := $(wildcard $(SRCDIR)/clut/*.c)

.PHONY: all clean

all: $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so $(LIBDIR)/libCLIO.so $(LIBDIR)/libCLUT.so

$(LIBDIR)/libCL.so: $(CL_SRCS) include/cl.h
	@mkdir -p $(LIBDIR)
	$(CC) $(CFLAGS) $(LDFLAGS) $(CL_SRCS) -o $@

$(LIBDIR)/libCLU.so: $(CLU_SRCS) $(LIBDIR)/libCL.so include/clu.h
	$(CC) $(CFLAGS) $(LDFLAGS) $(CLU_SRCS) -o $@

$(LIBDIR)/libCLIO.so: $(CLIO_SRCS) $(LIBDIR)/libCL.so include/clio.h
	$(CC) $(CFLAGS) -Wno-unused-result $(LDFLAGS) $(CLIO_SRCS) -o $@

# no oracle exists for libCLUT (see include/clut.h); include/GL/glut.h is
# used for the GLUT declarations.
$(LIBDIR)/libCLUT.so: $(CLUT_SRCS) $(LIBDIR)/libCL.so include/clut.h include/GL/glut.h
	$(CC) $(CFLAGS) -Iinclude $(LDFLAGS) $(CLUT_SRCS) -o $@ -lm

clean:
	rm -f $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so $(LIBDIR)/libCLIO.so $(LIBDIR)/libCLUT.so
