
//input ports
add mapped point clk clk -type PI PI
add mapped point rst_n rst_n -type PI PI
add mapped point start start -type PI PI
add mapped point dividend[15] dividend[15] -type PI PI
add mapped point dividend[14] dividend[14] -type PI PI
add mapped point dividend[13] dividend[13] -type PI PI
add mapped point dividend[12] dividend[12] -type PI PI
add mapped point dividend[11] dividend[11] -type PI PI
add mapped point dividend[10] dividend[10] -type PI PI
add mapped point dividend[9] dividend[9] -type PI PI
add mapped point dividend[8] dividend[8] -type PI PI
add mapped point dividend[7] dividend[7] -type PI PI
add mapped point dividend[6] dividend[6] -type PI PI
add mapped point dividend[5] dividend[5] -type PI PI
add mapped point dividend[4] dividend[4] -type PI PI
add mapped point dividend[3] dividend[3] -type PI PI
add mapped point dividend[2] dividend[2] -type PI PI
add mapped point dividend[1] dividend[1] -type PI PI
add mapped point dividend[0] dividend[0] -type PI PI
add mapped point divisor[15] divisor[15] -type PI PI
add mapped point divisor[14] divisor[14] -type PI PI
add mapped point divisor[13] divisor[13] -type PI PI
add mapped point divisor[12] divisor[12] -type PI PI
add mapped point divisor[11] divisor[11] -type PI PI
add mapped point divisor[10] divisor[10] -type PI PI
add mapped point divisor[9] divisor[9] -type PI PI
add mapped point divisor[8] divisor[8] -type PI PI
add mapped point divisor[7] divisor[7] -type PI PI
add mapped point divisor[6] divisor[6] -type PI PI
add mapped point divisor[5] divisor[5] -type PI PI
add mapped point divisor[4] divisor[4] -type PI PI
add mapped point divisor[3] divisor[3] -type PI PI
add mapped point divisor[2] divisor[2] -type PI PI
add mapped point divisor[1] divisor[1] -type PI PI
add mapped point divisor[0] divisor[0] -type PI PI

//output ports
add mapped point busy busy -type PO PO
add mapped point done done -type PO PO
add mapped point div_by_zero div_by_zero -type PO PO
add mapped point quotient[15] quotient[15] -type PO PO
add mapped point quotient[14] quotient[14] -type PO PO
add mapped point quotient[13] quotient[13] -type PO PO
add mapped point quotient[12] quotient[12] -type PO PO
add mapped point quotient[11] quotient[11] -type PO PO
add mapped point quotient[10] quotient[10] -type PO PO
add mapped point quotient[9] quotient[9] -type PO PO
add mapped point quotient[8] quotient[8] -type PO PO
add mapped point quotient[7] quotient[7] -type PO PO
add mapped point quotient[6] quotient[6] -type PO PO
add mapped point quotient[5] quotient[5] -type PO PO
add mapped point quotient[4] quotient[4] -type PO PO
add mapped point quotient[3] quotient[3] -type PO PO
add mapped point quotient[2] quotient[2] -type PO PO
add mapped point quotient[1] quotient[1] -type PO PO
add mapped point quotient[0] quotient[0] -type PO PO
add mapped point remainder[15] remainder[15] -type PO PO
add mapped point remainder[14] remainder[14] -type PO PO
add mapped point remainder[13] remainder[13] -type PO PO
add mapped point remainder[12] remainder[12] -type PO PO
add mapped point remainder[11] remainder[11] -type PO PO
add mapped point remainder[10] remainder[10] -type PO PO
add mapped point remainder[9] remainder[9] -type PO PO
add mapped point remainder[8] remainder[8] -type PO PO
add mapped point remainder[7] remainder[7] -type PO PO
add mapped point remainder[6] remainder[6] -type PO PO
add mapped point remainder[5] remainder[5] -type PO PO
add mapped point remainder[4] remainder[4] -type PO PO
add mapped point remainder[3] remainder[3] -type PO PO
add mapped point remainder[2] remainder[2] -type PO PO
add mapped point remainder[1] remainder[1] -type PO PO
add mapped point remainder[0] remainder[0] -type PO PO

