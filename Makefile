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

srclist_core = \
	c74hc00.vhd \
	c74hc02.vhd \
	c74hc04.vhd \
	c74hc05.vhd \
	c74hc10.vhd \
	c74hc21.vhd \
	c74hc32.vhd \
	c74hc373.vhd \
	c74hc86.vhd

sources_dep = $(addprefix src/core/,$(srclist_core))
sources_test = $(addprefix test/core/test_,$(srclist_core))

sources = \
	$(sources_dep) \
	$(sources_test)

srclist_test = $(addprefix test_,$(srclist_core))
units = $(srclist_test:.vhd=)

objects_dep = $(srclist_core:.vhd=.o)
objects_test = $(srclist_test:.vhd=.o)
e_objects = $(addprefix e~,$(objects_test))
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
