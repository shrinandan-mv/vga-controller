`timescale 1ns/1ps

module vga_sync (
	input clk,
	input rst,
	output hsync,
	output vsync,
	output video_active,
	output [9:0] px,
	output [9:0] py
);
	
	wire [9:0] h_ctr;
	wire [9:0] v_ctr;
	wire vertical_en;

	horizontal_counter vga_h_ctr(
		.clk_25MHz(clk),
		.rst(rst),
		.v_ctr_en(v_ctr_en),
		.h_ctr(h_ctr)
	);	

	vertical_counter vga_v_ctr(
		.clk_25MHz(clk),
		.rst(rst),
		.v_ctr_en(v_ctr_en),
		.v_ctr(v_ctr)
	);

	assign hsync = (h_ctr < 96) ? 0:1;
	assign vsync = (v_ctr < 2) ? 0:1;
	assign video_active = (h_ctr > 143 && h_ctr < 784 && v_ctr > 34 && v_ctr < 515) ? 1:0;

endmodule 