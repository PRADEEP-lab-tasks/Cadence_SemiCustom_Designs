
//input ports
add mapped point clk clk -type PI PI
add mapped point rst_n rst_n -type PI PI
add mapped point mode[1] mode[1] -type PI PI
add mapped point mode[0] mode[0] -type PI PI
add mapped point serial_in_l serial_in_l -type PI PI
add mapped point serial_in_r serial_in_r -type PI PI
add mapped point parallel_in[7] parallel_in[7] -type PI PI
add mapped point parallel_in[6] parallel_in[6] -type PI PI
add mapped point parallel_in[5] parallel_in[5] -type PI PI
add mapped point parallel_in[4] parallel_in[4] -type PI PI
add mapped point parallel_in[3] parallel_in[3] -type PI PI
add mapped point parallel_in[2] parallel_in[2] -type PI PI
add mapped point parallel_in[1] parallel_in[1] -type PI PI
add mapped point parallel_in[0] parallel_in[0] -type PI PI

//output ports
add mapped point data_out[7] data_out[7] -type PO PO
add mapped point data_out[6] data_out[6] -type PO PO
add mapped point data_out[5] data_out[5] -type PO PO
add mapped point data_out[4] data_out[4] -type PO PO
add mapped point data_out[3] data_out[3] -type PO PO
add mapped point data_out[2] data_out[2] -type PO PO
add mapped point data_out[1] data_out[1] -type PO PO
add mapped point data_out[0] data_out[0] -type PO PO
add mapped point serial_out_l serial_out_l -type PO PO
add mapped point serial_out_r serial_out_r -type PO PO

//inout ports




//Sequential Pins
add mapped point data_out[0]/q data_out_reg[0]/Q -type DFF DFF
add mapped point data_out[1]/q data_out_reg[1]/Q -type DFF DFF
add mapped point data_out[4]/q data_out_reg[4]/Q -type DFF DFF
add mapped point data_out[5]/q data_out_reg[5]/Q -type DFF DFF
add mapped point data_out[6]/q data_out_reg[6]/Q -type DFF DFF
add mapped point data_out[7]/q data_out_reg[7]/Q -type DFF DFF
add mapped point data_out[2]/q data_out_reg[2]/Q -type DFF DFF
add mapped point data_out[3]/q data_out_reg[3]/Q -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
