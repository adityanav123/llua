local function collatz_seq(n)
    local step_cnt = 0
    repeat
        if n % 2 == 0 then
            n = n / 2
        elseif n % 2 ~= 0 then
            n = (3 * n) + 1
        end
        step_cnt = step_cnt + 1
        print("Current Value=" .. n)
    until n == 1
    return step_cnt
end


print(string.format("collatz seq steps: %d\n", collatz_seq(234)));
