module dump; initial begin $dumpfile("waveform.vcd"); $dumpvars(0, tb_controller); end endmodule
