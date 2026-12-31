#!/bin/bash
# Experiment 5: Development of Shell Scripts Using Loops and Functions
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

echo "============================================================"
echo " Exp 05: Loops (for, while, until) and Functions"
echo "============================================================"

# Function 1: Factorial using a while loop
factorial() {
    local n=$1
    local result=1
    local i=1
    while [ "$i" -le "$n" ]; do
        result=$((result * i))
        i=$((i + 1))
    done
    echo "$result"
}

# Function 2: Prime number check returning status code
is_prime() {
    local n=$1
    if [ "$n" -lt 2 ]; then
        return 1
    fi
    local d=2
    while [ $((d * d)) -le "$n" ]; do
        if [ $((n % d)) -eq 0 ]; then
            return 1
        fi
        d=$((d + 1))
    done
    return 0
}

# Function 3: Fibonacci sequence generator using a for loop
print_fibonacci() {
    local count=$1
    local a=0 b=1 temp i
    local out=""
    for ((i = 0; i < count; i++)); do
        out="${out}${a} "
        temp=$((a + b))
        a=$b
        b=$temp
    done
    echo "$out"
}

echo
echo "--- [1] for loop: Multiplication Table of 7 ---"
for i in 1 2 3 4 5; do
    printf "7 x %d = %2d\n" "$i" $((7 * i))
done

echo
echo "--- [2] while loop + Function: Factorials ---"
for n in 0 5 7; do
    echo "factorial($n) = $(factorial "$n")"
done

echo
echo "--- [3] until loop: Countdown ---"
count=5
printf "Countdown: "
until [ "$count" -eq 0 ]; do
    printf "%d " "$count"
    count=$((count - 1))
done
echo "GO!"

echo
echo "--- [4] Function returning exit status: Primes from 1 to 30 ---"
printf "Primes: "
for n in $(seq 1 30); do
    if is_prime "$n"; then
        printf "%d " "$n"
    fi
done
echo

echo
echo "--- [5] Function with for loop: First 10 Fibonacci Numbers ---"
echo "Fibonacci(10): $(print_fibonacci 10)"

echo
echo "--- [6] break and continue in a loop ---"
printf "Odd numbers < 10 (stop at 9): "
for i in $(seq 1 12); do
    if [ $((i % 2)) -eq 0 ]; then
        continue
    fi
    if [ "$i" -ge 9 ]; then
        break
    fi
    printf "%d " "$i"
done
echo

echo
echo "Experiment 5 completed successfully."
