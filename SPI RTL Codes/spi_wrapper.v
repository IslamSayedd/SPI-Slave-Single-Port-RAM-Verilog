module spi_wrapper (clk , rst_n , mosi , miso , ss_n);
input clk , rst_n , mosi , ss_n ;
output miso ;

wire rx_valid, tx_valid;
wire [9:0] rx_data;
wire [7:0] tx_data;

spi_interface SPI ( mosi , miso , ss_n ,clk , rst_n , tx_data , tx_valid , rx_data ,rx_valid );

single_port_ram RAM ( rx_data ,clk , rst_n , rx_valid , tx_valid , tx_data );


endmodule