#
# 74xx series integrated circuits in VHDL
#
# Copyright 2026 Jiri Svoboda
#
# Permission is hereby granted, free of charge, to any person obtaining 
# copy of this software and associated documentation files (the "Software"),
# to deal in the Software without restriction, including without limitation
# the rights to use, copy, modify, merge, publish, distribute, sublicense,
# and/or sell copies of the Software, and to permit persons to whom the
# Software is furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included
# in all copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS
# OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
# THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
# FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
# DEALINGS IN THE SOFTWARE.
#

GHDL = ghdl
GHDL_FLAGS = -g

sources_dep = \
	src/core/c74hc00.vhd \
	src/core/c74hc02.vhd \
	src/core/c74hc04.vhd \
	src/core/c74hc05.vhd \
	src/core/c74hc10.vhd \
	src/core/c74hc21.vhd \
	src/core/c74hc32.vhd \
	src/core/c74hc51.vhd \
	src/core/c74hc86.vhd

sources_test = \
	test/core/test_c74hc00.vhd \
	test/core/test_c74hc02.vhd \
	test/core/test_c74hc04.vhd \
	test/core/test_c74hc05.vhd \
	test/core/test_c74hc10.vhd \
	test/core/test_c74hc21.vhd \
	test/core/test_c74hc32.vhd \
	test/core/test_c74hc51.vhd \
	test/core/test_c74hc86.vhd

sources = \
	$(sources_dep) \
	$(sources_test)

units = \
	test_c74hc00 \
	test_c74hc02 \
	test_c74hc04 \
	test_c74hc05 \
	test_c74hc10 \
	test_c74hc21 \
	test_c74hc32 \
	test_c74hc86

objects_test = $(sources_test:.vhd=.o)
e_objects = $(addprefix e~,$(objects_test))
objects_dep = \
	c74hc00.o \
	c74hc02.o \
	c74hc04.o \
	c74hc05.o \
	c74hc10.o \
	c74hc21.o \
	c74hc32.o \
	c74hc51.o \
	c74hc86.o
objects_test = \
	test_c74hc00.o \
	test_c74hc02.o \
	test_c74hc04.o \
	test_c74hc05.o \
	test_c74hc10.o \
	test_c74hc21.o \
	test_c74hc32.o \
	test_c74hc51.o \
	test_c74hc86.o
objects = \
	$(objects_dep) \
	$(objects_test)
test_results = $(units:=.txt)
test_success = $(test_results:.txt=.suc)

all: $(objects) $(units)

tests: $(test_success)

c%.o: src/core/c%.vhd
	$(GHDL) -a $(GHDL_FLAGS) $<

test_c%.o: test/core/test_c%.vhd
	$(GHDL) -a $(GHDL_FLAGS) $<

test_%.txt: test_%
	-./$< >$@

test_%.suc: test_%.txt
	grep SUCCESS $< >$@ || (rm $@ ; exit 1)

$(units): $(objects)
	$(GHDL) -e $(GHDL_FLAGS) $@

clean:
	rm -f $(objects) $(e_objects) $(units) $(test_results) $(test_success) \
	work-obj93.cf
