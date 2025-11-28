module imem (
        input  wire [31:0]  a,
        output wire [31:0] y
    );

    reg [31:0] rom [0:63];

    initial begin
        $readmemh ("memfile.mem", rom);
    end

    assign y = rom[a[7:2]];
    
endmodule