PROJECT_NAME      := CaptureReplay
MAIN_MODULE       := CaptureReplay
TOP_MODULE        := mkCaptureReplay
TESTBENCH_MODULE  := mkTbCaptureReplay
TESTBENCH_FILE    := $(CURDIR)/test/TbCaptureReplay.bsv
IGNORE_MODULES    := $(TESTBENCH_MODULE)
TEST_DIR          := $(CURDIR)/test
RUN_TEST          := TbCaptureReplay

BSV_TOOLS ?= $(abspath ../dep/BSVTools)
BLUETECH  ?= $(or $(wildcard $(abspath ../dep/bluetech)),$(abspath ../../..))
TECH      ?= xilinx/series7
SIM_TYPE  := VERILOG
BUILDDIR  ?= build/$(TECH)

PART   ?= xc7a200tfbg484-2
SCRIPT ?= $(CURDIR)/src/fpga/script/synth.tcl

include $(BLUETECH)/BlueTech.mk

EXTRA_FLAGS += -vsearch +:$(TECH_ROOT)/common/rtl

$(shell mkdir -p $(BUILDDIR))
include $(BSV_TOOLS)/scripts/rules.mk

.DEFAULT_GOAL := compile_top

include src/asic/rules.mk
