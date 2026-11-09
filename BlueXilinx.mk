# kept for projects that include bluexlnx directly, selects the xilinx technology
TECH ?= xilinx
ifneq ($(TECH),xilinx)
$(warning BlueXilinx.mk included with TECH=$(TECH), the Xilinx primitives are not on the search path)
endif
include $(abspath $(dir $(lastword $(MAKEFILE_LIST))))/tech.mk
