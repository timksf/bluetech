package CaptureReplay;

import Clocks :: *;
import Vector :: *;

import ClockWires :: *;
import TechCells :: *;

typedef enum { Capture, ReadFirst, Replay } Phase deriving(Bits, Eq, FShow);

interface CaptureReplay_ifc;
    interface Vector#(8, Inout#(Bit#(1))) data;

    (* always_ready, result = "ready" *)
    method Bit#(1) ready;
    (* always_ready, result = "valid" *)
    method Bit#(1) valid;
endinterface

(* synthesize, no_default_clock, no_default_reset *)
module mkCaptureReplay#(Bit#(1) clk, Bit#(1) reset_n, Bit#(1) request, Bit#(1) replay)(CaptureReplay_ifc);
    let i_clk   <- in_buf(clk, clocked_by noClock, reset_by noReset);
    let i_reset <- in_buf(reset_n, clocked_by noClock, reset_by noReset);

    ClockOut_ifc  i_core_clk <- mkClockFromBit(i_clk);
    ResetWire_ifc i_core_rst <- reset_wire(i_reset, clocked_by noClock, reset_by noReset);

    CaptureReplay_ifc i_core <- mkCaptureReplayCore(request, replay,
        clocked_by i_core_clk.clk_o, reset_by i_core_rst.rst);

    let i_pad_ready <- mkPinValue(i_core_clk.clk_o, i_core.ready);
    let i_pad_valid <- mkPinValue(i_core_clk.clk_o, i_core.valid);

    interface data = i_core.data;
    method ready = i_pad_ready;
    method valid = i_pad_valid;
endmodule

/*
 * A host writes one frame across two single-port SRAM banks, then releases the
 * data bus and requests replay. The banks stream the frame back in capture order.
 */
module mkCaptureReplayCore#(Bit#(1) request, Bit#(1) replay)(CaptureReplay_ifc);
    BRAM_PORT#(Bit#(8), Bit#(8)) i_ram_low  <- sram_1p;
    BRAM_PORT#(Bit#(8), Bit#(8)) i_ram_high <- sram_1p;
    Vector#(8, IOBuf_ifc) i_pads <- replicateM(io_buf);

    let i_request <- in_buf(request);
    let i_replay  <- in_buf(replay);

    Reg#(Phase)     rg_phase <- mkReg(Capture);
    Reg#(UInt#(10)) rg_count <- mkReg(0);
    Reg#(UInt#(10)) rg_index <- mkReg(0);

    Bool driving = rg_phase == Replay;
    Bool can_accept = rg_phase == Capture && (i_replay == 1 ? rg_count != 0 : rg_count < 512);

    let i_ready <- out_buf(pack(can_accept));
    let i_valid <- out_buf(pack(driving));

    function Bit#(1) get_input(IOBuf_ifc pad) = pad.i;
    Vector#(8, Bit#(1)) bus_input = map(get_input, i_pads);

    function Action access_ram(Bool write, UInt#(10) index, Bit#(8) data);
        action
            Bit#(8) addr = truncate(pack(index));
            if(index < 256)
                i_ram_low.put(write, addr, data);
            else
                i_ram_high.put(write, addr, data);
        endaction
    endfunction

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_drive_pads;
        Bit#(8) data_out = rg_index < 256 ? i_ram_low.read : i_ram_high.read;
        for(Integer bit_index = 0; bit_index < 8; bit_index = bit_index + 1) begin
            i_pads[bit_index].o(data_out[bit_index]);
            i_pads[bit_index].oe(driving);
        end
    endrule

    rule r_capture (can_accept && i_request == 1 && i_replay == 0);
        access_ram(True, rg_count, pack(bus_input));
        rg_count <= rg_count + 1;
    endrule

    rule r_start (can_accept && i_request == 1 && i_replay == 1);
        rg_phase <= ReadFirst;
    endrule

    rule r_read_first (rg_phase == ReadFirst);
        access_ram(False, 0, 0);
        rg_index <= 0;
        rg_phase <= Replay;
    endrule

    rule r_replay (rg_phase == Replay);
        UInt#(10) next_index = rg_index + 1;
        if(next_index == rg_count) begin
            rg_count <= 0;
            rg_phase <= Capture;
        end
        else begin
            access_ram(False, next_index, 0);
            rg_index <= next_index;
        end
    endrule

    function Inout#(Bit#(1)) get_pad(IOBuf_ifc pad) = pad.io;
    Vector#(8, Inout#(Bit#(1))) data_pads = map(get_pad, i_pads);

    interface data = data_pads;
    method ready = i_ready;
    method valid = i_valid;
endmodule

endpackage
