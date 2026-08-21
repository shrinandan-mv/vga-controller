`timescale 1ns / 1ps

module vertical_counter (
	input clk_25MHz,
	input rst,
	input v_ctr_en,
	output reg [9:0] v_ctr
);

	always @(posedge clk_25MHz) begin 
		if(rst) begin
			v_ctr <= 0;
		end else begin
			if (v_ctr < 524 && v_ctr_en == 1) begin
				v_ctr <= v_ctr + 1;
			end 
			else if (v_ctr_en == 1) begin
				v_ctr <= 0;
			end
		end
	end

endmodule 