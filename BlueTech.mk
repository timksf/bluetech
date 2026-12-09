# Technology cell library for BSVTools projects.
#
#   TECH := xilinx/series7    # before the include, or make TECH=xilinx/series7
#   include path/to/BlueTech.mk
#
# TECH defaults to generic. Technologies are <vendor>/<family> (xilinx/series7, ihp/sg13g2,
# icsprout/ics55v2) or a single folder. Each level of TECH is searched from the most specific one
# up, each followed by its primitives/ folder, then generic and common:
#   xilinx/series7, xilinx/series7/primitives, xilinx, xilinx/primitives, generic, common
# A cell missing in all TECH levels is taken from generic.
ifndef BLUETECH_MK_INCLUDED
BLUETECH_MK_INCLUDED := 1

TECH ?= generic

TECH_ROOT      := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))/hdl/src
TECH_DIR       := $(TECH_ROOT)/$(TECH)
TECH_VENDOR    := $(firstword $(subst /, ,$(TECH)))
TECH_LEVELS    := $(TECH) $(filter-out $(TECH),$(TECH_VENDOR))
# every folder holding a TechInfo.bsv is a selectable technology
TECH_AVAILABLE := generic $(filter-out generic,$(patsubst $(TECH_ROOT)/%/TechInfo.bsv,%,\
                  $(wildcard $(TECH_ROOT)/*/TechInfo.bsv $(TECH_ROOT)/*/*/TechInfo.bsv)))

ifeq ($(filter $(TECH),$(TECH_AVAILABLE)),)
$(error Unsupported TECH '$(TECH)', available: $(TECH_AVAILABLE))
endif

ifneq ($(TECH),generic)
EXTRA_BSV_LIBS += $(foreach l,$(TECH_LEVELS),$(TECH_ROOT)/$(l) $(wildcard $(TECH_ROOT)/$(l)/primitives))
endif
EXTRA_BSV_LIBS    += $(TECH_ROOT)/generic $(TECH_ROOT)/common
VERILOGDIR_EXTRAS += $(wildcard $(foreach l,$(TECH_LEVELS),$(TECH_ROOT)/$(l)/rtl) $(TECH_ROOT)/common/rtl)
# one define per level, for example TECH_XILINX_SERIES7 and TECH_XILINX
TECH_DEFINES      := $(foreach l,$(TECH_LEVELS),-D TECH_$(shell echo $(subst /,_,$(l)) | tr a-z A-Z))
EXTRA_FLAGS       += $(TECH_DEFINES)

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
