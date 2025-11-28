module tb_mips_top;

    reg         clk;
    reg         rst;
    wire        we_dm;
    wire [31:0] pc_current;
    wire [31:0] instr;
    wire [31:0] alu_out;
    wire [31:0] wd_dm;
    wire [31:0] rd_dm;
    wire [31:0] DONT_USE;

    wire halted;
    
    integer i;
    
    mips_top DUT (
            .clk            (clk),
            .rst            (rst),

            .ra3            (5'd2),
            .rd3            (DONT_USE),
            
            .halted         (halted)
        );
    
    task tick; 
    begin 
        clk = 1'b0; #5;
        clk = 1'b1; #5;
    end
    endtask

    task reset;
    begin 
        rst = 1'b0; #5;
        rst = 1'b1; #5;
        rst = 1'b0;
    end
    endtask
    
    initial begin
        clk = 1'b0;
        $dumpfile("mips.vcd");
        $dumpvars(0, tb_mips_top);
        reset;
        while(halted != 1'b1) tick;
        $finish;
    end

endmodule