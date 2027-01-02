# Makefile for reconstruction tests.
#   1. Oracle tests: 32-bit, linked against the ORIGINAL libraries in
#      ~/working/zf_new — validate recovered layouts/ABI against the real thing.
#   2. Header tests: compile-only layout assertions (test_header_sizes.c).
#
# (Before gcc-multilib/libc6-dev-i386 were installed, these needed a
#  -nostdlib + crt32.S workaround; see git history / FINDINGS.md. Plain
#  -m32 links work now.)

ZFORIG   ?= $(HOME)/working/zf_new
ORIGLIBS := $(ZFORIG)/libCL.so $(ZFORIG)/libCLU.so
GL32     ?= /usr/lib/i386-linux-gnu/libGL.so.1
OURLIBS  := ../lib/libCL.so ../lib/libCLU.so
LD32     := -m32 -Wl,--allow-shlib-undefined -Wl,-z,lazy

.PHONY: all test clean equiv equiv-check cone-domain

equiv: equiv_oracle equiv_new equiv_m_oracle equiv_m_new equiv_gl_oracle equiv_gl_new

PROBE_CLIO_ORIG := $(ZFORIG)/libCLIO.so
probe_clio_oracle: probe_clio.c
	gcc $(LD32) -I../include $< $(PROBE_CLIO_ORIG) -o $@

probe_clio_new: probe_clio.c ../lib/libCLIO.so
	gcc $(LD32) -I../include $< ../lib/libCLIO.so -Wl,-rpath,'$$ORIGIN/../lib' -o $@







probe-clio: probe_clio_oracle probe_clio_new
	@./probe_clio_oracle > /tmp/clio_o.out 2> /tmp/clio_o.err; echo "rc=$$?" >> /tmp/clio_o.out
	@./probe_clio_new    > /tmp/clio_n.out 2> /tmp/clio_n.err; echo "rc=$$?" >> /tmp/clio_n.out
	@diff /tmp/clio_o.out /tmp/clio_n.out > /tmp/clio_d.out && \
	 diff /tmp/clio_o.err /tmp/clio_n.err > /tmp/clio_de.out && \
	 echo "PROBE-CLIO OK" || { echo "PROBE-CLIO DIFF:"; cat /tmp/clio_d.out /tmp/clio_de.out | head -40; }


equiv_oracle: equiv_values.c
	gcc $(LD32) -I../include $< $(ORIGLIBS) $(GL32) -o $@

equiv_new: equiv_values.c ../lib/libCL.so ../lib/libCLU.so
	gcc $(LD32) -I../include $< $(OURLIBS) $(GL32) -Wl,-rpath,'$$ORIGIN/../lib' -o $@

equiv_m_oracle: equiv_mutators.c
	gcc $(LD32) -I../include $< $(ORIGLIBS) $(GL32) -o $@

equiv_m_new: equiv_mutators.c ../lib/libCL.so ../lib/libCLU.so
	gcc $(LD32) -I../include $< $(OURLIBS) $(GL32) -Wl,-rpath,'$$ORIGIN/../lib' -o $@

MOCKDIR := ../mock

mock: $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62

$(MOCKDIR)/libGL.so.1: mockgl.c
	@mkdir -p $(MOCKDIR)
	gcc -m32 -shared -fPIC -o $@ $< -Wl,-soname,libGL.so.1

$(MOCKDIR)/libpng16.so.16: ../mock/imagemocks.c
	gcc $(LD32) -shared -fPIC -nostartfiles $< -Wl,-soname,libpng16.so.16 -o $@

$(MOCKDIR)/libjpeg.so.62: ../mock/imagemocks.c
	gcc $(LD32) -shared -fPIC -nostartfiles $< -Wl,-soname,libjpeg.so.62 -o $@

$(MOCKDIR)/libGLU.so.1: mockglu.c
	@mkdir -p $(MOCKDIR)
	gcc -m32 -shared -fPIC -o $@ $< -Wl,-soname,libGLU.so.1

