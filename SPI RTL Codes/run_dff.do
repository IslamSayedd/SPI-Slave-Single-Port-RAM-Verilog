vlib work
vlog spi_wrapper.v master_interface.v
vsim -voptargs=+acc work.master_interface
add wave *

add wave -position insertpoint  \
sim:/master_interface/dut/SPI/count_down
add wave -position insertpoint  \
sim:/master_interface/dut/RAM/wr_address \
sim:/master_interface/dut/RAM/rd_address \


add wave -position insertpoint  \
sim:/master_interface/dut/SPI/tx_valid \
sim:/master_interface/dut/SPI/tx_data \
sim:/master_interface/dut/SPI/rx_valid \
sim:/master_interface/dut/SPI/rx_data \
sim:/master_interface/dut/SPI/cs \
sim:/master_interface/dut/SPI/ns \


add wave -position insertpoint  \
sim:/master_interface/dut/RAM/mem

run -all
#quit -sim