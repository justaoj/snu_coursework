module Klingon_behavioral(
     input [3:0] bcd,
     output reg [6:0] seg
    );

    always @(bcd)
    begin
        case (bcd) //case statement
            0 : seg = 7'b1111110;
            1 : seg = 7'b1000000;
            2 : seg = 7'b1000001;
            3 : seg = 7'b1001001;
            4 : seg = 7'b0100011;
            5 : seg = 7'b0011101;
            6 : seg = 7'b0100101;
            7 : seg = 7'b0010011;
            8 : seg = 7'b0110110;
            9 : seg = 7'b0110111;
            //switch off 7 segment character when the bcd digit is not a decimal number.
            default : seg = 7'bxxxxxxx; 
        endcase
    end
    
endmodule
