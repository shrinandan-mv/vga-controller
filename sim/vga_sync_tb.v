`timescale 1ns / 1ps

module vga_sync_tb;

	reg clk_tb;
	reg rst_tb;
	wire hsync_tb;
	wire vsync_tb;
	wire video_active_tb;
	wire [9:0] px_tb;
	wire [9:0] py_tb;

	vga_sync dut(
		.clk (clk_tb),
		.rst (rst_tb),
		.hsync (hsync_tb),
		.vsync (vsync_tb),
		.video_active (video_active_tb),
		.px (px_tb),
		.py (py_tb)
	);

	always #5 clk_tb <= ~clk_tb;

	initial begin
		clk_tb <= 0;
		rst_tb <= 1;

		@(posedge clk_tb);
		@(posedge clk_tb);

		rst_tb <= 0;
		#4300000;
		$stop;
	end

endmodule
