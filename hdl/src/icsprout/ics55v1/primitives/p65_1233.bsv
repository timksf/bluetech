package p65_1233;

/*
 * Crystal oscillator and analog pads of ICsprout_55LLULP1233_IO; supply pins are left to the pad
 * ring flow. P65_1233_PWE: oscillator for ~20 MHz crystals, 130 x 130 um, XC = XIN & E to the core,
 * XOUT = ~(XIN & E) back to the crystal. P65_1233_PAR / PAR_5: analog pad with a 300 / 5 Ohm series
 * resistor between PAD and the core side pin A, 65 x 130 um, 10 mA max.
 * The pad ring further needs P65_1233_VDD1/VSS1 (core), VDD3/VSS3 (pre-driver), VDDIO3/VSSIO3 (3.3 V
 * post-driver), VDD1A/VSS1A (analog), CUT between digital and analog, CORNER and FILLER* cells.
 */

//crystal oscillator, clk is the oscillator clock, xout drives the crystal
interface P65Osc_ifc;
    interface Clock clk;
    method Bit#(1) xout;
endinterface

//analog pad, pad is the bond pad side, a the core side behind the series resistor
interface P65Analog_ifc;
    interface Inout#(Bit#(1)) pad;
    interface Inout#(Bit#(1)) a;
endinterface

import "BVI" P65_1233_PWE =
module p65_pwe#(Bit#(1) xin, Bool en)(P65Osc_ifc);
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

import "BVI" P65_1233_PAR =
module p65_par(P65Analog_ifc);
    default_clock no_clock;
    default_reset no_reset;

    ifc_inout pad(PAD);
    ifc_inout a(A);
endmodule

import "BVI" P65_1233_PAR_5 =
module p65_par_5(P65Analog_ifc);
    default_clock no_clock;
    default_reset no_reset;

    ifc_inout pad(PAD);
    ifc_inout a(A);
endmodule

endpackage
