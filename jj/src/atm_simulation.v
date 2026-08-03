module atm_simulation(
    input clk,
    input reset,
    input authenticate,
    input [3:0] pin,
    input deposit,
    input withdraw,
    input [15:0] amount,

    output reg authenticated,
    output reg [15:0] balance,
    output reg insufficient_funds,
    output reg invalid_pin
);

parameter CORRECT_PIN = 4'b1010;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        balance <= 1000;
        authenticated <= 0;
        insufficient_funds <= 0;
        invalid_pin <= 0;
    end
    else
    begin

        if(authenticate)
        begin
            if(pin == CORRECT_PIN)
            begin
                authenticated <= 1;
                invalid_pin <= 0;
            end
            else
            begin
                authenticated <= 0;
                invalid_pin <= 1;
            end
        end

        if(authenticated)
        begin

            if(deposit)
                balance <= balance + amount;

            if(withdraw)
            begin
                if(balance >= amount)
                begin
                    balance <= balance - amount;
                    insufficient_funds <= 0;
                end
                else
                    insufficient_funds <= 1;
            end

        end

    end
end

endmodule
