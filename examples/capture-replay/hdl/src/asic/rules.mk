LIBRELANE ?= librelane

ASIC_DIR      := $(abspath src/asic)
ASIC_BUILD    := $(abspath $(BUILDDIR))/asic
ASIC_TECHS    := ihp/sg13g2 ihp/sg13cmos5l
ASIC_PDK      := ihp-$(notdir $(TECH))

.PHONY: librelane
ifneq ($(filter $(TECH),$(ASIC_TECHS)),)
librelane: compile_top
	@test -n "$(PDK_ROOT)" && test -d "$(PDK_ROOT)/$(ASIC_PDK)" || \
		{ echo "Set PDK_ROOT to a directory containing $(ASIC_PDK)." >&2; exit 1; }
	python3 "$(BLUETECH)/script/prepare_rtl.py" "$(BUILDDIR)/$(VERILOGDIR)/$(TOP_MODULE).v" "$(ASIC_BUILD)/$(TOP_MODULE).v"
	cp "$(TECH_ROOT)/ihp/rtl/sram_1p_ihp.v" "$(ASIC_BUILD)/"
	cp $(addprefix "$(TECH_ROOT)/common/rtl/",bit_to_clock.v bit_to_reset.v clock_to_bit.v) "$(ASIC_BUILD)/"
	cp "$(ASIC_DIR)/pins.def" "$(ASIC_DIR)/placement.cfg" "$(ASIC_BUILD)/"
	$(LIBRELANE) --manual-pdk --pdk-root "$(abspath $(PDK_ROOT))" --pdk "$(ASIC_PDK)" \
		--flow Classic --to KLayout.Render --design-dir "$(ASIC_BUILD)" \
		--run-tag layout --overwrite "$(ASIC_DIR)/config.json"
else
librelane:
	@echo "Select an ASIC technology with TECH. Available values: $(ASIC_TECHS)" >&2
	@exit 1
endif
