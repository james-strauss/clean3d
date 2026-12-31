# Clean3D reconstruction - top level
#
# Phase 1: value/resource families of libCL + utility types of libCLU.

CC       ?= gcc
ARCH     ?= -m32
CFLAGS   ?= $(ARCH) -O2 -Wall -Wextra -Wno-unused-parameter -fPIC -Iinclude
LDFLAGS  := $(ARCH) -shared

SRCDIR   := src
LIBDIR   := lib

# libCL sources implemented so far (phase 1); note: cl*.c also matches clu*.c
ALL_CL     := $(wildcard $(SRCDIR)/cl*.c)
CLU_SRCS   := $(wildcard $(SRCDIR)/clu*.c)
CL_SRCS    := $(filter-out $(CLU_SRCS),$(ALL_CL))

.PHONY: all clean

all: $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so

$(LIBDIR)/libCL.so: $(CL_SRCS) include/cl.h
	@mkdir -p $(LIBDIR)
	$(CC) $(CFLAGS) $(LDFLAGS) -Wl,-soname,libCL.so $(CL_SRCS) -o $@

$(LIBDIR)/libCLU.so: $(CLU_SRCS) $(LIBDIR)/libCL.so include/clu.h
	$(CC) $(CFLAGS) $(LDFLAGS) -Wl,-soname,libCLU.so $(CLU_SRCS) -o $@ -L$(LIBDIR) -lCL

clean:
	rm -f $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so
