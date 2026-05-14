`timescale 1ns / 1ps 

module tb_DKR4501; 
    reg [3:0] R, S; 
    reg       CI; 
    reg [1:0] I; 
    wire [3:0] Y, Y_norm; 
    wire       CO, VO, NO, ZO; 

    DKR4501 uut ( 
        .R(R), .S(S), .CI(CI), .I(I), 
        .Y(Y), .Y_norm(Y_norm), 
        .CO(CO), .VO(VO), .NO(NO), .ZO(ZO) 
    ); 

    task show( 
        input [1:0] op_code,  
        input [39:0] op_name 
    ); 

        begin 
            $display("[%b] %-8s  R=%b S=%b CI=%b => Y=%b Y_norm=%b | CO=%b VO=%b NO=%b ZO=%b", 
                op_code, op_name, R, S, CI, Y, Y_norm, CO, VO, NO, ZO); 
        end 

    endtask 

    initial begin 

        $display("===========================================");

        R=4'b1000; S=4'b0011; CI=1'b1; I=2'b00; #10; 

        $display("-- SUB normal (no overflow) --"); 

        show(2'b00, "SUB  "); 

        R=4'b0100; S=4'b1001; CI=1'b0; I=2'b00; #10; 

        $display("-- SUB negative overflow (VO expected=1) --"); 

        show(2'b00, "SUB  "); 

        R=4'b0101; S=4'b0101; CI=1'b1; I=2'b00; #10; 

        $display("-- SUB zero (ZO expected=1) --"); 

        show(2'b00, "SUB  "); 
        
        $display("===========================================");

        R=4'b1101; S=4'b0111; CI=1'b0; I=2'b01; #10; 
        
        $display("-- AND --"); 
        
        show(2'b01, "AND  ");
        
        R=4'b1111; S=4'b0000; CI=1'b0; I=2'b01; #10; 
        
        $display("-- AND result=0 (ZO expected=1) --"); 
        
        show(2'b01, "AND  ");
        
        $display("===========================================");
        
        R=4'b0011; S=4'b0100; CI=1'b1; I=2'b10; #10; 
        
        $display("-- ADD normal --"); 
        
        show(2'b10, "ADD  "); 
        
        R=4'b0110; S=4'b0111; CI=1'b0; I=2'b10; #10; 
        
        $display("-- ADD positive overflow (VO expected=1) --"); 
        
        show(2'b10, "ADD  "); 
        
        R=4'b1111; S=4'b0001; CI=1'b0; I=2'b10; #10; 
        
        $display("-- ADD carry out (CO expected=1) --"); 
        
        show(2'b10, "ADD  "); 
        
        R=4'b0101; S=4'b0110; CI=1'b0; I=2'b10; #10; 
        
        $display("-- ADD normalization check (Y[3]!=Y[2]) --"); 
        
        show(2'b10, "ADD  "); 
        
        $display("===========================================");
        
        R=4'b0101; S=4'b1000; CI=1'b0; I=2'b11; #10; 
        
        $display("-- OR --"); 
        
        show(2'b11, "OR   "); 
        
        R=4'b0000; S=4'b0000; CI=1'b0; I=2'b11; #10; 
        
        $display("-- OR result=0 (ZO expected=1) --"); 
        
        show(2'b11, "OR   "); 
        
        $display("==========================================="); 
        
        $stop; 
    end   

endmodule 