equiv_gl_oracle: equiv_gl.c mock
	gcc $(LD32) -I../include $< $(ORIGLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 -Wl,-rpath,'$$ORIGIN/../mock' -o $@

equiv_gl_new: equiv_gl.c mock ../lib/libCL.so ../lib/libCLU.so
	gcc $(LD32) -I../include $< $(OURLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 -Wl,-rpath,'$$ORIGIN/../mock' -Wl,-rpath,'$$ORIGIN/../lib' -o $@

equiv-gl: equiv_gl_oracle equiv_gl_new
	./equiv_gl_oracle > /tmp/equiv_gl_oracle.out 2>/tmp/equiv_gl_oracle.err; rc1=$$?; \
	./equiv_gl_new    > /tmp/equiv_gl_new.out    2>/tmp/equiv_gl_new.err;    rc2=$$?; \
	echo "gl: oracle rc=$$rc1 new rc=$$rc2"; \
	diff /tmp/equiv_gl_oracle.out /tmp/equiv_gl_new.out && echo "EQUIV OK (gl)"; \
	diff /tmp/equiv_gl_oracle.err /tmp/equiv_gl_new.err && echo "STDERR OK (gl)"

../lib/libCL.so:
	$(MAKE) -C .. all

equiv_clu_oracle: equiv_clu.c mock
	gcc $(LD32) -I../include $< $(ORIGLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 -Wl,-rpath,'$$ORIGIN/../mock' -o $@ -lm

equiv_clu_new: equiv_clu.c mock ../lib/libCL.so ../lib/libCLU.so
	gcc $(LD32) -I../include $< $(OURLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 -Wl,-rpath,'$$ORIGIN/../mock' -Wl,-rpath,'$$ORIGIN/../lib' -o $@ -lm

equiv-clu: equiv_clu_oracle equiv_clu_new mock
	./equiv_clu_oracle > /tmp/equiv_clu_oracle.out 2>/tmp/equiv_clu_oracle.err; rc1=$$?; \
	./equiv_clu_new    > /tmp/equiv_clu_new.out    2>/tmp/equiv_clu_new.err;    rc2=$$?; \
	echo "clu: oracle rc=$$rc1 new rc=$$rc2"; \
	diff /tmp/equiv_clu_oracle.out /tmp/equiv_clu_new.out && echo "EQUIV OK (clu)"; \
	diff /tmp/equiv_clu_oracle.err /tmp/equiv_clu_new.err && echo "STDERR OK (clu)"

equiv-check: equiv
	./equiv_oracle > /tmp/equiv_oracle.out 2>/dev/null; rc1=$$?; \
	./equiv_new      > /tmp/equiv_new.out    2>/dev/null; rc2=$$?; \
	echo "values: oracle rc=$$rc1 new rc=$$rc2"; \
	diff /tmp/equiv_oracle.out /tmp/equiv_new.out && echo "EQUIV OK (values)"; \
	./equiv_m_oracle > /tmp/equiv_m_oracle.out 2>/dev/null; rc3=$$?; \
	./equiv_m_new    > /tmp/equiv_m_new.out    2>/dev/null; rc4=$$?; \
	echo "mutators: oracle rc=$$rc3 new rc=$$rc4"; \
	sed 's/0x[0-9a-f]*/0xPTR/g' /tmp/equiv_m_oracle.out > /tmp/equiv_m_oracle.mask; \
	sed 's/0x[0-9a-f]*/0xPTR/g' /tmp/equiv_m_new.out    > /tmp/equiv_m_new.mask; \
	diff /tmp/equiv_m_oracle.mask /tmp/equiv_m_new.mask && echo "EQUIV OK (mutators)"; \
	$(MAKE) equiv-gl

all: test_ref_math test_ref_layouts test_ref_defaults test_ref_containers header-sizes

test_ref_math: test_ref_math.c
	gcc $(LD32) $< $(ORIGLIBS) -o $@

test_ref_layouts: test_ref_layouts.c
	gcc $(LD32) $< $(ORIGLIBS) -o $@

test_ref_defaults: test_ref_defaults.c
	gcc $(LD32) -Wl,--export-dynamic $< $(ORIGLIBS) -o $@

test_ref_containers: test_ref_containers.c
	gcc $(LD32) -Wl,--export-dynamic $< $(ORIGLIBS) -o $@

header-sizes:
	gcc -m32 -Wall -I../include -c test_header_sizes.c -o /dev/null
	@echo "header-sizes OK"

cone-domain: test_cone_domain
	./test_cone_domain

test_cone_domain: test_cone_domain.c ../lib/libCL.so ../lib/libCLU.so
	gcc $(LD32) -I../include $< -Wl,--no-as-needed $(OURLIBS) -Wl,-rpath,'$$ORIGIN/../lib' -o $@ -lm

test: all
	./test_ref_math && echo "ORACLE MATH OK"
	@echo "run ./test_ref_layouts, ./test_ref_defaults, ./test_ref_containers manually (diagnostic dumps)"

clean:
	rm -f test_ref_math test_ref_layouts test_ref_defaults test_ref_containers \
	      test_cone_domain equiv_oracle equiv_new equiv_m_oracle equiv_m_new

# --- clioload image/texture equivalence (TGA data + LoadTexture GL trace) ---

probe_clioload_oracle: probe_clioload.c
	gcc $(LD32) -I../include $< $(ZFORIG)/libCLIO.so $(ZFORIG)/libCLU.so $(ORIGLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 -Wl,--no-as-needed -lm -o $@

probe_clioload_new: probe_clioload.c ../lib/libCLIO.so
	gcc $(LD32) -I../include $< ../lib/libCLIO.so ../lib/libCLU.so ../lib/libCL.so $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 -Wl,-rpath,'$$ORIGIN/../lib' -Wl,--no-as-needed -lm -o $@

probe-height: probe_height_oracle probe_height_new
	@fail=0; n=0; \
	for f in $$(find $(ZFORIG)/data -iname '*.tga' | sort); do \
	  n=$$((n+1)); \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_height_oracle "$$f" > /tmp/ph_o.out 2>&1; oc=$$?; \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_height_new    "$$f" > /tmp/ph_n.out 2>&1; nc=$$?; \
	  if ! diff -q /tmp/ph_o.out /tmp/ph_n.out > /dev/null || [ "$$oc" != "$$nc" ]; then \
	    echo "DIFF $$f (rc $$oc vs $$nc)"; diff /tmp/ph_o.out /tmp/ph_n.out | head -6; fail=1; fi; \
	done; \
	if [ $$fail = 0 ]; then echo "PROBE-HEIGHT OK ($$n files)"; else echo "PROBE-HEIGHT FAILED"; exit 1; fi

probe_height_oracle: probe_height.c
	gcc $(LD32) -I../include $< $(ZFORIG)/libCLIO.so $(ORIGLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,--no-as-needed -lm -o $@

probe_height_new: probe_height.c ../lib/libCLIO.so
	gcc $(LD32) -I../include $< ../lib/libCLIO.so ../lib/libCLU.so ../lib/libCL.so $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,-rpath,'$$ORIGIN/../lib' -Wl,--no-as-needed -lm -o $@

probe-clioload: probe_clioload_oracle probe_clioload_new
	@fail=0; n=0; \
	for f in $$(find $(ZFORIG)/data -iname '*.tga' -o -iname '*.png' | sort); do \
	  n=$$((n+1)); \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_clioload_oracle "$$f" > /tmp/co_o.out 2>&1; oc=$$?; \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_clioload_new    "$$f" > /tmp/co_n.out 2>&1; nc=$$?; \
	  if ! diff -q /tmp/co_o.out /tmp/co_n.out > /dev/null || [ "$$oc" != "$$nc" ]; then \
	    sed -i -e 's|./probe_clioload_oracle:|probe:|' -e 's|.*/libCLIO.so|libCLIO.so|' /tmp/co_o.out; sed -i -e 's|./probe_clioload_new:|probe:|' -e 's|.*/libCLIO.so|libCLIO.so|' /tmp/co_n.out; \
	    if ! diff -q /tmp/co_o.out /tmp/co_n.out > /dev/null || [ "$$oc" != "$$nc" ]; then echo "DIFF $$f (rc $$oc vs $$nc)"; diff /tmp/co_o.out /tmp/co_n.out | head -6; fail=1; fi; \
	  fi; \
	done; \
	if [ $$fail = 0 ]; then echo "PROBE-CLIOLOAD OK ($$n files)"; else echo "PROBE-CLIOLOAD FAILED"; fi

# --- OBJ loader equivalence (crafted + real game models, quiet+verbose) ---

probe_objload_oracle: probe_objload.c
	gcc $(LD32) -I../include $< $(ZFORIG)/libCLIO.so $(ZFORIG)/libCLU.so $(ORIGLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,--no-as-needed -lm -o $@

probe_objload_new: probe_objload.c ../lib/libCLIO.so
	gcc $(LD32) -I../include $< ../lib/libCLIO.so ../lib/libCLU.so ../lib/libCL.so $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,-rpath,'$$ORIGIN/../lib' -Wl,--no-as-needed -lm -o $@

probe-obj: probe_objload_oracle probe_objload_new
	@fail=0; n=0; \
	for f in $$(ls $(CURDIR)/objs/*.obj; find $(ZFORIG)/data -iname '*.obj' | sort); do \
	 for v in "" x; do \
	  n=$$((n+1)); \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_objload_oracle "$$f" "$$v" > /tmp/ob_o.out 2>&1; oc=$$?; \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_objload_new    "$$f" "$$v" > /tmp/ob_n.out 2>&1; nc=$$?; \
	  sed -i -e 's|./probe_objload_oracle|probe|' -e 's|.*/libCLIO.so|libCLIO.so|' /tmp/ob_o.out; sed -i -e 's|./probe_objload_new|probe|' -e 's|.*/libCLIO.so|libCLIO.so|' /tmp/ob_n.out; \
	  if ! diff -q /tmp/ob_o.out /tmp/ob_n.out > /dev/null || [ "$$oc" != "$$nc" ]; then echo "DIFF $$f v='$$v' (rc $$oc vs $$nc)"; diff /tmp/ob_o.out /tmp/ob_n.out | head -6; fail=1; fi; \
	 done; \
	done; \
	if [ $$fail = 0 ]; then echo "PROBE-OBJ OK ($$n runs)"; else echo "PROBE-OBJ FAILED"; exit 1; fi

# --- PLY loader equivalence (ascii/binary/quirks, quiet+verbose) ---

probe_plyload_oracle: probe_objload.c
	gcc $(LD32) -I../include -DPLY_PROBE $< $(ZFORIG)/libCLIO.so $(ZFORIG)/libCLU.so $(ORIGLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,--no-as-needed -lm -o $@

probe_plyload_new: probe_objload.c ../lib/libCLIO.so
	gcc $(LD32) -I../include -DPLY_PROBE $< ../lib/libCLIO.so ../lib/libCLU.so ../lib/libCL.so $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,-rpath,'$$ORIGIN/../lib' -Wl,--no-as-needed -lm -o $@

probe-ply: probe_plyload_oracle probe_plyload_new
	@fail=0; n=0; \
	for f in $$(ls $(CURDIR)/plys/*.ply | sort); do \
	 for v in "" x; do \
	  n=$$((n+1)); \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_plyload_oracle "$$f" "$$v" > /tmp/pl_o.out 2>&1; oc=$$?; \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_plyload_new    "$$f" "$$v" > /tmp/pl_n.out 2>&1; nc=$$?; \
	  sed -i -e 's|./probe_plyload_oracle|probe|' -e 's|.*/libCLIO.so|libCLIO.so|' /tmp/pl_o.out; sed -i -e 's|./probe_plyload_new|probe|' -e 's|.*/libCLIO.so|libCLIO.so|' /tmp/pl_n.out; \
	  if ! diff -q /tmp/pl_o.out /tmp/pl_n.out > /dev/null || [ "$$oc" != "$$nc" ]; then echo "DIFF $$f v='$$v' (rc $$oc vs $$nc)"; diff /tmp/pl_o.out /tmp/pl_n.out | head -6; fail=1; fi; \
	 done; \
	done; \
	if [ $$fail = 0 ]; then echo "PROBE-PLY OK ($$n runs)"; else echo "PROBE-PLY FAILED"; exit 1; fi

# --- ZFX loader equivalence (text format, quiet+verbose) ---

probe_zfxload_oracle: probe_zfxload.c
	gcc $(LD32) -I../include $< $(ZFORIG)/libCLIO.so $(ZFORIG)/libCLU.so $(ORIGLIBS) $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,--no-as-needed -lm -o $@

probe_zfxload_new: probe_zfxload.c ../lib/libCLIO.so
	gcc $(LD32) -I../include $< ../lib/libCLIO.so ../lib/libCLU.so ../lib/libCL.so $(MOCKDIR)/libGL.so.1 $(MOCKDIR)/libGLU.so.1 $(MOCKDIR)/libpng16.so.16 $(MOCKDIR)/libjpeg.so.62 -Wl,-rpath,'$$ORIGIN/../lib' -Wl,--no-as-needed -lm -o $@

probe-zfx: probe_zfxload_oracle probe_zfxload_new
	@fail=0; n=0; \
	for f in $$(ls $(CURDIR)/zfxs/*.zfx | sort); do \
	 for v in "" x; do \
	  n=$$((n+1)); \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_zfxload_oracle "$$f" "$$v" > /tmp/zf_o.out 2>&1; oc=$$?; \
	  LD_LIBRARY_PATH=$(MOCKDIR) setarch linux32 -R ./probe_zfxload_new    "$$f" "$$v" > /tmp/zf_n.out 2>&1; nc=$$?; \
	  if ! diff -q /tmp/zf_o.out /tmp/zf_n.out > /dev/null || [ "$$oc" != "$$nc" ]; then echo "DIFF $$f v='$$v' (rc $$oc vs $$nc)"; diff /tmp/zf_o.out /tmp/zf_n.out | head -6; fail=1; fi; \
	 done; \
	done; \
	if [ $$fail = 0 ]; then echo "PROBE-ZFX OK ($$n runs)"; else echo "PROBE-ZFX FAILED"; exit 1; fi

# --- xg demo source-compatibility check (headers + libCLUT) ---
# No libCLUT binary survives, so behavioural equivalence is impossible;
# this checks every xg demo still COMPILES against our headers.

XG ?= $(HOME)/working/xg

check-xg-sources:
	@fail=0; n=0; \
	for d in $(XG)/demos/*.c; do \
	  n=$$((n+1)); \
	  if ! gcc -m32 -fsyntax-only -Wno-error=incompatible-pointer-types -I$(CURDIR)/../include -I$(XG)/include $$d 2>/tmp/xgerr.txt; then \
	    echo "COMPILE FAIL: $$d"; head -3 /tmp/xgerr.txt; fail=1; \
	  fi; \
	done; \
	if [ $$fail = 0 ]; then echo "CHECK-XG-SOURCES OK ($$n demos)"; else exit 1; fi
