# selects the Lattice ECP5 technology
TECH ?= lattice/ecp5
ifneq ($(firstword $(subst /, ,$(TECH))),lattice)
$(warning BlueLattice.mk included with TECH=$(TECH), the Lattice primitives are not on the search path)
endif
include $(abspath $(dir $(lastword $(MAKEFILE_LIST))))/BlueTech.mk
