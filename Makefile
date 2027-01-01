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
CLIO_SRCS  := $(wildcard $(SRCDIR)/clio*.c)
CL_SRCS    := $(filter-out $(CLU_SRCS) $(CLIO_SRCS),$(ALL_CL))

.PHONY: all clean

all: $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so $(LIBDIR)/libCLIO.so

$(LIBDIR)/libCL.so: $(CL_SRCS) include/cl.h
	@mkdir -p $(LIBDIR)
	$(CC) $(CFLAGS) $(LDFLAGS) $(CL_SRCS) -o $@

$(LIBDIR)/libCLU.so: $(CLU_SRCS) $(LIBDIR)/libCL.so include/clu.h
	$(CC) $(CFLAGS) $(LDFLAGS) $(CLU_SRCS) -o $@ -L$(LIBDIR) -lCL

$(LIBDIR)/libCLIO.so: $(CLIO_SRCS) $(LIBDIR)/libCL.so include/clio.h
	$(CC) $(CFLAGS) -Wno-unused-result $(LDFLAGS) $(CLIO_SRCS) -o $@

clean:
	rm -f $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so $(LIBDIR)/libCLIO.so
