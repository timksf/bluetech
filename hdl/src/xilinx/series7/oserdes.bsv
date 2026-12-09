package oserdes;

import DefaultValue :: *;

import CellIfc :: *;
import oserdese2 :: *;

//OSERDESE2 in DDR mode, one primitive up to 8 bits, a master and slave pair for 10 and 14,
//where the slave's D3..D8 carry bits 8 and up and shift them into the master
module oserdes#(Clock clk_fast)(Oserdes_ifc#(n));
    Integer w       = valueOf(n);
    Bool    cascade = w == 10 || w == 14;
    if(w != 4 && w != 6 && w != 8 && !cascade)
        errorM("oserdes: OSERDESE2 in DDR mode takes 4, 6, 8, 10 or 14 bits");

    OSERDESE2_Config cfg_master = defaultValue;
    cfg_master.p_DATA_WIDTH     = w;
    OSERDESE2_Config cfg_slave  = cfg_master;
    cfg_slave.p_SERDES_MODE     = "SLAVE";

    Wire#(Bit#(n)) w_word   <- mkDWire(0);
    OSERDESE2_ifc  i_master <- oserdese2(cfg_master, clk_fast);
    OSERDESE2_ifc  i_slave  = ?;
    if(cascade)
        i_slave <- oserdese2(cfg_slave, clk_fast);

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_load;
        Bit#(14) x = 0;
        for(Integer i = 0; i < w; i = i + 1)
            x[i] = w_word[i];
        i_master.d(x[7:0]);
        if(cascade) begin
            i_master.shiftin(i_slave.shiftout);
            i_slave.d({x[13:8], 2'b00});
            i_slave.shiftin(0);
        end
        else i_master.shiftin(0);
    endrule

    method Action write(Bit#(n) d);
        w_word <= d;
    endmethod
    method q = i_master.oq;
endmodule

endpackage
