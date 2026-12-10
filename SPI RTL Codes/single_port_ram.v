module single_port_ram ( din , clk , rst_n , rx_valid , tx_valid , dout );

parameter mem_depth = 256 ;
parameter addr_size = 8 ;

input clk , rst_n , rx_valid ;
input [9:0] din ;
output reg tx_valid ;
output reg [7:0] dout ;

reg [addr_size-1:0] wr_address , rd_address ;
reg [7:0] mem [mem_depth-1:0] ;

always @ (posedge clk or negedge rst_n) begin
	if (~rst_n) begin
		dout <= 0 ;
        tx_valid <= 0 ;
        wr_address <= 0 ;
        rd_address <= 0 ;
	end
	else begin
	tx_valid <= (rx_valid && din[9] && din[8]) ? 1 : 0 ;	
	
if (rx_valid) begin
	case (din [9:8])

0: wr_address <= din [7:0] ;

1: mem [wr_address] <= din [7:0] ;

2: rd_address <= din[7:0] ;

3: dout <= mem [rd_address] ;
endcase
end
end
end
endmodule