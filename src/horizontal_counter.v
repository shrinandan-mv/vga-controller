`timescale 1ns / 1ps

module horizontal_counter (
	input clk_25MHz,
	input rst,
	output reg v_ctr_en,
	output reg [9:0] h_ctr
);

	always @(posedge clk_25MHz) begin 
		if(rst) begin
			h_ctr <= 0;
			v_ctr_en <= 0;
		end else begin
			if (h_ctr < 799) begin
				h_ctr <= h_ctr + 1;
				v_ctr_en <= 0;
			end 
			else begin
				h_ctr <= 0;
				v_ctr_en <= 1;	
			end
		end
	end

endmodule 