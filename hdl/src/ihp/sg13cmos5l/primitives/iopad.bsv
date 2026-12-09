package iopad;

import CellIfc :: *;

//sg13cmos5l_io pad cells, one pad per instance, drive strength 4, 16 or 30 mA
//the IO and core supply pins are left to the pad ring flow

//tri-state output pad, pad driven with o while oe is True
(* always_enabled *)
interface IOPadTriOut_ifc;
    method Action o(Bit#(1) b);
    method Action oe(Bool en);

    interface Inout#(Bit#(1)) io;
endinterface

import "BVI" sg13cmos5l_IOPadIn =
module iopad_in#(Bit#(1) pad)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port pad = pad;
    method p2c _read;

    path(pad, p2c);
    schedule _read CF _read;
endmodule

import "BVI" sg13cmos5l_IOPadOut4mA =
module iopad_out4ma_raw#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port c2p = d;
    method pad _read clocked_by(no_clock) reset_by(no_reset);

    path(c2p, pad);
    schedule _read CF _read;
endmodule

import "BVI" sg13cmos5l_IOPadTriOut4mA =
module iopad_triout4ma_raw(IOPadTriOut_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    method o(c2p)     enable((*inhigh*) EN_o);
    method oe(c2p_en) enable((*inhigh*) EN_oe);

    ifc_inout io(pad) clocked_by(no_clock) reset_by(no_reset);

    schedule (o, oe) CF (o, oe);
endmodule

import "BVI" sg13cmos5l_IOPadInOut4mA =
module iopad_inout4ma_raw(IOBuf_ifc);
    default_clock clk();
    default_reset rst();

    method o(c2p)     enable((*inhigh*) EN_o);
    method oe(c2p_en) enable((*inhigh*) EN_oe);
    method p2c i;

    ifc_inout io(pad) clocked_by(no_clock) reset_by(no_reset);

    path(c2p, p2c);
    path(c2p_en, p2c);
    schedule (o, oe, i) CF (o, oe, i);
endmodule

import "BVI" sg13cmos5l_IOPadOut16mA =
module iopad_out16ma_raw#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port c2p = d;
    method pad _read clocked_by(no_clock) reset_by(no_reset);

    path(c2p, pad);
    schedule _read CF _read;
endmodule

import "BVI" sg13cmos5l_IOPadTriOut16mA =
module iopad_triout16ma_raw(IOPadTriOut_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    method o(c2p)     enable((*inhigh*) EN_o);
    method oe(c2p_en) enable((*inhigh*) EN_oe);

    ifc_inout io(pad) clocked_by(no_clock) reset_by(no_reset);

    schedule (o, oe) CF (o, oe);
endmodule

import "BVI" sg13cmos5l_IOPadInOut16mA =
module iopad_inout16ma_raw(IOBuf_ifc);
    default_clock clk();
    default_reset rst();

    method o(c2p)     enable((*inhigh*) EN_o);
    method oe(c2p_en) enable((*inhigh*) EN_oe);
    method p2c i;

    ifc_inout io(pad) clocked_by(no_clock) reset_by(no_reset);

    path(c2p, p2c);
    path(c2p_en, p2c);
    schedule (o, oe, i) CF (o, oe, i);
endmodule

import "BVI" sg13cmos5l_IOPadOut30mA =
module iopad_out30ma_raw#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port c2p = d;
    method pad _read clocked_by(no_clock) reset_by(no_reset);

    path(c2p, pad);
    schedule _read CF _read;
endmodule

import "BVI" sg13cmos5l_IOPadTriOut30mA =
module iopad_triout30ma_raw(IOPadTriOut_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    method o(c2p)     enable((*inhigh*) EN_o);
    method oe(c2p_en) enable((*inhigh*) EN_oe);

    ifc_inout io(pad) clocked_by(no_clock) reset_by(no_reset);

    schedule (o, oe) CF (o, oe);
endmodule

import "BVI" sg13cmos5l_IOPadInOut30mA =
module iopad_inout30ma_raw(IOBuf_ifc);
    default_clock clk();
    default_reset rst();

    method o(c2p)     enable((*inhigh*) EN_o);
    method oe(c2p_en) enable((*inhigh*) EN_oe);
    method p2c i;

    ifc_inout io(pad) clocked_by(no_clock) reset_by(no_reset);

    path(c2p, p2c);
    path(c2p_en, p2c);
    schedule (o, oe, i) CF (o, oe, i);
endmodule

module iopad_out#(Integer drive_ma, Bit#(1) d)(ReadOnly#(Bit#(1)));
    ReadOnly#(Bit#(1)) p;
    if(drive_ma == 4) p <- iopad_out4ma_raw(d);
    else if(drive_ma == 16) p <- iopad_out16ma_raw(d);
    else if(drive_ma == 30) p <- iopad_out30ma_raw(d);
    else p = error("iopad_out: drive_ma must be 4, 16 or 30, not " + integerToString(drive_ma));
    return p;
endmodule

module iopad_triout#(Integer drive_ma)(IOPadTriOut_ifc);
    IOPadTriOut_ifc p;
    if(drive_ma == 4) p <- iopad_triout4ma_raw;
    else if(drive_ma == 16) p <- iopad_triout16ma_raw;
    else if(drive_ma == 30) p <- iopad_triout30ma_raw;
    else p = error("iopad_triout: drive_ma must be 4, 16 or 30, not " + integerToString(drive_ma));
    return p;
endmodule

module iopad_inout#(Integer drive_ma)(IOBuf_ifc);
    IOBuf_ifc p;
    if(drive_ma == 4) p <- iopad_inout4ma_raw;
    else if(drive_ma == 16) p <- iopad_inout16ma_raw;
    else if(drive_ma == 30) p <- iopad_inout30ma_raw;
    else p = error("iopad_inout: drive_ma must be 4, 16 or 30, not " + integerToString(drive_ma));
    return p;
endmodule

endpackage