//inout ports




//Sequential Pins
add mapped point D[0]/q D_reg[0]/Q -type DFF DFF
add mapped point D[1]/q D_reg[1]/Q -type DFF DFF
add mapped point D[2]/q D_reg[2]/Q -type DFF DFF
add mapped point D[3]/q D_reg[3]/Q -type DFF DFF
add mapped point D[4]/q D_reg[4]/Q -type DFF DFF
add mapped point D[5]/q D_reg[5]/Q -type DFF DFF
add mapped point D[6]/q D_reg[6]/Q -type DFF DFF
add mapped point D[7]/q D_reg[7]/Q -type DFF DFF
add mapped point D[8]/q D_reg[8]/Q -type DFF DFF
add mapped point D[9]/q D_reg[9]/Q -type DFF DFF
add mapped point D[10]/q D_reg[10]/Q -type DFF DFF
add mapped point D[11]/q D_reg[11]/Q -type DFF DFF
add mapped point D[12]/q D_reg[12]/Q -type DFF DFF
add mapped point D[13]/q D_reg[13]/Q -type DFF DFF
add mapped point D[14]/q D_reg[14]/Q -type DFF DFF
add mapped point D[15]/q D_reg[15]/Q -type DFF DFF
add mapped point Q[0]/q Q_reg[0]/Q -type DFF DFF
add mapped point Q[1]/q Q_reg[1]/Q -type DFF DFF
add mapped point Q[2]/q Q_reg[2]/Q -type DFF DFF
add mapped point Q[3]/q Q_reg[3]/Q -type DFF DFF
add mapped point Q[4]/q Q_reg[4]/Q -type DFF DFF
add mapped point Q[5]/q Q_reg[5]/Q -type DFF DFF
add mapped point Q[6]/q Q_reg[6]/Q -type DFF DFF
add mapped point Q[7]/q Q_reg[7]/Q -type DFF DFF
add mapped point Q[8]/q Q_reg[8]/Q -type DFF DFF
add mapped point Q[9]/q Q_reg[9]/Q -type DFF DFF
add mapped point Q[10]/q Q_reg[10]/Q -type DFF DFF
add mapped point Q[11]/q Q_reg[11]/Q -type DFF DFF
add mapped point Q[12]/q Q_reg[12]/Q -type DFF DFF
add mapped point Q[13]/q Q_reg[13]/Q -type DFF DFF
add mapped point Q[14]/q Q_reg[14]/Q -type DFF DFF
add mapped point Q[15]/q Q_reg[15]/Q -type DFF DFF
add mapped point R[1]/q R_reg[1]/Q -type DFF DFF
add mapped point R[8]/q R_reg[8]/Q -type DFF DFF
add mapped point R[16]/q R_reg[16]/Q -type DFF DFF
add mapped point cnt[0]/q cnt_reg[0]/Q -type DFF DFF
add mapped point cnt[1]/q cnt_reg[1]/Q -type DFF DFF
add mapped point cnt[2]/q cnt_reg[2]/Q -type DFF DFF
add mapped point cnt[3]/q cnt_reg[3]/Q -type DFF DFF
add mapped point cnt[4]/q cnt_reg[4]/Q -type DFF DFF
add mapped point cnt[5]/q cnt_reg[5]/Q -type DFF DFF
add mapped point cnt[6]/q cnt_reg[6]/Q -type DFF DFF
add mapped point cnt[7]/q cnt_reg[7]/Q -type DFF DFF
add mapped point cnt[8]/q cnt_reg[8]/Q -type DFF DFF
add mapped point cnt[9]/q cnt_reg[9]/Q -type DFF DFF
add mapped point cnt[10]/q cnt_reg[10]/Q -type DFF DFF
add mapped point cnt[11]/q cnt_reg[11]/Q -type DFF DFF
add mapped point cnt[12]/q cnt_reg[12]/Q -type DFF DFF
add mapped point cnt[13]/q cnt_reg[13]/Q -type DFF DFF
add mapped point cnt[14]/q cnt_reg[14]/Q -type DFF DFF
add mapped point cnt[15]/q cnt_reg[15]/Q -type DFF DFF
add mapped point quotient[0]/q quotient_reg[0]/Q -type DFF DFF
add mapped point quotient[1]/q quotient_reg[1]/Q -type DFF DFF
add mapped point quotient[2]/q quotient_reg[2]/Q -type DFF DFF
add mapped point quotient[3]/q quotient_reg[3]/Q -type DFF DFF
add mapped point quotient[4]/q quotient_reg[4]/Q -type DFF DFF
add mapped point quotient[5]/q quotient_reg[5]/Q -type DFF DFF
add mapped point quotient[6]/q quotient_reg[6]/Q -type DFF DFF
add mapped point quotient[7]/q quotient_reg[7]/Q -type DFF DFF
add mapped point quotient[8]/q quotient_reg[8]/Q -type DFF DFF
add mapped point quotient[9]/q quotient_reg[9]/Q -type DFF DFF
add mapped point quotient[10]/q quotient_reg[10]/Q -type DFF DFF
add mapped point quotient[11]/q quotient_reg[11]/Q -type DFF DFF
add mapped point quotient[12]/q quotient_reg[12]/Q -type DFF DFF
add mapped point quotient[13]/q quotient_reg[13]/Q -type DFF DFF
add mapped point quotient[14]/q quotient_reg[14]/Q -type DFF DFF
add mapped point quotient[15]/q quotient_reg[15]/Q -type DFF DFF
add mapped point remainder[0]/q remainder_reg[0]/Q -type DFF DFF
add mapped point remainder[1]/q remainder_reg[1]/Q -type DFF DFF
add mapped point remainder[2]/q remainder_reg[2]/Q -type DFF DFF
add mapped point remainder[3]/q remainder_reg[3]/Q -type DFF DFF
add mapped point remainder[4]/q remainder_reg[4]/Q -type DFF DFF
add mapped point remainder[5]/q remainder_reg[5]/Q -type DFF DFF
add mapped point remainder[6]/q remainder_reg[6]/Q -type DFF DFF
add mapped point remainder[7]/q remainder_reg[7]/Q -type DFF DFF
add mapped point remainder[8]/q remainder_reg[8]/Q -type DFF DFF
add mapped point remainder[9]/q remainder_reg[9]/Q -type DFF DFF
add mapped point remainder[10]/q remainder_reg[10]/Q -type DFF DFF
add mapped point remainder[11]/q remainder_reg[11]/Q -type DFF DFF
add mapped point remainder[12]/q remainder_reg[12]/Q -type DFF DFF
add mapped point remainder[13]/q remainder_reg[13]/Q -type DFF DFF
add mapped point remainder[14]/q remainder_reg[14]/Q -type DFF DFF
add mapped point remainder[15]/q remainder_reg[15]/Q -type DFF DFF
add mapped point state[0]/q state_reg[0]/Q -type DFF DFF
add mapped point state[1]/q state_reg[1]/Q -type DFF DFF
add mapped point R[0]/q R_reg[0]/Q -type DFF DFF
add mapped point R[2]/q R_reg[2]/Q -type DFF DFF
add mapped point R[3]/q R_reg[3]/Q -type DFF DFF
add mapped point R[4]/q R_reg[4]/Q -type DFF DFF
add mapped point R[5]/q R_reg[5]/Q -type DFF DFF
add mapped point R[6]/q R_reg[6]/Q -type DFF DFF
add mapped point R[7]/q R_reg[7]/Q -type DFF DFF
add mapped point R[9]/q R_reg[9]/Q -type DFF DFF
add mapped point R[10]/q R_reg[10]/Q -type DFF DFF
add mapped point R[11]/q R_reg[11]/Q -type DFF DFF
add mapped point R[12]/q R_reg[12]/Q -type DFF DFF
add mapped point R[13]/q R_reg[13]/Q -type DFF DFF
add mapped point R[14]/q R_reg[14]/Q -type DFF DFF
add mapped point R[15]/q R_reg[15]/Q -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
