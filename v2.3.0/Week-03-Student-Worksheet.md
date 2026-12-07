# Week 3 — Student Worksheet: Operators and Console Input/Output
### ក្រដាសលំហាត់សិស្ស — មេរៀនទី ៣ (គ្មានចម្លើយ)

**COMP 3151 | Java Programming I | Student-facing: exercises, knowledge check, homework pointer**
*Practice exercises are ungraded. The graded homework is the Moodle quiz.*

**Rules for all exercises:** JDK 25 · file name = class name · use only what we learned (variables, operators, `Scanner`, `printf`) · **no** `if`, loops, arrays, methods or `try-catch` · console text in **English** · put a prompt (`System.out.print`) before every input · do **not** type `0` as a divisor.

---

# E. Exercises

## Exercise 1 (Easy) — Rectangle Calculator
**Class name:** `RectangleCalculator`

**Problem:** សរសេរកម្មវិធីដែលសួរទទឹង (width) និងកម្ពស់ (height) ជាលេខគត់ ហើយបង្ហាញក្រឡាផ្ទៃ (area) និងបរិមាត្រ (perimeter) នៃចតុកោណកែង។

**Requirements:**
1. Import `Scanner` and create it once.
2. Read `width` and `height` as `int` with prompts.
3. Calculate `area = width × height` and `perimeter = 2 × (width + height)`.
4. Print both results with labels.

**Hints:**
- Use `nextInt()` for whole numbers.
- Perimeter needs parentheses: `2 * (width + height)`.
- Store results in variables first, then print.

**Input / output example:**
```text
Enter width: 8
Enter height: 5
Area: 40
Perimeter: 26
```
Second test: width `12`, height `7`.

**Expected behavior:** The program asks two questions, then prints two labelled lines. Different inputs give different, correct results.

---

## Exercise 2 (Normal) — Console Calculator
**Class name:** `ConsoleCalculator`

**Problem:** សរសេរម៉ាស៊ីនគិតលេខតាមកុងសូល ដែលទទួលលេខពីរ (អាចមានទសភាគ) ហើយបង្ហាញលទ្ធផលបូក ដក គុណ ចែក និងសំណល់។ *(This is the syllabus evidence for Week 3.)*

**Requirements:**
1. Read two numbers as `double` (`nextDouble()`) with prompts.
2. Show a heading line, then five labelled results: `+`, `-`, `*`, `/`, `%`.
3. Show every number with **2 decimal places** using `printf("%.2f")`.
4. Use meaningful variable names (`first`, `second`).

**Hints:**
- `printf("%.2f + %.2f = %.2f%n", first, second, first + second);`
- To print a real `%` sign in `printf`, write `%%`.
- Do **not** test with `0` as the second number.

**Input / output example 1:**
```text
Enter first number: 15
Enter second number: 4

===== RESULTS =====
15.00 + 4.00 = 19.00
15.00 - 4.00 = 11.00
15.00 * 4.00 = 60.00
15.00 / 4.00 = 3.75
15.00 % 4.00 = 3.00
```
**Example 2:** `10` and `3` → quotient `3.33`, remainder `1.00`.

**Expected behavior:** Both numbers are read, five results are printed in the same format, decimals such as `3.75` appear correctly (not `3`).

---

## Exercise 3 (Optional Challenge) — Seconds Converter
**Class name:** `SecondsConverter`

**Problem:** ទទួលចំនួនវិនាទីសរុប (`int`) ហើយបម្លែងជាម៉ោង នាទី និងវិនាទី។

**Requirements:**
1. Read `totalSeconds` as `int`.
2. Calculate hours, minutes and seconds using only `/` and `%` (1 hour = 3600 s, 1 minute = 60 s).
3. Print the three values with labels.
4. (Bonus) Print the time as `HH:MM:SS` using `printf`.

**Hints:**
- `hours = totalSeconds / 3600`
- What is left after removing the hours? Use `%`.
- For the bonus, `%02d` prints a whole number with at least 2 digits (e.g. `05`).

**Input / output example:**
```text
Enter total seconds: 3725
Hours  : 1
Minutes: 2
Seconds: 5
Time   : 01:02:05
```
Second test: `59` → `0` hours, `0` minutes, `59` seconds.

**Expected behavior:** Correct for any non-negative whole number of seconds.

---

# G. Knowledge Assessment (answers are in the instructor key)

**Q1 (multiple choice).** What does `System.out.println(20 % 6);` print?
A) `3`  B) `2`  C) `3.33`  D) `4`

**Q2 (code reading).** What is the exact output?
```java
int a = 7;
int b = 2;
System.out.println(a / b + " " + a % b + " " + (double) a / b);
```

**Q3 (short answer).** What is the output of these two lines, and why are they different?
```java
System.out.println(5 + 3 + " items");
System.out.println("Total: " + 5 + 3);
```

**Q4 (short answer).** A program reads `int age = input.nextInt();` and then `String name = input.nextLine();`. The user types `20` and presses Enter. Why is `name` empty? Give one way to fix it.

**Q5 (error reading).** The compiler shows this message. What is the problem, and how do you fix it?
```text
Test.java:4: error: incompatible types: possible lossy conversion from double to int
        int total = price * 2;
                          ^
1 error
```
(`price` was declared as `double price = 4.5;`)

---

# H. Homework

**Homework = Moodle quiz "Week 03 Homework Quiz"** (12 multiple-choice questions, single answer, 1 point each). It counts toward **Assignments and Homework (30%)**. Open it in the e-learning system and finish before the deadline shown there. Tip: run small programs on your computer to check your answer before you choose.

---
*Instructor: Mr. SET YUTH · COMP 3151 Java Programming I · 2026 · Week 3*
