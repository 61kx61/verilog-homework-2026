module top_tb;
	wire clk;
	reg reset;
	reg inhibit;
	wire cout;
	wire [9:0] q;
	wire led1,led2;

	clk_gen u_clk(clk);
	cd4017 u_cd4017(clk,reset,inhibit,cout,q);

	assign led1=q[0];
	assign led2=q[1];

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0,top_tb);
		reset=1;
		inhibit=0;
		#20 reset=0;
		#260 inhibit=1;
		#120 inhibit=0;
		#220 $finish;
	end
endmodule
