package ic055l;

/*
 * Crystal oscillator and analog pads of IC055L_GPIO3P3V_CDG; supply pins are left to the pad ring flow.
 * POSCX: oscillator without feedback resistor, POSCXFR: with internal feedback resistor, both
 * 60 x 119.5 um, XC = XIN & E to the core, XOUT = ~(XIN & E) back to the crystal.
 * PANA2I: analog signal at IO voltage in the digital power domain, PANA2: at IO voltage in an analog
 * domain (PVDDANA2/PVSSANA2 ring), PANA2C: at core voltage in an analog domain. The PAD net is the
 * only signal pin, analog circuits connect to it directly.
 */

//crystal oscillator, clk is the oscillator clock, xout drives the crystal
interface Ic055lOsc_ifc;
    interface Clock clk;
    method Bit#(1) xout;
endinterface

//single analog pad
interface Ic055lAnalog_ifc;
    interface Inout#(Bit#(1)) pad;
endinterface

import "BVI" POSCX =
module poscx#(Bit#(1) xin, Bool en)(Ic055lOsc_ifc);
    default_clock ctrl_clk();
    default_reset rst();

    port XIN = xin;
    port E   = en;
    output_clock clk(XC);
    method XOUT xout clocked_by(no_clock) reset_by(no_reset);

    path(XIN, XOUT);
    path(E, XOUT);
    schedule xout CF xout;
endmodule

import "BVI" POSCXFR =
module poscxfr#(Bit#(1) xin, Bool en)(Ic055lOsc_ifc);
    default_clock ctrl_clk();
    default_reset rst();

    port XIN = xin;
    port E   = en;
    output_clock clk(XC);
    method XOUT xout clocked_by(no_clock) reset_by(no_reset);

    path(XIN, XOUT);
    path(E, XOUT);
    schedule xout CF xout;
endmodule

import "BVI" PANA2I =
module pana2i(Ic055lAnalog_ifc);
    default_clock no_clock;
    default_reset no_reset;

    ifc_inout pad(PAD);
endmodule

import "BVI" PANA2 =
module pana2(Ic055lAnalog_ifc);
    default_clock no_clock;
    default_reset no_reset;

    ifc_inout pad(PAD);
endmodule

import "BVI" PANA2C =
module pana2c(Ic055lAnalog_ifc);
    default_clock no_clock;
    default_reset no_reset;

    ifc_inout pad(PAD);
endmodule

endpackage
