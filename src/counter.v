module counter (
    input  wire       load,
    input  wire [3:0] loadValue,
    input  wire       clk,
    input  wire       rstN,
    input  wire       enable,
    output reg  [3:0] count
);
    always @(posedge clk) begin
        if (!rstN)
            count <= 4'd0;
	else if (load)
	    count <= loadValue;
        else if (enable)
            count <= count + 4'd1;


    end
endmodule
