module master_interface ();
reg clk , rst_n , mosi , ss_n ;
wire miso ;

reg [7:0] expected_write_address , expected_output_address , expected_input ;

spi_wrapper dut (clk , rst_n , mosi , miso , ss_n);

initial begin
	clk = 0 ;
	forever
	#10 clk = ~clk ;
end

initial begin
	$readmemh ("data.dat" , dut.RAM.mem);
rst_n = 0 ;
ss_n = 1 ;
#50 ;



rst_n = 1 ;
ss_n = 0 ;
@(negedge clk ) ;
mosi = 0 ;
@(negedge clk ) ;
mosi = 0 ;
@(negedge clk ) ;
mosi = 0 ;
@(negedge clk ) ;
repeat (9) begin
	mosi = $random;
	expected_write_address = {expected_write_address[6:0] , mosi};
	@(negedge clk ) ;
end


ss_n = 1 ;
#30;

//testing the write operation in the address above

ss_n = 0 ;
@(negedge clk ) ;
mosi = 0 ;
@(negedge clk ) ;
mosi = 0 ;
@(negedge clk ) ;
mosi = 1 ;
@(negedge clk ) ;

repeat (9) begin
	mosi = $random;
	expected_input = {expected_input[6:0] , mosi};
	@(negedge clk ) ;
end

ss_n = 1 ;
#30;

// test the read operation 
//start with testing the read address data

ss_n = 0 ;
@(negedge clk ) ;
mosi = 1 ;
@(negedge clk ) ;
mosi = 1 ;
@(negedge clk ) ;
mosi = 0 ;
@(negedge clk ) ;

repeat (9) begin
	mosi = $random;
	expected_output_address = { expected_output_address[6:0] , mosi };
	@(negedge clk ) ;
end


ss_n = 1 ;
#30;

//testing the read operation to read the data from the above address



ss_n = 0 ;
@(negedge clk ) ;
mosi = 1 ;
@(negedge clk ) ;
mosi = 1 ;
@(negedge clk ) ;
mosi = 1 ;
@(negedge clk ) ;

repeat (9) begin
	mosi = $random;
	@(negedge clk ) ;
end
$stop;
end

endmodule