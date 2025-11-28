wire [15:0] control_signals;
wire halt, branch, jump, reg_dst, we_reg, alu_src, we_dm, dm2reg, enable_write_return_addr, enable_register_jump;
wire [3:0] alu_ctrl;
assign { halt, branch, jump, reg_dst, we_reg, alu_src, we_dm, dm2reg, alu_ctrl, enable_write_return_addr, enable_register_jump } = control_signals[13:0];