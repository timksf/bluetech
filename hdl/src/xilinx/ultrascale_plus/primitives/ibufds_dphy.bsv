package ibufds_dphy;

import Clocks :: *;

//MIPI D-PHY input of UltraScale+ HP banks (MIPI_DPHY_DCI): the HS receiver and both LP receivers of one pair
//HSRX_DISABLE also switches the differential termination, all LP outputs are asynchronous

//clock lane, the HS receiver output is a clock
interface IBUFDS_DPHYClock_ifc;
    method Bit#(1) lp_p;
    method Bit#(1) lp_n;
    interface Clock clk_o;
endinterface

import "BVI" IBUFDS_DPHY =
module ibufds_dphy_clock#(Clock clk_p, Clock clk_n, Bool hs_disable)(IBUFDS_DPHYClock_ifc);
    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_p(I, (*unused*) clk_p_gate)  = clk_p;
    input_clock clk_n(IB, (*unused*) clk_n_gate) = clk_n;

    port HSRX_DISABLE clocked_by(no_clock) reset_by(no_reset) = hs_disable;
    port LPRX_DISABLE clocked_by(no_clock) reset_by(no_reset) = False;

    output_clock clk_o(HSRX_O);
    method LPRX_O_P lp_p clocked_by(no_clock) reset_by(no_reset);
    method LPRX_O_N lp_n clocked_by(no_clock) reset_by(no_reset);

    same_family(clk_p, clk_o);
    schedule (lp_p, lp_n) CF (lp_p, lp_n);
endmodule

//data lane, hs is in the current clock
interface IBUFDS_DPHY_ifc;
    method Bit#(1) hs;
    method Bit#(1) lp_p;
    method Bit#(1) lp_n;
endinterface

import "BVI" IBUFDS_DPHY =
module ibufds_dphy#(Bit#(1) p, Bit#(1) n, Bool hs_disable)(IBUFDS_DPHY_ifc);
    default_clock clk();
    default_reset no_reset;

    port I  = p;
    port IB = n;
    port HSRX_DISABLE clocked_by(no_clock) reset_by(no_reset) = hs_disable;
    port LPRX_DISABLE clocked_by(no_clock) reset_by(no_reset) = False;

    method HSRX_O   hs;
    method LPRX_O_P lp_p clocked_by(no_clock) reset_by(no_reset);
    method LPRX_O_N lp_n clocked_by(no_clock) reset_by(no_reset);

    path(I, HSRX_O);
    path(IB, HSRX_O);
    schedule (hs, lp_p, lp_n) CF (hs, lp_p, lp_n);
endmodule

endpackage
