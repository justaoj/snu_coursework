module Klingon_dataflow(
    input [3:0] bcd,
    output [6:0] seg
);

assign seg = (bcd == 4'b0000) ? 7'b1111110 :
             (bcd == 4'b0001) ? 7'b1000000 :
             (bcd == 4'b0010) ? 7'b1000001 :
             (bcd == 4'b0011) ? 7'b1001001:
             (bcd == 4'b0100) ? 7'b0100011 :
             (bcd == 4'b0101) ? 7'b0011101 :
             (bcd == 4'b0110) ? 7'b0100101 :
             (bcd == 4'b0111) ? 7'b0010011 :
             (bcd == 4'b1000) ? 7'b0110110 :
             (bcd == 4'b1001) ? 7'b0110111: 7'bxxxxxxx;

endmodule
