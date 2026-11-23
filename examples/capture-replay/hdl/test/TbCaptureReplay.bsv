package TbCaptureReplay;

import Clocks :: *;
import Connectable :: *;
import StmtFSM :: *;
import TriState :: *;
import Vector :: *;

import CaptureReplay :: *;
import ClockWires :: *;

function Bit#(8) sample(UInt#(10) index);
    Bit#(8) data = truncate(pack(index * 29 + 93));
    return index < 256 ? data : ~data;
endfunction

(* synthesize *)
module mkTbCaptureReplay(Empty);
    Reg#(Bit#(1))  rg_request    <- mkReg(0);
    Reg#(Bit#(1))  rg_replay     <- mkReg(0);
    Reg#(Bool)     rg_host_drive <- mkReg(False);
    Reg#(UInt#(10)) rg_index     <- mkReg(0);
    Reg#(UInt#(10)) rg_offset    <- mkReg(0);

    Clock clk <- exposeCurrentClock;
    let i_clk_value      <- clock_value(clk);
    let i_reset_asserted <- isResetAssertedDirect;
    let i_reset_value    <- mkPinValue(clk, pack(!i_reset_asserted));
    let i_request_value  <- mkPinValue(clk, rg_request);
    let i_replay_value   <- mkPinValue(clk, rg_replay);

    CaptureReplay_ifc i_dut <- mkCaptureReplay(i_clk_value, i_reset_value,
        i_request_value, i_replay_value);
    let i_host_enable <- mkPinValue(clk, pack(rg_host_drive));
    Vector#(8, Bit#(1)) host_data = unpack(sample(rg_index + rg_offset));
    Vector#(8, Bit#(1)) bus_data = newVector;
    for(Integer bit_index = 0; bit_index < 8; bit_index = bit_index + 1) begin
        let i_host_data <- mkPinValue(clk, host_data[bit_index]);
        TriState#(Bit#(1)) i_host <- mkTriState(unpack(i_host_enable._read), i_host_data,
            clocked_by noClock, reset_by noReset);
        mkConnection(i_host.io, i_dut.data[bit_index]);
        bus_data[bit_index] = i_host._read;
    end

    function Action check_status(Bit#(1) ready, Bit#(1) valid);
        action
            if(i_dut.ready != ready || i_dut.valid != valid) begin
                $display("ERROR: ready/valid got %b/%b, expected %b/%b",
                         i_dut.ready, i_dut.valid, ready, valid);
                $finish(1);
            end
        endaction
    endfunction

    function Stmt capture_frame(UInt#(10) size);
        return seq
            action
                rg_index      <= 0;
                rg_request    <= 1;
                rg_replay     <= 0;
                rg_host_drive <= True;
            endaction
            while(rg_index < size) action
                check_status(1, 0);
                rg_index <= rg_index + 1;
                if(rg_index + 1 == size) begin
                    rg_request    <= 0;
                    rg_host_drive <= False;
                end
            endaction
            if(size == 512)
                check_status(0, 0);
        endseq;
    endfunction

    function Stmt replay_frame(UInt#(10) size);
        return seq
            action
                rg_request <= 1;
                rg_replay  <= 1;
                rg_index   <= 0;
            endaction
            action
                check_status(1, 0);
                rg_request <= 0;
            endaction
            check_status(0, 0);
            while(rg_index < size) action
                check_status(0, 1);
                if(pack(bus_data) != sample(rg_index + rg_offset)) begin
                    $display("ERROR: replay byte %d got %h, expected %h",
                             rg_index, pack(bus_data), sample(rg_index + rg_offset));
                    $finish(1);
                end
                rg_index <= rg_index + 1;
            endaction
            check_status(0, 0);
        endseq;
    endfunction

    mkAutoFSM(seq
        action
            rg_request <= 1;
            rg_replay  <= 1;
        endaction
        action
            check_status(0, 0);
            rg_request <= 0;
        endaction

        capture_frame(256);
        replay_frame(256);
        capture_frame(257);
        replay_frame(257);
        capture_frame(512);
        replay_frame(512);
        rg_offset <= 1;
        capture_frame(1);
        replay_frame(1);
        $display("PASS: 1-, 256-, 257-, and 512-byte frames replayed in order");
    endseq);
endmodule

endpackage
