`timescale 1ns / 1ps

module vga_top_tb;

	reg clk_tb;
	reg rst_tb;
	wire hdmi_clk_n_tb;
	wire hdmi_clk_p_tb;
	wire [2:0] hdmi_tx_n_tb;
	wire [2:0] hdmi_tx_p_tb;

	vga_top dut(
		.clk (clk_tb),
		.rst (rst_tb),
		.hdmi_clk_n (hdmi_clk_n_tb),
		.hdmi_clk_p (hdmi_clk_p_tb),
		.hdmi_tx_n (hdmi_tx_n_tb),
		.hdmi_tx_p (hdmi_tx_p_tb)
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
