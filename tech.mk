# Technology cell library for BSVTools projects.
#
#   TECH := xilinx            # before the include, or make TECH=xilinx
#   include path/to/tech.mk
#
# TECH defaults to generic. Search order: $(TECH) (cells), $(TECH)/native (native primitives),
# generic, common. A cell missing in $(TECH) is taken from generic.
ifndef TECH_MK_INCLUDED
TECH_MK_INCLUDED := 1

TECH ?= generic

TECH_ROOT      := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
TECH_DIR       := $(TECH_ROOT)/$(TECH)
TECH_AVAILABLE := generic $(filter-out generic,$(patsubst $(TECH_ROOT)/%/TechInfo.bsv,%,$(wildcard $(TECH_ROOT)/*/TechInfo.bsv)))

ifeq ($(filter $(TECH),$(TECH_AVAILABLE)),)
$(error Unsupported TECH '$(TECH)', available: $(TECH_AVAILABLE))
endif

ifneq ($(TECH),generic)
EXTRA_BSV_LIBS += $(TECH_DIR) $(wildcard $(TECH_DIR)/native)
endif
EXTRA_BSV_LIBS    += $(TECH_ROOT)/generic $(TECH_ROOT)/common
VERILOGDIR_EXTRAS += $(wildcard $(TECH_DIR)/rtl $(TECH_ROOT)/common/rtl)
EXTRA_FLAGS       += -D TECH_$(shell echo $(TECH) | tr a-z A-Z)

# bsc -u only compares timestamps, so a .bo compiled for another TECH would be reused.
# Remember the TECH per build folder and mark old .bo files as outdated when it changes.
.PHONY: tech_check
directories: tech_check
tech_check:
	@mkdir -p $(BUILDDIR)
	@if [ -f $(BUILDDIR)/.tech ] && [ "$$(cat $(BUILDDIR)/.tech)" != "$(TECH)" ]; then \
		echo "TECH changed from $$(cat $(BUILDDIR)/.tech) to $(TECH), recompiling packages in $(BUILDDIR)"; \
		touch -c -d @0 $(BUILDDIR)/*.bo; \
	fi
	@echo $(TECH) > $(BUILDDIR)/.tech

$(info Adding tech library ($(TECH)) from $(TECH_ROOT))

endif
