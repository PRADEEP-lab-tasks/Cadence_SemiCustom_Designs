
//input ports
add mapped point clk clk -type PI PI
add mapped point rst_n rst_n -type PI PI
add mapped point in[15] in[15] -type PI PI
add mapped point in[14] in[14] -type PI PI
add mapped point in[13] in[13] -type PI PI
add mapped point in[12] in[12] -type PI PI
add mapped point in[11] in[11] -type PI PI
add mapped point in[10] in[10] -type PI PI
add mapped point in[9] in[9] -type PI PI
add mapped point in[8] in[8] -type PI PI
add mapped point in[7] in[7] -type PI PI
add mapped point in[6] in[6] -type PI PI
add mapped point in[5] in[5] -type PI PI
add mapped point in[4] in[4] -type PI PI
add mapped point in[3] in[3] -type PI PI
add mapped point in[2] in[2] -type PI PI
add mapped point in[1] in[1] -type PI PI
add mapped point in[0] in[0] -type PI PI

//output ports
add mapped point valid valid -type PO PO
add mapped point index[3] index[3] -type PO PO
add mapped point index[2] index[2] -type PO PO
add mapped point index[1] index[1] -type PO PO
add mapped point index[0] index[0] -type PO PO

//inout ports




//Sequential Pins
add mapped point index[1]/q index_reg[1]/Q -type DFF DFF
add mapped point index[0]/q index_reg[0]/Q -type DFF DFF
add mapped point valid/q valid_reg/Q -type DFF DFF
add mapped point index[2]/q index_reg[2]/Q -type DFF DFF
add mapped point index[3]/q index_reg[3]/Q -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
