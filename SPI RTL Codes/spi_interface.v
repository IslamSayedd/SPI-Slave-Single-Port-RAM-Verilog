module spi_interface ( mosi , miso , ss_n , clk , rst_n , tx_data , tx_valid , rx_data , rx_valid );

parameter idle = 0 ;
parameter chk_cmd = 1 ;
parameter write = 2; 
parameter read_add = 3 ;
parameter read_data = 4 ;


input clk , rst_n , mosi , ss_n , tx_valid ;
input [7:0] tx_data ;
output reg miso , rx_valid ;
output reg [9:0] rx_data ;

(* fsm_encoding = "seq" *)


reg [2:0] cs , ns ;
reg read_data_address ;
reg [3:0] count_down = 10 ;


always @ (posedge clk or negedge rst_n ) begin	
if (~rst_n)begin
	cs <= idle ;
end
else begin
cs <= ns ;
end
end



always @ (cs , mosi , tx_data , tx_valid , ss_n) begin
	case (cs)

idle : 
 		 if (~ss_n)
 		 ns = chk_cmd ;
 		 else begin
 		 	ns = idle ;
 		 end
 		 


chk_cmd : if (ss_n) begin
	ns = idle ;
end
else begin
	if (mosi) begin
		if (read_data_address)
			ns = read_data ;
			else begin
				ns = read_add ;
			end
	end
else begin
	ns = write ;

end
end

write :  if (ss_n)
			ns = idle ;
		else
		  ns = cs;

read_add :  if (ss_n) 
				ns = idle ;
			else begin
				ns = cs ;
			end

read_data : if (ss_n)
				ns = idle ;
			else
			   ns = read_data ;	


default : ns = idle ;

endcase 
end
 

always @ (posedge clk) begin
   if ( cs == write || cs == read_data || cs== read_add )
   	count_down <= count_down -1;

   	case (cs)
   		chk_cmd : count_down <= 10 ;

   		write : 
   			 if ( ss_n == 0 && count_down != 0) begin
   				rx_data [count_down-1] <= mosi ;
   				if (count_down == 1) begin
   				   rx_valid <=1 ;
   				   count_down <= 10 ;
   				   end
   			end


   		read_add :
   			if ( ss_n == 0 && count_down != 0) begin
   				rx_data [count_down-1] <= mosi ;
   					if (count_down == 1) begin
   				   rx_valid <=1 ;
   				   count_down <= 10 ;
   				   read_data_address <= 1 ;
   				   end
   			end


   		read_data :
   			if ( ss_n == 0 && count_down != 0) begin
   				rx_data [count_down-1] <= mosi ;
   				if (tx_valid && count_down < 9) begin
   					miso <= tx_data [count_down -1] ;
   				end
   				if ( count_down == 1 ) begin
   					rx_valid <=1 ;
   				    count_down <= 10 ;
   				    read_data_address <= 0 ;
   				end

   			end

endcase
end


endmodule
