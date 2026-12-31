#!/bin/bash
# Experiment 4: Development of Shell Scripts Using Conditional Statements
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

echo "============================================================"
echo " Exp 04: Conditional Statements (if, elif, else, case)"
echo "============================================================"

echo
echo "--- [1] if-else: Even or Odd Check ---"
for NUM in 14 27; do
    if [ $((NUM % 2)) -eq 0 ]; then
        echo "$NUM is EVEN"
    else
        echo "$NUM is ODD"
    fi
done

echo
echo "--- [2] if-elif-else: Student Grade Calculator ---"
for MARKS in 92 78 61 38; do
    if [ "$MARKS" -ge 90 ]; then
        GRADE="S (Outstanding)"
    elif [ "$MARKS" -ge 80 ]; then
        GRADE="A (Excellent)"
    elif [ "$MARKS" -ge 70 ]; then
        GRADE="B (Very Good)"
    elif [ "$MARKS" -ge 50 ]; then
        GRADE="C (Pass)"
    else
        GRADE="F (Fail)"
    fi
    echo "Marks: $MARKS -> Grade: $GRADE"
done

echo
echo "--- [3] Nested if: Largest of Three Numbers ---"
N1=45; N2=89; N3=62
echo "Numbers: $N1, $N2, $N3"
if [ "$N1" -ge "$N2" ]; then
    if [ "$N1" -ge "$N3" ]; then
        LARGEST=$N1
    else
        LARGEST=$N3
    fi
else
    if [ "$N2" -ge "$N3" ]; then
        LARGEST=$N2
    else
        LARGEST=$N3
    fi
fi
echo "Largest: $LARGEST"

echo
echo "--- [4] File Test Operators ---"
TARGET="$0"
if [ -e "$TARGET" ]; then
    echo "$TARGET exists (-e)"
    [ -f "$TARGET" ] && echo "  -> It is a regular file (-f)"
    [ -r "$TARGET" ] && echo "  -> It is readable (-r)"
    [ -s "$TARGET" ] && echo "  -> It is non-empty (-s)"
fi

echo
echo "--- [5] case Statement: Day Classifier ---"
for DAY in Mon Wed Sat Sun Invalid; do
    case "$DAY" in
        Mon|Tue|Wed|Thu|Fri)
            echo "$DAY -> Weekday"
            ;;
        Sat|Sun)
            echo "$DAY -> Weekend"
            ;;
        *)
            echo "$DAY -> Unknown day"
            ;;
    esac
done

echo
echo "Experiment 4 completed successfully."
