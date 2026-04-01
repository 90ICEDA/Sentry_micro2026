cpu dut (.clk(clk), .rst(rst));

always @(posedge clk) begin

uarch_taint = (O_uarch_taint(dut)!=0);
if commit then
isa_taint = (O_ISA_taint(dut)!=0);

// phase-1
initial uarch_tainted <= 0;
if (uarch_tainted==0 && uarch_taint) then
uarch_tainted <= 1;
tail <= dut.tail;
endif

// phase-2
if uarch_tainted then
// inst inclusion
drained = (tail==dut.head-1);
// 软件约束
assume (isa_taint==0);
// 硬件约束
assert (!(uarch_taint && drained));
end