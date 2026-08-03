`timescale 1ns/1ps

module atm_simulation_tb;

reg clk;
reg reset;
reg authenticate;
reg [3:0] pin;
reg deposit;
reg withdraw;
reg [15:0] amount;

wire authenticated;
wire [15:0] balance;
wire insufficient_funds;
wire invalid_pin;

atm_simulation DUT(
    clk,
    reset,
    authenticate,
    pin,
    deposit,
    withdraw,
    amount,
    authenticated,
    balance,
    insufficient_funds,
    invalid_pin
);

always #5 clk = ~clk;

initial
begin

$dumpfile("simulation/atm_simulation.vcd");
$dumpvars(0,atm_simulation_tb);

clk=0;
reset=1;
authenticate=0;
deposit=0;
withdraw=0;
amount=0;
pin=0;

#10 reset=0;

// Correct PIN
authenticate=1;
pin=4'b1010;
#10 authenticate=0;

// Deposit 500
deposit=1;
amount=500;
#10 deposit=0;

// Withdraw 300
withdraw=1;
amount=300;
#10 withdraw=0;

// Withdraw 2000 (Insufficient)
withdraw=1;
amount=2000;
#10 withdraw=0;

// Wrong PIN
authenticate=1;
pin=4'b0011;
#10 authenticate=0;

#20;

$finish;

end

endmodule
