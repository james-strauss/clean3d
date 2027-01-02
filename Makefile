# Clean3D reconstruction - top level
#
# Phase 1: value/resource families of libCL + utility types of libCLU.

CC       ?= gcc
# MODERNIZED (post-v1.0.0): default build is the native ABI (64-bit).
# The faithful 32-bit oracle batteries (tests/) still require the era
# ABI: build those with  make ARCH=-m32  (see tests/Makefile; the
# byte-for-byte regime is frozen at tag v1.0.0).
ARCH     ?=
CFLAGS   ?= $(ARCH) -O2 -Wall -Wextra -Wno-unused-parameter -fPIC -Iinclude
LDFLAGS  := $(ARCH) -shared

# MODERNIZED (post-v1.0.0): the 2007 binaries imported GL/GLU symbols
# with no DT_NEEDED (resolved at runtime from the client's toolkit); the
# faithful artefact is preserved at tag v1.0.0 and in the ARCH=-m32
# legacy builds. The native build DECLARES its dependencies instead, so
# consumers link cleanly without --allow-shlib-undefined.
# libGLU/libglut stage from the user-local prefix64 (system libGL is
# used). Override:  make PREFIX64=/usr/lib/x86_64-linux-gnu ...
PREFIX64 ?= $(CURDIR)/external/prefix64/usr/lib/x86_64-linux-gnu
GLDEV    := $(wildcard $(PREFIX64)/libGLU.so)
# (pre-expand: commas inside -Wl,... would split $(if ...) arguments)
RPATH64  := -Wl,-rpath,$(PREFIX64)
GLPATH64 := $(if $(GLDEV),-L$(PREFIX64) $(RPATH64))

ifeq ($(ARCH),)
  GL_LIBS_CL  := $(GLPATH64) -lGL -lGLU
  GL_LIBS_CLU := $(GLPATH64) -lGL -lGLU
  GL_LIBS_CLUT:= $(GLPATH64) -lGL -lGLU -lglut
  # MODERNIZED: libpng/libjpeg declared (2007 left them dangling; dev
  # link symlinks staged in prefix64, runtimes resolve from the system)
  GL_LIBS_CLIO:= $(GLPATH64) -lpng16 -ljpeg -lm
  GL_LIBS_CHECK := $(GLPATH64) -lGLU
else
  GL_LIBS_CHECK :=
endif

# proper SONAMEs in native builds (legacy keeps bare-name shape so the
# 32-bit harness link lines stay untouched)
SONAMEFLAG = -Wl,-soname,$(notdir $@)

# legacy 32-bit: faithful dangling imports, no declared deps
ifeq ($(ARCH),-m32)
  GL_LIBS_CL  :=
  GL_LIBS_CLU := -lm
  GL_LIBS_CLUT:= -lm
  GL_LIBS_CLIO:= -lm
  SONAMEFLAG  :=
  GL_LIBS_CHECK :=
endif

SRCDIR   := src
LIBDIR   := lib

# native builds declare inter-library deps (legacy 32-bit keeps the
# original dangling-reference shape; consumers supply everything)
ifeq ($(ARCH),)
  # (shared-lib links leave undefined refs undefined, so --as-needed
  # would silently drop the declared inter-library deps - force-keep)
  INTER  := -Wl,--no-as-needed -L$(LIBDIR) -lCL -Wl,-rpath,$(CURDIR)/$(LIBDIR)
  INTER2 := -Wl,--no-as-needed -L$(LIBDIR) -lCL -lCLU -Wl,-rpath,$(CURDIR)/$(LIBDIR)
else
  INTER  :=
  INTER2 :=
endif

# Library sources, one directory per library.
CL_SRCS   := $(wildcard $(SRCDIR)/cl/*.c)
CLU_SRCS  := $(wildcard $(SRCDIR)/clu/*.c)
CLIO_SRCS := $(wildcard $(SRCDIR)/clio/*.c)
CLUT_SRCS := $(wildcard $(SRCDIR)/clut/*.c)

.PHONY: all clean check

all: $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so $(LIBDIR)/libCLIO.so $(LIBDIR)/libCLUT.so

# NATIVE smoke check (modern path). The full live-oracle equivalence
# batteries in tests/ compare against the 2007 32-bit binaries and are
# a v1.0.0-era regime: run those with  make ARCH=-m32 -C tests  after
# an ARCH=-m32 library build.
check: all
	@mkdir -p $(LIBDIR)/tests
	$(CC) $(ARCH) -O2 -Wall -Iinclude tests/test_ref_math.c \
	    -o $(LIBDIR)/tests/test_ref_math -L$(LIBDIR) -lCLU -lCL -lm $(GL_LIBS_CHECK) \
	    -Wl,-rpath,$(PWD)/$(LIBDIR)
	./$(LIBDIR)/tests/test_ref_math
	$(CC) $(ARCH) -Wall -Iinclude -c tests/test_header_sizes.c -o /dev/null
	@echo "native check done"
	@echo "(32-bit oracle batteries: make clean && make ARCH=-m32 && make -C tests test)"


$(LIBDIR)/libCL.so: $(CL_SRCS) include/cl.h
	@mkdir -p $(LIBDIR)
	$(CC) $(CFLAGS) $(LDFLAGS) $(CL_SRCS) -o $@ $(SONAMEFLAG) $(GL_LIBS_CL)

$(LIBDIR)/libCLU.so: $(CLU_SRCS) $(LIBDIR)/libCL.so include/clu.h
	$(CC) $(CFLAGS) $(LDFLAGS) $(CLU_SRCS) -o $@ $(SONAMEFLAG) $(INTER) $(GL_LIBS_CLU)

$(LIBDIR)/libCLIO.so: $(CLIO_SRCS) $(LIBDIR)/libCL.so include/clio.h
	$(CC) $(CFLAGS) -Wno-unused-result $(LDFLAGS) $(CLIO_SRCS) -o $@ $(SONAMEFLAG) $(INTER2) $(GL_LIBS_CLIO)

# no oracle exists for libCLUT (see include/clut.h); include/GL/glut.h is
# used for the GLUT declarations.
$(LIBDIR)/libCLUT.so: $(CLUT_SRCS) $(LIBDIR)/libCL.so include/clut.h include/GL/glut.h
	$(CC) $(CFLAGS) -Iinclude $(LDFLAGS) $(CLUT_SRCS) -o $@ $(SONAMEFLAG) $(INTER2) $(GL_LIBS_CLUT)

clean:
	rm -f $(LIBDIR)/libCL.so $(LIBDIR)/libCLU.so $(LIBDIR)/libCLIO.so $(LIBDIR)/libCLUT.so
