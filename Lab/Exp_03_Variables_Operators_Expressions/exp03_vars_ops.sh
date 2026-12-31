#!/bin/bash
# Experiment 3: Implementation of Shell Scripts Using Variables, Operators, and Expressions
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

echo "============================================================"
echo " Exp 03: Variables, Operators, and Expressions"
echo "============================================================"

# String and integer variables
STUDENT_NAME="Livesh"
COURSE_CODE="CSA0410"
A=25
B=7

echo
echo "--- [1] Variables ---"
echo "Student Name : $STUDENT_NAME"
echo "Course Code  : $COURSE_CODE"
echo "Values       : A=$A, B=$B"
echo "Script Name  : $0"
echo "PID          : $$"

echo
echo "--- [2] Arithmetic Operators ---"
echo "Addition       (A + B)  = $((A + B))"
echo "Subtraction    (A - B)  = $((A - B))"
echo "Multiplication (A * B)  = $((A * B))"
echo "Integer Div    (A / B)  = $((A / B))"
echo "Modulus        (A % B)  = $((A % B))"
echo "Power          (2 ** 5) = $((2 ** 5))"

# Compound assignment
X=10
X=$((X + 5))
echo "Compound (X=10; X+=5)   = $X"

echo
echo "--- [3] Floating-Point Expression (using awk) ---"
FLOAT_DIV=$(awk -v a="$A" -v b="$B" 'BEGIN { printf "%.4f", a / b }')
CIRCLE_AREA=$(awk -v r="5" 'BEGIN { printf "%.2f", 3.14159 * r * r }')
echo "Float Division (25 / 7)        = $FLOAT_DIV"
echo "Area of Circle (radius = 5)    = $CIRCLE_AREA"

echo
echo "--- [4] Relational Operators ---"
[ "$A" -gt "$B" ] && echo "$A is greater than $B (-gt)"
[ "$A" -ne "$B" ] && echo "$A is not equal to $B (-ne)"
[ "$B" -le 10 ]   && echo "$B is less than or equal to 10 (-le)"

echo
echo "--- [5] Logical Operators ---"
if [ "$A" -gt 10 ] && [ "$B" -lt 10 ]; then
    echo "AND condition TRUE: A > 10 && B < 10"
fi
if [ "$A" -eq 0 ] || [ "$B" -eq 7 ]; then
    echo "OR condition TRUE:  A == 0 || B == 7"
fi

echo
echo "--- [6] String Operators & Parameter Expansion ---"
STR1="Operating"
STR2="Systems"
COMBINED="$STR1 $STR2"
echo "Concatenated   : $COMBINED"
echo "String Length  : ${#COMBINED}"
echo "Substring(0,9) : ${COMBINED:0:9}"
DEFAULT_VAR=""
echo "Default Value  : ${DEFAULT_VAR:-FallbackValue}"

echo
echo "Experiment 3 completed successfully."
