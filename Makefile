# BSVTools project for the tech library itself.
#   make sim                       bluesim testbench (generic cells)
#   make compile_top TECH=xilinx/series7 SIM_TYPE=VERILOG
#   make check TECH=<tech>         elaborate the cell top (and hdl/test/<vendor>_test_top for vendor
#                                  primitives) to Verilog and check ports/hierarchy with yosys
#   make check_all                 check every technology
TOP_MODULE=tech_test_top
TESTBENCH_MODULE=testbench
IGNORE_MODULES=testbench
MAIN_MODULE=tech_test_top
TESTBENCH_FILE=$(CURDIR)/hdl/test/testbench.bsv
SRCDIR=$(CURDIR)/hdl/test
TEST_DIR=$(CURDIR)/hdl/test

# Initialize
-include .bsv_tools
ifndef BSV_TOOLS
$(error BSV_TOOLS is not set (Check .bsv_tools or specify it through the command line))
endif
VIVADO_ADD_PARAMS := ''
CONSTRAINT_FILES := ''
EXTRA_BSV_LIBS:=
EXTRA_LIBRARIES:=
RUN_FLAGS:=

PROJECT_NAME=tech_cells

TECH ?= generic
BUILDDIR ?= build/$(TECH)

EXTRA_FLAGS=-show-schedule -keep-fires -D "BSV_TIMESCALE=1ns/1ps"
CXX_NO_OPT := 1

include $(CURDIR)/BlueTech.mk

$(shell mkdir -p $(BUILDDIR))
include $(BSV_TOOLS)/scripts/rules.mk

YOSYS    ?= yosys
BSC_VLIB ?= $(abspath $(dir $(shell which bsc))/../lib/Verilog)

# vendor cell models bundled with yosys, ASIC technologies use port stubs from hdl/test/cells
# port stubs of ASIC cells, hdl/test/cells/<TECH with / replaced by _>.v and <vendor>.v for cells
# shared by all families of a vendor
TEST_CELLS := $(wildcard $(CURDIR)/hdl/test/cells/$(subst /,_,$(TECH)).v $(if $(filter-out $(TECH),$(TECH_VENDOR)),$(CURDIR)/hdl/test/cells/$(TECH_VENDOR).v))
# looked up by TECH with / replaced by _, then by vendor
YOSYS_LIB_xilinx       := read_verilog -lib +/xilinx/cells_sim.v +/xilinx/cells_xtra.v;
YOSYS_LIB_lattice_ecp5 := read_verilog -lib +/ecp5/cells_sim.v +/ecp5/cells_bb.v;
YOSYS_LIB = $(or $(YOSYS_LIB_$(subst /,_,$(TECH))),$(YOSYS_LIB_$(TECH_VENDOR))) $(foreach c,$(TEST_CELLS),read_verilog -lib $(c);)

# primitives of a vendor are elaborated by hdl/test/<vendor>_test_top.bsv when it exists
VENDOR_TOP := $(if $(wildcard $(TEST_DIR)/$(TECH_VENDOR)_test_top.bsv),$(TECH_VENDOR)_test_top)

.PHONY: check check_top check_all
check:
	$(MAKE) --no-print-directory check_top TECH=$(TECH)
	$(if $(VENDOR_TOP),$(MAKE) --no-print-directory check_top TECH=$(TECH) TOP_MODULE=$(VENDOR_TOP) MAIN_MODULE=$(VENDOR_TOP))
	@echo "PASS: $(TECH) cells elaborate and match their primitive ports"

check_top:
	$(MAKE) --no-print-directory compile_top SIM_TYPE=VERILOG TECH=$(TECH)
	python3 script/prepare_rtl.py $(BUILDDIR)/verilog/$(TOP_MODULE).v $(BUILDDIR)/yosys/$(TOP_MODULE).v
	$(YOSYS) -Q -T -p '$(YOSYS_LIB) read_verilog -DBSV_NO_INITIAL_BLOCKS $(BUILDDIR)/yosys/$(TOP_MODULE).v; hierarchy -check -top $(TOP_MODULE) $(foreach d,$(VERILOGDIR_EXTRAS),-libdir $(d)) -libdir $(BSC_VLIB); check -assert' > $(BUILDDIR)/check_$(TOP_MODULE).log

check_all:
	@set -e; for t in $(TECH_AVAILABLE); do $(MAKE) --no-print-directory check TECH=$$t; done
