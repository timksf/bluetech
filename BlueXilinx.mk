# kept for projects that include bluexlnx directly, selects the Xilinx 7 series technology
TECH ?= xilinx/series7
ifneq ($(firstword $(subst /, ,$(TECH))),xilinx)
$(warning BlueXilinx.mk included with TECH=$(TECH), the Xilinx primitives are not on the search path)
endif
include $(abspath $(dir $(lastword $(MAKEFILE_LIST))))/BlueTech.mk
