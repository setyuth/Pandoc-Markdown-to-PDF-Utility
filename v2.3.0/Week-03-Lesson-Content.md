# Week 3 — Operators and Console Input/Output
### មេរៀនទី ៣ — ប្រមាណវិធី និងការបញ្ចូល/បញ្ចេញទិន្នន័យតាមកុងសូល

**COMP 3151 | Java Programming I | JDK 25 LTS + IntelliJ IDEA or VS Code | 60 minutes**

> **Status: DRAFT for instructor review (not approved).**
> **Testing note:** every Java program in this lesson was compiled with `javac --release 25` and run on OpenJDK 25.0.5.1. All expected outputs, keyboard-input transcripts and compiler/runtime messages below were copied from those real runs (input programs were run in a real pseudo-terminal, so the transcripts show exactly what a student sees, including the typed input). IntelliJ IDEA and VS Code menus and behaviour were **not** tested in the IDEs themselves.
> **Scope reminder:** Week 3 uses variables, types, `final`, `System.out` and the new topics only. **No** `if`, loops, arrays, methods, classes of our own, or exceptions (`try-catch`) yet. Results of comparison/logical operators are only **printed** this week; using them to make decisions starts in **Week 4**. `import` and `new Scanner(System.in)` are taught as a **fixed pattern** (explained properly in Week 9, like `static` in Week 1).

---

# A. Lesson Overview

| Item | Detail |
|---|---|
| Week / Title | Week 3 — Operators and Console Input/Output |
| Syllabus topics | Arithmetic, comparison, logical, and assignment operators; operator precedence; simple type conversion; `System.out`; `Scanner`; reading keyboard input |
| Syllabus evidence | Build a console calculator that accepts two numbers and displays basic results |
| Related course outcome | Outcome 2: create and execute simple Java programs using variables, data types, operators, and console input/output |
| Prerequisites | Week 1: class and `main`, `System.out.println`, comments, reading compiler errors. Week 2: variables, `int` / `double` / `char` / `boolean` / `String`, `final` constants, identifiers, `+` for joining text |
| Required before class | JDK 25 and one IDE (IntelliJ IDEA **or** VS Code) working; students know how to run a program (Week 1) |

## A1. Lesson description (ការពិពណ៌នាមេរៀន)

រហូតមកដល់ពេលនេះ កម្មវិធីរបស់យើងប្រើតម្លៃដែលសរសេរជាប់ក្នុងកូដ (hard-coded)។ ថ្ងៃនេះកម្មវិធីរបស់យើងនឹង **គណនា** និង **សួរអ្នកប្រើ** ។ និស្សិតនឹងរៀន **ប្រមាណវិធី (operators)** ៤ ក្រុម គឺ arithmetic, assignment, comparison និង logical រៀនពី **លំដាប់អទិភាព (precedence)** ការ **ប្តូរប្រភេទទិន្នន័យ (type conversion / casting)** ការបង្ហាញលទ្ធផលឱ្យស្អាតដោយ `printf` និងការអានទិន្នន័យពីក្តារចុចដោយ **`Scanner`** ។ នៅចុងម៉ោង និស្សិតសរសេរ **ម៉ាស៊ីនគិតលេខតាមកុងសូល (console calculator)** ដែលទទួលលេខពីរ ហើយបង្ហាញលទ្ធផលបូក ដក គុណ ចែក និងសំណល់។

## A2. Learning objectives (គោលបំណងនៃការសិក្សា)

នៅចុងម៉ោងសិក្សា និស្សិតអាច៖

1. **Use** — ប្រើ arithmetic operators `+ - * / %` ដើម្បីគណនា។
2. **Explain** — ពន្យល់ហេតុអ្វី `7 / 2` ស្មើ `3` (integer division) ហើយ `7.0 / 2` ស្មើ `3.5`។
3. **Use** — ប្រើ assignment operators `= += -= *= /= %=` និង `++` `--`។
4. **Compare** — ប្រើ comparison operators `== != > < >= <=` ដើម្បីបង្កើតលទ្ធផល `boolean`។
5. **Combine** — ប្រើ logical operators `&&` `||` `!` ដើម្បីផ្សំលក្ខខណ្ឌ (ទាន់ប្រើសម្រាប់សម្រេចចិត្តទេ គ្រាន់តែបង្ហាញ `true`/`false`)។
6. **Evaluate** — គណនាកន្សោម (expression) តាមលំដាប់ precedence និងប្រើតង្កៀបមូល `( )` ឱ្យត្រឹមត្រូវ។
7. **Convert** — ប្តូរប្រភេទដោយស្វ័យប្រវត្តិ (`int` → `double`) និងដោយ cast `(int)`, `(double)`។
8. **Print** — បង្ហាញលទ្ធផលដោយ `print`, `println`, escape sequence (`\n`, `\t`) និង `printf`។
9. **Read** — អានទិន្នន័យពីក្តារចុចដោយ `Scanner` (`next`, `nextLine`, `nextInt`, `nextDouble`)។
10. **Avoid** — ដឹងពីបញ្ហា `nextLine()` ក្រោយ `nextInt()` ហើយដោះស្រាយបាន។
11. **Build** — សរសេរ console calculator ដែលទទួលលេខពីរ ហើយបង្ហាញលទ្ធផលមូលដ្ឋាន។

## A3. Expected learning outcomes (លទ្ធផលដែលរំពឹងទុក)

By the end of the session each student should be able to show, on their own computer:

- A program that reads an `int`, a `double` and a `String` from the keyboard and prints a message that uses them.
- A program that calculates with `+ - * / %` and prints results with labels (and `printf("%.2f")` for money-like values).
- A correct explanation of "integer division", "remainder", and "why `\"Sum: \" + 4 + 5` prints `Sum: 45`".
- Correct reading of one Scanner-related error (missing `import`, wrong `next...()` method).
- A working console calculator (Exercise 2) — the syllabus evidence for this week.

## A4. Required materials

| For the instructor | For the students |
|---|---|
| Computer with JDK 25 and your IDE, projector; **test keyboard input in your IDE before class** (see B7) | Laptop (or lab computer) with JDK 25 and an IDE |
| Slides (`PowerPoint-Outlines/Week-03-Slides.pptx`) | Student worksheet (`Student-Worksheets/Week-03-Student-Worksheet.md`) |
| Code files in `Java-Code-Examples/Week-03/` | Notebook / pen for notes |
| Teacher guide and answer key | Access to the e-learning (Moodle) system for the homework quiz |

---

# B. Detailed Lesson Content

> Format for every concept: **Definition → Khmer explanation → English terminology → Analogy → Syntax → Code → Line-by-line → Expected output → Common mistakes.**

---

## B1. System.out: print, println, escape sequences and printf (ការបង្ហាញលទ្ធផល)

**Definition (English):** `System.out` is Java's standard output (the console). `print` shows text without moving to a new line, `println` shows text and then moves to a new line, and `printf` shows text using **format specifiers** such as `%d` (whole number), `%.2f` (decimal with 2 digits) and `%s` (text). An **escape sequence** is a special pair of characters inside a string, such as `\n` (new line) or `\t` (tab).

**ការពន្យល់ជាភាសាខ្មែរ:**
យើងបានប្រើ `println` និង `print` ក្នុង Week 1។ ថ្ងៃនេះបន្ថែម ៣ យ៉ាង៖
1. **Escape sequence** — ក្នុងអត្ថបទ `\n` មានន័យថា "ចុះបន្ទាត់ថ្មី", `\t` មានន័យថា "ដកឃ្លាធំ (tab)", `\"` បង្ហាញសញ្ញាក្រចកពីរពិតៗ។
2. **`printf`** — ជួយឱ្យលទ្ធផលស្អាត ជាពិសេសលេខទសភាគ។ `%.2f` មានន័យថា "បង្ហាញលេខទសភាគ ២ ខ្ទង់" (សូមរក្សាអក្សរ `f` ជា format)។
3. `%n` ក្នុង `printf` មានន័យថា ចុះបន្ទាត់ថ្មី (ដូច `println`)។

**ឧបមា (Analogy):** `printf` ប្រៀបដូច **ទម្រង់បែបបទ (form template)** ដែលមានចន្លោះទទេ (`%d`, `%.2f`, `%s`)។ យើងបំពេញចន្លោះទទេទាំងនោះតាមលំដាប់ ដោយតម្លៃពីអថេរ។

| Format | ប្រើសម្រាប់ | ឧទាហរណ៍ |
|---|---|---|
| `%d` | លេខគត់ (`int`) | `printf("Age: %d%n", age)` |
| `%.2f` | លេខទសភាគ ២ ខ្ទង់ (`double`) | `printf("GPA: %.2f%n", gpa)` |
| `%s` | អត្ថបទ (`String`) | `printf("Name: %s%n", name)` |
| `%n` | ចុះបន្ទាត់ថ្មី | ប្រើនៅចុងអត្ថបទ |

**Syntax:**

```text
System.out.printf("text with %d and %.2f and %s%n", intValue, doubleValue, stringValue);
```

**Complete code — `OutputDemo.java`:**

```java
// OutputDemo.java - print, println, escape sequences and printf
public class OutputDemo {
    public static void main(String[] args) {
        System.out.print("Hello ");
        System.out.println("Java");
        System.out.println("Line 1\nLine 2");
        System.out.println("Name\tScore");
        System.out.println("Dara\t85");
        System.out.println("She said \"Hi\"");

        String name = "Sok Dara";
        int age = 20;
        double gpa = 3.756;
        System.out.printf("Name: %s%n", name);
        System.out.printf("Age: %d%n", age);
        System.out.printf("GPA: %.2f%n", gpa);
        System.out.printf("%s is %d years old.%n", name, age);
    }
}
```

**Expected output:** (មានសញ្ញា tab រវាង `Name` និង `Score`)

```text
Hello Java
Line 1
Line 2
Name	Score
Dara	85
She said "Hi"
Name: Sok Dara
Age: 20
GPA: 3.76
Sok Dara is 20 years old.
```

**ពន្យល់ម្តងមួយបន្ទាត់ (Line-by-line):**

| កូដ | ពន្យល់ |
|---|---|
| `print("Hello ")` + `println("Java")` | `print` មិនចុះបន្ទាត់ ដូច្នេះ `Hello ` និង `Java` នៅលើបន្ទាត់តែមួយ |
| `"Line 1\nLine 2"` | `\n` ធ្វើឱ្យអត្ថបទចុះបន្ទាត់ថ្មីនៅកណ្តាល |
| `"Name\tScore"` | `\t` ដាក់ចន្លោះ tab ដើម្បីតម្រឹមជួរ |
| `"She said \"Hi\""` | `\"` បង្ហាញសញ្ញាក្រចកពីរក្នុងអត្ថបទ |
| `printf("GPA: %.2f%n", gpa)` | `3.756` ត្រូវបានបង្គត់ជា `3.76` ពេលបង្ហាញ (តម្លៃក្នុង `gpa` មិនប្តូរ) |
| `printf("%s is %d years old.%n", name, age)` | តម្លៃ `name` ចូល `%s`, តម្លៃ `age` ចូល `%d` តាមលំដាប់ |

**Common mistakes:**
- ភ្លេច `%n` ក្នុង `printf` → បន្ទាត់បន្ទាប់ជាប់នៅលើបន្ទាត់ដដែល។
- ប្រើ `%d` ជាមួយ `double` ឬ `%.2f` ជាមួយ `int` → កំហុសពេល run (`IllegalFormatConversionException`; មិនទាន់រៀនអំពី exception — គ្រាន់តែកែ format ឱ្យត្រូវប្រភេទ)។
- ចំនួន `%` មិនស្មើចំនួនតម្លៃដែលដាក់ក្រោយ → កំហុសពេល run។
- សរសេរ `/n` ជំនួស `\n` (ត្រូវប្រើ backslash `\`)។

> **Teacher note:** `printf` uses the computer's **locale** for the decimal sign. On a computer set to a locale that uses a comma, `%.2f` may print `3,76`. Check once on your lab computers.

---

## B2. Arithmetic Operators (ប្រមាណវិធីគណិតវិទ្យា)

**Definition (English):** An **operator** is a symbol that performs an operation on values (called **operands**). The arithmetic operators are `+` (add), `-` (subtract), `*` (multiply), `/` (divide) and `%` (**remainder** / modulus).

**ការពន្យល់ជាភាសាខ្មែរ:**
| Operator | ឈ្មោះ | ឧទាហរណ៍ | លទ្ធផល |
|---|---|---|---|
| `+` | បូក (addition) | `17 + 5` | `22` |
| `-` | ដក (subtraction) | `17 - 5` | `12` |
| `*` | គុណ (multiplication) | `17 * 5` | `85` |
| `/` | ចែក (division) | `17 / 5` | `3` (!) |
| `%` | សំណល់ (remainder) | `17 % 5` | `2` |

**ចំណុចសំខាន់បំផុត — Integer division:** ពេល **`int` ចែក `int`** លទ្ធផលជា **`int`** ដែរ ហើយ Java **កាត់ផ្នែកទសភាគចោល** (មិនបង្គត់) ។ ដូច្នេះ `7 / 2` = `3` មិនមែន `3.5` ទេ។ បើយ៉ាងហោចណាស់ម្ខាងជា `double` (ឧ. `7.0 / 2`) លទ្ធផលជា `double` គឺ `3.5`។

**ឧបមា (Analogy):** ចែកស្ករគ្រាប់ ១៧ គ្រាប់ឱ្យក្មេង ៥ នាក់ ស្មើគ្នា។ ម្នាក់បាន **៣ គ្រាប់** (`17 / 5 = 3`) ហើយនៅសល់ **២ គ្រាប់** (`17 % 5 = 2`)។ `/` ប្រាប់ចំនួនដែលម្នាក់ៗបាន `%` ប្រាប់ចំនួនដែលនៅសល់។

**Syntax:**

```text
result = operand1 operator operand2;
```

**Complete code — `ArithmeticDemo.java`:**

```java
// ArithmeticDemo.java - the five arithmetic operators
public class ArithmeticDemo {
    public static void main(String[] args) {
        int a = 17;
        int b = 5;

        System.out.println("a + b = " + (a + b));
        System.out.println("a - b = " + (a - b));
        System.out.println("a * b = " + (a * b));
        System.out.println("a / b = " + (a / b));   // int / int gives an int
        System.out.println("a % b = " + (a % b));   // remainder

        double x = 17.0;
        double y = 5.0;
        System.out.println("x / y = " + (x / y));   // double / double
        System.out.println("x % y = " + (x % y));

        System.out.println("7 / 2   = " + (7 / 2));
        System.out.println("7.0 / 2 = " + (7.0 / 2));

        // Why parentheses matter when printing
        System.out.println("With parentheses   : " + (a + b));
        System.out.println("Without parentheses: " + a + b);
    }
}
```

**Expected output:**

```text
a + b = 22
a - b = 12
a * b = 85
a / b = 3
a % b = 2
x / y = 3.4
x % y = 2.0
7 / 2   = 3
7.0 / 2 = 3.5
With parentheses   : 22
Without parentheses: 175
```

**ពន្យល់ (Line-by-line):**
- `"a + b = " + (a + b)` — តង្កៀបមូលធ្វើឱ្យ `a + b` ត្រូវបានគណនាជាលេខ **មុន** ភ្ជាប់ជាមួយអត្ថបទ។
- `a / b` = `3` ព្រោះ `int / int`។ `a % b` = `2` ជាសំណល់។
- `x / y` = `3.4` ព្រោះជា `double / double`។
- ពីរបន្ទាត់ចុងក្រោយបង្ហាញភាពខុសគ្នា៖ **មានតង្កៀប** → `22` (បូកលេខ); **គ្មានតង្កៀប** → `175` (ភ្ជាប់ `17` និង `5` ជាអត្ថបទ)។ មើល B6 សម្រាប់មូលហេតុ។

**ប្រើ `%` ធ្វើអ្វី?** ឧទាហរណ៍ជាក់ស្តែង៖ `n % 2` ស្មើ `0` ពេល `n` ជាលេខគូ; `totalSeconds % 60` ឱ្យចំនួនវិនាទីដែលនៅសល់ក្រោយបំប្លែងជានាទី (ប្រើក្នុង Exercise 3)។

**Common mistakes:**
- គិតថា `7 / 2` ស្មើ `3.5` → តាមពិត `3` (integer division)។
- ភ្លេចតង្កៀបពេលបង្ហាញលទ្ធផលគណនាជាមួយអត្ថបទ៖ `"Sum: " + a + b` បានជាអត្ថបទជាប់គ្នា។
- ចែកនឹង `0` ជាមួយ `int` → កំហុសពេល run (`ArithmeticException: / by zero`)។ **ក្នុង Week 3 យើងមិនសាកល្បងចែកនឹង 0 ទេ** ហើយនឹងរៀនគ្រប់គ្រងវាក្នុង Week 14។ (ជាមួយ `double` ចែកនឹង `0` បាន `Infinity`។)
- ប្រើ `x` ជំនួស `*` សម្រាប់គុណ (`3 x 4`)។

---

## B3. Assignment Operators, ++ and -- (ប្រមាណវិធីកំណត់តម្លៃ)

**Definition (English):** The **assignment operator** `=` stores the value on the right into the variable on the left. **Compound assignment operators** (`+=`, `-=`, `*=`, `/=`, `%=`) calculate and store in one step. `++` adds 1 and `--` subtracts 1 (**increment / decrement**).

**ការពន្យល់ជាភាសាខ្មែរ:**
ក្នុង Week 2 យើងបានដឹងថា `=` មានន័យថា "យកតម្លៃខាងស្តាំ ទៅដាក់ក្នុងអថេរខាងឆ្វេង"។ ឥឡូវមានទម្រង់ខ្លីៗ៖

| សរសេរខ្លី | មានន័យដូច | ឧទាហរណ៍ (`x = 10`) | `x` ក្រោយនោះ |
|---|---|---|---|
| `x += 5;` | `x = x + 5;` | បូក ៥ | `15` |
| `x -= 3;` | `x = x - 3;` | ដក ៣ | `7` |
| `x *= 2;` | `x = x * 2;` | គុណ ២ | `20` |
| `x /= 5;` | `x = x / 5;` | ចែក ៥ | `2` |
| `x %= 3;` | `x = x % 3;` | សំណល់ ៣ | `1` |
| `x++;` | `x = x + 1;` | បន្ថែម ១ | `11` |
| `x--;` | `x = x - 1;` | ដក ១ | `9` |

**ឧបមា (Analogy):** ប្រអប់ដាក់លុយ (`score`)។ `score += 5` មានន័យថា "ដាក់លុយបន្ថែម ៥ ចូលប្រអប់" ដោយមិនចាំបាច់យកលុយចេញមកអានមុន។ `count++` ដូចចុចប៊ូតុងរាប់មនុស្សចូល (counter) ម្តងម្នាក់។

> **ក្នុងមុខវិជ្ជានេះ** យើងប្រើ `x++;` និង `x--;` ជាប្រយោគបញ្ជាដាច់ដោយឡែកតែប៉ុណ្ណោះ (មិនដាក់ក្នុងកន្សោមធំៗ)។ `count++` នឹងត្រូវប្រើច្រើនក្នុង Week 5 (loops)។

**Complete code — `AssignmentDemo.java`:**

```java
// AssignmentDemo.java - assignment operators, ++ and --
public class AssignmentDemo {
    public static void main(String[] args) {
        int score = 10;
        System.out.println("Start : " + score);

        score += 5;     // score = score + 5
        System.out.println("+= 5  : " + score);
        score -= 3;     // score = score - 3
        System.out.println("-= 3  : " + score);
        score *= 2;     // score = score * 2
        System.out.println("*= 2  : " + score);
        score /= 5;     // score = score / 5
        System.out.println("/= 5  : " + score);
        score %= 3;     // score = score % 3
        System.out.println("%= 3  : " + score);

        int count = 0;
        count++;        // count = count + 1
        count++;
        System.out.println("count after two ++ : " + count);
        count--;        // count = count - 1
        System.out.println("count after one -- : " + count);
    }
}
```

**Expected output:**

```text
Start : 10
+= 5  : 15
-= 3  : 12
*= 2  : 24
/= 5  : 4
%= 3  : 1
count after two ++ : 2
count after one -- : 1
```

**ពន្យល់:** `10` → `+= 5` → `15` → `-= 3` → `12` → `*= 2` → `24` → `/= 5` → `4` (`24 / 5` ជា integer division) → `%= 3` → `1` (`4 % 3`)។ `count` ចាប់ពី `0` បូក ២ ដង ហើយដក ១ ដង ក៏បាន `1`។

**Common mistakes:**
- សរសេរ `x =+ 5` ជំនួស `x += 5` (ត្រឡប់សញ្ញា) → `x =+ 5` មានន័យថា `x = +5` (ដាក់ ៥ ចូល x)។ ត្រូវសរសេរ `+=`។
- ដាក់ដកឃ្លាក្នុង `+ =` ឬ `+ +` → កំហុស syntax។
- ភ្លេចថា `x /= 5` ជា integer division ពេល `x` ជា `int`។

---

## B4. Comparison and Logical Operators (ប្រមាណវិធីប្រៀបធៀប និងតក្កវិទ្យា)

**Definition (English):** **Comparison operators** compare two values and give a `boolean` result (`true` or `false`). **Logical operators** combine boolean values: `&&` (AND), `||` (OR), `!` (NOT).

**ការពន្យល់ជាភាសាខ្មែរ:**

| Operator | មានន័យ | ឧទាហរណ៍ (`age = 20`) | លទ្ធផល |
|---|---|---|---|
| `==` | ស្មើ | `age == 20` | `true` |
| `!=` | មិនស្មើ | `age != 20` | `false` |
| `>` | ធំជាង | `age > 18` | `true` |
| `<` | តូចជាង | `age < 18` | `false` |
| `>=` | ធំជាង ឬស្មើ | `age >= 20` | `true` |
| `<=` | តូចជាង ឬស្មើ | `age <= 19` | `false` |

> **ប្រយ័ត្នសំខាន់:** `=` គឺ **ដាក់តម្លៃ** ហើយ `==` គឺ **ប្រៀបធៀប**។ `age = 20` ប្តូរតម្លៃ ចំណែក `age == 20` សួរថា "age ស្មើ 20 ឬទេ?" ។ ក្នុង Week 3 យើងប្រើ `==` ជាមួយលេខ តួអក្សរ (`char`) និង `boolean` ប៉ុណ្ណោះ។ ការប្រៀបធៀប `String` ត្រូវប្រើវិធីផ្សេងដែលនឹងរៀនពេលក្រោយ។

| Operator | ឈ្មោះ | ពន្យល់ | ឧទាហរណ៍ |
|---|---|---|---|
| `&&` | AND (និង) | `true` ពេល **ទាំងពីរ** ជា true | `age >= 18 && hasId` |
| `\|\|` | OR (ឬ) | `true` ពេល **យ៉ាងហោចណាស់មួយ** ជា true | `isMember \|\| hasId` |
| `!` | NOT (មិន) | ត្រឡប់ `true` ↔ `false` | `!isMember` |

| A | B | `A && B` | `A \|\| B` |
|---|---|---|---|
| true | true | true | true |
| true | false | false | true |
| false | true | false | true |
| false | false | false | false |

**ឧបមា (Analogy):** ចូលបន្ទប់ប្រឡង។ **AND (`&&`)**: ត្រូវមាន *ទាំងប័ណ្ណសិស្ស និង ថ្ងៃប្រឡងត្រឹមត្រូវ* ។ **OR (`||`)**: ចូលបានបើមាន *កាតសមាជិក ឬ លិខិតអនុញ្ញាត* យ៉ាងហោចណាស់មួយ។ **NOT (`!`)**: ត្រឡប់ចម្លើយផ្ទុយ។ ចំណែក `==`, `>` ដូចសំណួរ "បាទ/ចាស ឬ ទេ" ។

**Complete code — `ComparisonLogicDemo.java`:**

```java
// ComparisonLogicDemo.java - comparison and logical operators give true or false
public class ComparisonLogicDemo {
    public static void main(String[] args) {
        int age = 20;
        int score = 85;

        System.out.println("age == 20   : " + (age == 20));
        System.out.println("age != 20   : " + (age != 20));
        System.out.println("score > 90  : " + (score > 90));
        System.out.println("score >= 85 : " + (score >= 85));
        System.out.println("score < 50  : " + (score < 50));
        System.out.println("score <= 100: " + (score <= 100));

        boolean hasId = true;
        boolean isMember = false;
        System.out.println("age >= 18 && hasId     : " + (age >= 18 && hasId));
        System.out.println("isMember || hasId      : " + (isMember || hasId));
        System.out.println("!isMember              : " + (!isMember));
        System.out.println("score >= 50 && score <= 100 : " + (score >= 50 && score <= 100));

        System.out.println("true && false : " + (true && false));
        System.out.println("true || false : " + (true || false));
        System.out.println("!true         : " + (!true));
    }
}
```

**Expected output:**

```text
age == 20   : true
age != 20   : false
score > 90  : false
score >= 85 : true
score < 50  : false
score <= 100: true
age >= 18 && hasId     : true
isMember || hasId      : true
!isMember              : true
score >= 50 && score <= 100 : true
true && false : false
true || false : true
!true         : false
```

**ពន្យល់:** ទាំងអស់ត្រូវបានដាក់ក្នុងតង្កៀបមូល ព្រោះបើមិនដូច្នោះ `"..." + age == 20` នឹងភ្ជាប់អត្ថបទមុន ហើយប្រៀបធៀបអត្ថបទជាមួយលេខ → កំហុស (មើល Troubleshooting I1)។ `score >= 50 && score <= 100` ពិនិត្យថាពិន្ទុនៅចន្លោះ `50` ដល់ `100` ។ ពី Week 4 យើងនឹងប្រើលទ្ធផល `true`/`false` ទាំងនេះដើម្បីសម្រេចចិត្តក្នុងកម្មវិធី។

**Common mistakes:**
- ប្រើ `=` ជំនួស `==` ក្នុងការប្រៀបធៀប។
- សរសេរ `50 <= score <= 100` (ដូចគណិតវិទ្យា) → កំហុស។ ត្រូវសរសេរ `score >= 50 && score <= 100`។
- ប្រើ `&&`/`||` ជាមួយលេខ (`5 && 3`) → កំហុស `bad operand types`។ ត្រូវការតម្លៃ `boolean` ទាំងពីរ។
- ប្រើ `and`, `or`, `not` ជំនួស `&&`, `||`, `!` (Java មិនមាន)។

---

## B5. Operator Precedence (លំដាប់អទិភាពនៃប្រមាណវិធី)

**Definition (English):** **Precedence** is the order in which Java evaluates operators in an expression. Operators with higher precedence are done first. Operators with the same precedence are evaluated **left to right**. **Parentheses `( )`** always go first.

**ការពន្យល់ជាភាសាខ្មែរ:** ដូចគណិតវិទ្យា គុណ/ចែក ធ្វើមុនបូក/ដក។ ចង់ឱ្យអ្វីធ្វើមុន ដាក់ក្នុងតង្កៀបមូល `( )`។

| លំដាប់ (ខ្ពស់ → ទាប) | Operators |
|---|---|
| 1 | `( )` តង្កៀបមូល |
| 2 | `++` `--` `!` (unary) |
| 3 | `*` `/` `%` |
| 4 | `+` `-` |
| 5 | `>` `<` `>=` `<=` |
| 6 | `==` `!=` |
| 7 | `&&` |
| 8 | `\|\|` |
| 9 | `=` `+=` `-=` `*=` `/=` `%=` |

> **គន្លឹះ:** មិនចាំបាច់ចាំតារាងទាំងអស់ទេ។ ចាំថា **`( )` > `* / %` > `+ -` > ប្រៀបធៀប > `&&` > `||` > `=`** ហើយ **បើមិនច្បាស់ ដាក់តង្កៀប** (កូដអានងាយជាង)។

**ឧបមា (Analogy):** ក្បួនចរាចរណ៍ ៖ ឡានពេទ្យ (តង្កៀប) ទៅមុនគេ បន្ទាប់ឡានធំ (`* / %`) ហើយឡានតូច (`+ -`) ទៅក្រោយ។ ពេលឡានប្រភេទដូចគ្នា ទៅតាមលំដាប់ដែលមកដល់ (ពីឆ្វេងទៅស្តាំ)។

**Complete code — `PrecedenceDemo.java`:**

```java
// PrecedenceDemo.java - operator precedence and parentheses
public class PrecedenceDemo {
    public static void main(String[] args) {
        System.out.println("2 + 3 * 4     = " + (2 + 3 * 4));
        System.out.println("(2 + 3) * 4   = " + ((2 + 3) * 4));
        System.out.println("10 - 4 - 3    = " + (10 - 4 - 3));
        System.out.println("20 / 5 * 2    = " + (20 / 5 * 2));
        System.out.println("20 / (5 * 2)  = " + (20 / (5 * 2)));
        System.out.println("10 + 7 % 4    = " + (10 + 7 % 4));

        int x = 5;
        x = x + 2 * 3;
        System.out.println("x = 5; x = x + 2 * 3 -> " + x);

        System.out.println("5 + 3 > 7 && 2 * 3 == 6 -> " + (5 + 3 > 7 && 2 * 3 == 6));
    }
}
```

**Expected output:**

```text
2 + 3 * 4     = 14
(2 + 3) * 4   = 20
10 - 4 - 3    = 3
20 / 5 * 2    = 8
20 / (5 * 2)  = 2
10 + 7 % 4    = 13
x = 5; x = x + 2 * 3 -> 11
5 + 3 > 7 && 2 * 3 == 6 -> true
```

**ពន្យល់:**
- `2 + 3 * 4` → `3 * 4 = 12` មុន → `2 + 12 = 14`។ ដាក់តង្កៀប `(2 + 3) * 4` → `5 * 4 = 20`។
- `10 - 4 - 3` → ពីឆ្វេងទៅស្តាំ: `(10 - 4) - 3 = 3`។
- `20 / 5 * 2` → `(20 / 5) * 2 = 8` មិនមែន `20 / 10 = 2` ទេ។
- `10 + 7 % 4` → `7 % 4 = 3` មុន → `13`។
- `x = x + 2 * 3` → `2 * 3 = 6` មុន; `5 + 6 = 11` ហើយទើបដាក់ក្នុង `x`។
- ចុងក្រោយ: `5 + 3 > 7` → `8 > 7` true; `2 * 3 == 6` true; `true && true` → `true`។

**Common mistakes:**
- សន្មតថាគណនាពីឆ្វេងទៅស្តាំទាំងអស់ (`2 + 3 * 4 = 20` ខុស)។
- ភ្លេចតង្កៀបក្នុងរូបមន្ត ឧ. មធ្យមភាគ: `a + b / 2` ខុស ត្រូវ `(a + b) / 2`។

---

## B6. Type Conversion and Casting (ការប្តូរប្រភេទទិន្នន័យ)

**Definition (English):** **Type conversion** changes a value from one type to another. **Automatic (widening) conversion** happens when a smaller type goes into a bigger type (`int` → `double`). **Explicit conversion (casting)** is written by the programmer, `(int)` or `(double)`, when a value might lose information (`double` → `int` cuts the decimal part).

**ការពន្យល់ជាភាសាខ្មែរ:**
1. **ស្វ័យប្រវត្តិ (automatic):** ដាក់ `int` ក្នុង `double` បាន ព្រោះគ្មានអ្វីបាត់ — `double d = 7;` ឱ្យ `7.0`។
2. **ដោយ cast (explicit):** ដាក់ `double` ក្នុង `int` ត្រូវសរសេរ `(int)` ហើយ Java **កាត់ផ្នែកទសភាគចោល** (មិនបង្គត់) — `(int) 3.99` ឱ្យ `3`។
3. **កន្សោមលាយ:** `int * double` ឱ្យ `double` (Java ប្តូរ `int` ទៅ `double` មុនគណនា)។
4. **`+` ជាមួយអត្ថបទ:** ពេលម្ខាងជា `String` លទ្ធផលជា `String` ហើយ Java ធ្វើការពីឆ្វេងទៅស្តាំ។

**ឧបមា (Analogy):** ចាក់ទឹកពីកែវតូច (`int`) ទៅកែវធំ (`double`) — ចាក់បានដោយសុវត្ថិភាព។ ចាក់ពីកែវធំទៅកែវតូច (`double` → `int`) ទឹកអាចហៀរ (ទសភាគបាត់) ដូច្នេះ Java ចង់ឱ្យអ្នក **បញ្ជាក់ច្បាស់** ដោយ cast។

**Syntax:**

```text
(targetType) value        // cast, e.g. (double) a   or   (int) price
```

**Complete code — `TypeConversionDemo.java`:**

```java
// TypeConversionDemo.java - automatic conversion, casting and integer division
public class TypeConversionDemo {
    public static void main(String[] args) {
        // 1. int -> double happens automatically
        int whole = 7;
        double decimal = whole;
        System.out.println("int 7 stored in a double: " + decimal);

        // 2. integer division and casting
        int a = 7;
        int b = 2;
        System.out.println("a / b               = " + (a / b));
        System.out.println("(double) a / b      = " + ((double) a / b));
        System.out.println("(double) (a / b)    = " + ((double) (a / b)));

        // 3. double -> int needs a cast and cuts the decimal part
        double d = 3.99;
        int cut = (int) d;
        System.out.println("(int) 3.99          = " + cut);

        // 4. int * double gives double
        double price = 9.5;
        int quantity = 4;
        double total = price * quantity;
        System.out.println("9.5 * 4             = " + total);

        // 5. a common logic mistake: average of two int scores
        int s1 = 90;
        int s2 = 85;
        System.out.println("Wrong average       = " + ((s1 + s2) / 2));
        System.out.println("Correct average     = " + ((s1 + s2) / 2.0));

        // 6. + with text: left to right
        System.out.println("Total: " + 5 + 3);
        System.out.println(5 + 3 + " items");
        System.out.println(1 + 2 + "3");
        System.out.println("1" + 2 + 3);
    }
}
```

**Expected output:**

```text
int 7 stored in a double: 7.0
a / b               = 3
(double) a / b      = 3.5
(double) (a / b)    = 3.0
(int) 3.99          = 3
9.5 * 4             = 38.0
Wrong average       = 87
Correct average     = 87.5
Total: 53
8 items
33
123
```

**ពន្យល់ (សំខាន់!):**

| កន្សោម | ជំហាន | លទ្ធផល |
|---|---|---|
| `a / b` (7 / 2, ទាំងពីរ `int`) | integer division | `3` |
| `(double) a / b` | cast `a` ជា `7.0` **មុន** ហើយ `7.0 / 2` | `3.5` |
| `(double) (a / b)` | `a / b = 3` មុន **ទើប** cast | `3.0` |
| `(int) 3.99` | កាត់ទសភាគចោល | `3` |
| `(s1 + s2) / 2` (ទាំង `int`) | `175 / 2` integer division | `87` ❌ |
| `(s1 + s2) / 2.0` | `175 / 2.0` | `87.5` ✅ |
| `"Total: " + 5 + 3` | ពីឆ្វេង: `"Total: 5"` រួច `"Total: 53"` | `Total: 53` |
| `5 + 3 + " items"` | `5 + 3 = 8` មុន រួចភ្ជាប់ | `8 items` |
| `1 + 2 + "3"` | `1 + 2 = 3` រួចភ្ជាប់ `"3"` | `33` |
| `"1" + 2 + 3` | `"1" + 2` = `"12"` រួច `"123"` | `123` |

> **ក្បួនងាយចាំ:** ចង់បានលទ្ធផលទសភាគពី `int` ពីរ → ធ្វើឱ្យ **ម្ខាងជា `double`** មុនពេលចែក (`(double) a / b` ឬ `a / 2.0`) ។ ចំណាំ `(double) a / b` និង `(double) (a / b)` **ខុសគ្នា** ។

**Common mistakes:**
- `int result = 7 / 2.0;` → កំហុស `possible lossy conversion from double to int`។ ប្តូរអថេរទៅ `double` ឬ cast `(int)`។
- សរសេរ `(double) (a / b)` ហើយឆ្ងល់ថាហេតុអ្វីនៅតែ `3.0` — ត្រូវ cast ម្ខាងមុន ចែក។
- គិតថា `(int) 3.99` បង្គត់ជា `4` — វា **កាត់** ជា `3`។
- ចាំថា `0.1 + 0.2` ក្នុង `double` មិនស្មើ `0.3` ទេ (មើល I3)។ នោះជាចរិតរបស់កុំព្យូទ័រ មិនមែនកំហុសរបស់អ្នកទេ។ ប្រើ `printf("%.2f")` ដើម្បីបង្ហាញឱ្យស្អាត។

---

## B7. Keyboard Input with Scanner (ការអានទិន្នន័យពីក្តារចុចដោយ Scanner)

**Definition (English):** `Scanner` is a Java class (from the package `java.util`) that reads input. `System.in` is the keyboard. `new Scanner(System.in)` creates a Scanner connected to the keyboard.

**ការពន្យល់ជាភាសាខ្មែរ:**
ដើម្បីឱ្យកម្មវិធីសួរអ្នកប្រើ យើងត្រូវការ ៣ ជំហាន៖
1. **`import java.util.Scanner;`** (នៅបន្ទាត់ដំបូងបំផុតនៃឯកសារ មុន `public class`) — ប្រាប់ Java ថាយើងចង់ប្រើ Scanner។
2. **`Scanner input = new Scanner(System.in);`** — បង្កើត Scanner ឈ្មោះ `input` ភ្ជាប់ទៅក្តារចុច។
3. ហៅវិធីអាន (`input.nextInt()` ជាដើម) ហើយទុកតម្លៃក្នុងអថេរ។

> **កំណត់ចំណាំសម្រាប់គ្រូ:** `Scanner`, `new` និង `import` ត្រូវបានបង្រៀនជា **"គំរូថេរ (fixed pattern)"** ដូច `public static void main` នៅ Week 1។ ឱ្យនិស្សិតចម្លងទម្រង់នេះ។ ការពន្យល់ពេញលេញអំពី class, object និង `new` នៅ **Week 9**។

**ឧបមា (Analogy):** Scanner ប្រៀបដូច **អ្នកទទួលភ្ញៀវ** (receptionist) ដែលអង្គុយក្បែរក្តារចុច។ គាត់ស្តាប់អ្វីដែលអ្នកប្រើវាយ ហើយប្រគល់ឱ្យកម្មវិធីតាមប្រភេទដែលកម្មវិធីស្នើ (លេខគត់ លេខទសភាគ ឬអត្ថបទ)។ ការ `print` សំណួរមុន (prompt) ដូចជាអ្នកទទួលភ្ញៀវសួរថា "តើអ្នកឈ្មោះអ្វី?"។

**វិធីអានចម្បងៗ (Scanner methods):**

| Method | អានអ្វី | ទុកក្នុងប្រភេទ | ឧទាហរណ៍ input |
|---|---|---|---|
| `nextInt()` | លេខគត់ ១ តម្លៃ | `int` | `20` |
| `nextDouble()` | លេខទសភាគ ១ តម្លៃ | `double` | `2.5` |
| `next()` | **ពាក្យ ១** (ឈប់ត្រង់ដកឃ្លា) | `String` | `Dara` |
| `nextLine()` | **ទាំងបន្ទាត់** (រួមទាំងដកឃ្លា) | `String` | `Sok Dara` |

**Syntax:**

```text
import java.util.Scanner;                     // at the very top of the file

Scanner input = new Scanner(System.in);       // inside main
int age = input.nextInt();
double price = input.nextDouble();
String word = input.next();
String line = input.nextLine();
input.close();                                // when finished
```

**Complete code 1 — `GreetingInput.java`:**

```java
// GreetingInput.java - first Scanner program
import java.util.Scanner;

public class GreetingInput {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);

        System.out.print("Enter your name: ");
        String name = input.nextLine();

        System.out.print("Enter your age: ");
        int age = input.nextInt();

        System.out.println("Hello, " + name + "!");
        System.out.println("Next year you will be " + (age + 1) + " years old.");

        input.close();
    }
}
```

**Input** (ដែលអ្នកប្រើវាយ — ចុច Enter ក្រោយតម្លៃនីមួយៗ):

```text
Sok Dara
20
```

**Expected console (អ្វីដែលអ្នកឃើញលើអេក្រង់ រួមទាំងអ្វីដែលអ្នកវាយ):**

```text
Enter your name: Sok Dara
Enter your age: 20
Hello, Sok Dara!
Next year you will be 21 years old.
```

**ពន្យល់ម្តងមួយបន្ទាត់ (Line-by-line):**

| កូដ | ពន្យល់ |
|---|---|
| `import java.util.Scanner;` | នាំចូល class Scanner ពី `java.util` |
| `Scanner input = new Scanner(System.in);` | បង្កើត Scanner ឈ្មោះ `input` សម្រាប់អានពីក្តារចុច |
| `System.out.print("Enter your name: ");` | បង្ហាញសំណួរ (prompt) — ប្រើ `print` ដើម្បីឱ្យអ្នកប្រើវាយនៅបន្ទាត់ដូចគ្នា |
| `String name = input.nextLine();` | អានទាំងបន្ទាត់ (`Sok Dara` មានដកឃ្លា) ទុកក្នុង `name` |
| `int age = input.nextInt();` | អានលេខគត់ ទុកក្នុង `age` |
| `(age + 1)` | គណនាអាយុឆ្នាំក្រោយ — ត្រូវមានតង្កៀប (មើល B2/B6) |
| `input.close();` | បិទ Scanner ពេលប្រើរួច |

**Complete code 2 — `ScannerTypesDemo.java`:**

```java
// ScannerTypesDemo.java - next(), nextInt() and nextDouble()
import java.util.Scanner;

public class ScannerTypesDemo {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);

        System.out.print("Enter first name: ");
        String firstName = input.next();

        System.out.print("Enter number of books: ");
        int books = input.nextInt();

        System.out.print("Enter price of one book: ");
        double price = input.nextDouble();

        double total = books * price;
        System.out.println(firstName + " buys " + books + " books.");
        System.out.println("Total: $" + total);

        input.close();
    }
}
```

**Input:** `Dara`, `3`, `2.5`

**Expected console:**

```text
Enter first name: Dara
Enter number of books: 3
Enter price of one book: 2.5
Dara buys 3 books.
Total: $7.5
```

**ពន្យល់:** `next()` អានតែពាក្យតែមួយ (`Dara`); `nextInt()` អាន `3`; `nextDouble()` អាន `2.5`; `books * price` = `3 * 2.5` = `7.5` (`int * double` ឱ្យ `double`)។ ក្នុងកំណែនេះ `7.5` មិនទាន់ជាទម្រង់លុយទេ — ក្នុង `ReceiptLive` (B9) យើងប្រើ `printf("%.2f")`។

**របៀបបញ្ចូលទិន្នន័យពីរតម្លៃលើបន្ទាត់តែមួយ:** `Scanner` អាន "token" ដោយដកឃ្លា។ អ្នកអាចវាយ `Dara 3 2.5` លើបន្ទាត់តែមួយ ហើយ `next()`, `nextInt()`, `nextDouble()` នឹងអានបានត្រឹមត្រូវ។ ប៉ុន្តែ `nextLine()` អានទាំងបន្ទាត់។

### B7a. របៀបវាយទិន្នន័យក្នុង IDE ទាំងពីរ (Running programs that read input)

**IntelliJ IDEA:**
1. ចុច **Run** ធម្មតា (▶ ឬ `Shift+F10`)។
2. ផ្ទាំង **Run** នៅខាងក្រោមនឹងបង្ហាញ prompt (`Enter your name:`)។
3. **ចុចក្នុងផ្ទាំង Run** (ដើម្បីឱ្យ cursor នៅទីនោះ) រួចវាយទិន្នន័យ ហើយចុច **Enter**។ ធ្វើដូចគ្នាសម្រាប់ prompt បន្ទាប់។

**VS Code:**
1. ចុច **▶ Run Java** (ឬ **Run** លើបន្ទាត់ `main`)។
2. ដោយលំនាំដើម Java extension បើកកម្មវិធីក្នុងផ្ទាំង **TERMINAL** នៅខាងក្រោម។ **ចុចក្នុង Terminal** រួចវាយទិន្នន័យ ហើយចុច **Enter**។
3. **បើលទ្ធផលបង្ហាញក្នុង "DEBUG CONSOLE" ហើយវាយទិន្នន័យមិនបាន៖** Debug Console មិនទទួលទិន្នន័យបញ្ចូលទេ។ កែការកំណត់ **`java.debug.settings.console`** ទៅជា **`integratedTerminal`** (Settings → ស្វែងរក `java debug console`)។ ឬប្រើវិធីខាងក្រោម។
4. **ជម្រើសមួយទៀត (ទាំងពីរ IDE):** បើក Terminal (VS Code: `` Ctrl+` ``; IntelliJ: ផ្ទាំង **Terminal**) រួចវាយ `javac GreetingInput.java` ហើយ `java GreetingInput`។

> **Teacher notes (not tested in the IDEs):** According to the Java debugger extension's documentation, the default console is `integratedTerminal` and the `internalConsole` (Debug Console) does not support keyboard input. Please confirm this on your VS Code version before class, and check that the extension detects JDK 25. IntelliJ's Run window accepts typed input, but students must click inside it first.

**Common mistakes:**
- ភ្លេច `import java.util.Scanner;` → `cannot find symbol ... class Scanner`។
- សរសេរ `Scanner input = Scanner(System.in);` (ភ្លេច `new`) → `cannot find symbol ... method Scanner(InputStream)`។
- ប្រើវិធីអានមិនត្រូវនឹងប្រភេទ៖ `int age = input.nextDouble();` ឬ `int age = input.nextLine();` → កំហុស compile។
- វាយអត្ថបទ (`abc`) ពេលកម្មវិធីរង់ចាំលេខ → កំហុសពេល run `InputMismatchException` (មើល I2)។
- ភ្លេចបង្ហាញ prompt → អ្នកប្រើមិនដឹងថាត្រូវវាយអ្វី កម្មវិធីដូចជា "គាំង"។
- ចុចក្នុងផ្ទាំងខុស (មិនមែន Run/Terminal) ហើយវាយទិន្នន័យ។
- **ទិន្នន័យទសភាគ និង locale:** ប្រសិនបើកុំព្យូទ័រកំណត់ locale ដែលប្រើ "," ជាសញ្ញាទសភាគ `nextDouble()` អាចមិនទទួល `2.5` (ត្រូវវាយ `2,5`)។ សាកល្បងលើកុំព្យូទ័រមន្ទីរពិសោធន៍មុនថ្នាក់។

---

## B8. The nextLine() Pitfall (បញ្ហាដ៏ល្បីរវាង nextInt() និង nextLine())

**Definition (English):** `nextInt()`, `nextDouble()` and `next()` read a value but **leave the Enter (new-line) character** in the input. A following `nextLine()` then reads the rest of that **same line** — which is empty.

**ការពន្យល់ជាភាសាខ្មែរ:** ពេលអ្នកវាយ `20` ហើយចុច Enter ក្តារចុចបញ្ជូន `20` និង **សញ្ញាចុះបន្ទាត់** ។ `nextInt()` យកតែ `20` ។ សញ្ញាចុះបន្ទាត់នៅសល់ ហើយ `nextLine()` ដែលហៅបន្ទាប់ អានវាភ្លាមៗ ជាបន្ទាត់ទទេ ដូច្នេះ `name` ជាអត្ថបទទទេ ហើយកម្មវិធីមិនបានរង់ចាំឱ្យអ្នកវាយឈ្មោះទេ។

**ឧបមា (Analogy):** អ្នកទទួលភ្ញៀវសួរ "អាយុប៉ុន្មាន?" ហើយកត់យក `20` ប៉ុណ្ណោះ ទុកក្រដាសសំណល់ (សញ្ញា Enter) នៅលើតុ។ ពេលសួរបន្ទាប់ "ឈ្មោះអ្វី?" គាត់ឃើញក្រដាសសំណល់នោះ ហើយគិតថាអ្នកឆ្លើយរួចហើយ (ឆ្លើយទទេ)។

**កូដមានបញ្ហា — `NextLinePitfall.java`:**

```java
// NextLinePitfall.java - a famous Scanner problem (this program has a bug on purpose)
import java.util.Scanner;

public class NextLinePitfall {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);

        System.out.print("Enter your age: ");
        int age = input.nextInt();

        System.out.print("Enter your name: ");
        String name = input.nextLine();   // reads the rest of the age line!

        System.out.println("Age : " + age);
        System.out.println("Name: [" + name + "]");

        input.close();
    }
}
```

**Input:** `20` រួច `Sok Dara` — **លទ្ធផលពិត (សម្គាល់ថាកម្មវិធីមិនរង់ចាំឈ្មោះ!):**

```text
Enter your age: 20
Enter your name: Age : 20
Name: []
```

**កូដដែលបានកែ — `NextLineFixed.java`:**

```java
// NextLineFixed.java - the same program, fixed
import java.util.Scanner;

public class NextLineFixed {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);

        System.out.print("Enter your age: ");
        int age = input.nextInt();
        input.nextLine();                 // throw away the rest of the age line

        System.out.print("Enter your name: ");
        String name = input.nextLine();

        System.out.println("Age : " + age);
        System.out.println("Name: [" + name + "]");

        input.close();
    }
}
```

**Input:** `20` រួច `Sok Dara` — **លទ្ធផល:**

```text
Enter your age: 20
Enter your name: Sok Dara
Age : 20
Name: [Sok Dara]
```

**ពន្យល់:** ដំណោះស្រាយ ២ យ៉ាង៖
1. ហៅ `input.nextLine();` **មួយដងបន្ថែម** ក្រោយ `nextInt()` / `nextDouble()` ដើម្បីលុបសំណល់ (ដូចក្នុង `NextLineFixed`)។
2. **ឬ** សរសេរលំដាប់ឱ្យអានអត្ថបទ (`nextLine()`) **មុន** ហើយអានលេខ (`nextInt()`) ក្រោយ។ (នេះជាវិធីដែល `GreetingInput` ប្រើ។)

**Common mistakes:**
- ភ្លេចថាបញ្ហានេះកើតឡើងតែពេល `nextLine()` មកក្រោយ `nextInt()`/`nextDouble()`/`next()`។
- ហៅ `nextLine()` បន្ថែមខុសកន្លែង។
- ប្រើ `next()` ជំនួស `nextLine()` ហើយបាត់ឈ្មោះពេញ (`Sok Dara` → `Sok`)។

---

## B9. Putting it Together: A Receipt Program (រួមបញ្ចូលគ្នា)

**ការពន្យល់ជាភាសាខ្មែរ:** កម្មវិធីនេះប្រើអ្វីៗទាំងអស់ដែលបានរៀនថ្ងៃនេះ — `Scanner` (`nextLine`, `nextDouble`, `nextInt`), `final` constant, `*` `+` operators, `int * double` និង `printf("%.2f")`។ វាមានរចនាសម្ព័ន្ធដូចម៉ាស៊ីនគិតលេខដែលនិស្សិតនឹងសរសេរក្នុង Exercise 2។

**Complete code — `ReceiptLive.java`:**

```java
// ReceiptLive.java - live-coding program: a small shop receipt
import java.util.Scanner;

public class ReceiptLive {
    public static void main(String[] args) {
        final double TAX_RATE = 0.10;       // 10 percent tax
        Scanner input = new Scanner(System.in);

        System.out.print("Item name: ");
        String item = input.nextLine();

        System.out.print("Unit price ($): ");
        double price = input.nextDouble();

        System.out.print("Quantity: ");
        int quantity = input.nextInt();

        double subtotal = price * quantity;
        double tax = subtotal * TAX_RATE;
        double total = subtotal + tax;

        System.out.println();
        System.out.println("===== RECEIPT =====");
        System.out.println("Item     : " + item);
        System.out.printf("Price    : $%.2f%n", price);
        System.out.println("Quantity : " + quantity);
        System.out.printf("Subtotal : $%.2f%n", subtotal);
        System.out.printf("Tax      : $%.2f%n", tax);
        System.out.printf("Total    : $%.2f%n", total);

        input.close();
    }
}
```

**Input:** `Notebook`, `1.25`, `8`

**Expected console:**

```text
Item name: Notebook
Unit price ($): 1.25
Quantity: 8

===== RECEIPT =====
Item     : Notebook
Price    : $1.25
Quantity : 8
Subtotal : $10.00
Tax      : $1.00
Total    : $11.00
```

**ពន្យល់:**
- `final double TAX_RATE = 0.10;` — ថេរ (Week 2) សម្រាប់អត្រាពន្ធ ១០%។
- `String item = input.nextLine();` ត្រូវបានអានមុនលេខ ដូច្នេះ **មិនមានបញ្ហា nextLine** (B8)។
- `price * quantity` = `1.25 * 8` = `10.0` (`double * int` → `double`)។
- `subtotal * TAX_RATE` = `1.0`; `total` = `11.0`។ `printf("%.2f")` បង្ហាញ `10.00`, `1.00`, `11.00`។
- `System.out.println();` (គ្មានអ្វីក្នុងតង្កៀប) បោះបន្ទាត់ទទេ។

**ទម្លាប់ល្អសម្រាប់កម្មវិធីដែលមាន input:**
1. សួរ (prompt) មុនអាននីមួយៗ ដោយ `print`។
2. ដាក់ឈ្មោះអថេរឱ្យមានន័យ (`unitPrice`, `quantity`)។
3. បែងចែកកម្មវិធីជា ៣ ផ្នែក: **Input → Process (គណនា) → Output**។
4. សាកល្បងដោយតម្លៃដែលអ្នកដឹងចម្លើយជាមុន (ឧ. `1.25 × 8 = 10`)។

---

# I. Troubleshooting (ការដោះស្រាយបញ្ហា)

> All messages below are real output from JDK 25 (`javac` / `java`). IntelliJ IDEA and VS Code show the same compile problems as red underlines; hover over the red text to read the message (wording can differ slightly).

## I1. Compile-time errors

| # | Message (JDK 25) | កូដមានបញ្ហា | មូលហេតុ | វិធីកែ |
|---|---|---|---|---|
| 1 | `cannot find symbol` + `symbol: class Scanner` (២ កំហុស) | `Scanner input = new Scanner(System.in);` | ភ្លេច `import` | ថែម `import java.util.Scanner;` នៅដើមឯកសារ |
| 2 | `cannot find symbol` + `symbol: method Scanner(InputStream)` | `Scanner input = Scanner(System.in);` | ភ្លេច `new` | `new Scanner(System.in)` |
| 3 | `incompatible types: possible lossy conversion from double to int` | `int age = input.nextDouble();` | អាន double ដាក់ក្នុង int | ប្រើ `nextInt()` ឬប្តូរអថេរជា `double` |
| 4 | `incompatible types: String cannot be converted to int` | `int age = input.nextLine();` | `nextLine()` ផ្តល់ String | ប្រើ `nextInt()` |
| 5 | `incompatible types: possible lossy conversion from double to int` | `int total = 2.5 * 4;` | លទ្ធផលជា double | ប្រើ `double total` ឬ cast `(int)` |
| 6 | `bad operand types for binary operator '>'` (String, int) | `"Result: " + 5 > 3` | `+` ភ្ជាប់អត្ថបទមុន | `"Result: " + (5 > 3)` |
| 7 | `bad operand types for binary operator '=='` (String, int) | `"age == 20 : " + age == 20` | ដូចខាងលើ | `"..." + (age == 20)` |
| 8 | `incompatible types: int cannot be converted to boolean` | `boolean b = (age = 20);` | ប្រើ `=` ជំនួស `==` | `(age == 20)` |
| 9 | `bad operand types for binary operator '&&'` (int, int) | `5 && 3` | `&&` ត្រូវការ boolean | `(5 > 0) && (3 > 0)` |
| 10 | `bad operand types for binary operator '<='` (boolean, int) | `50 <= score <= 100` | ប្រៀបធៀបខ្សែសង្វាក់មិនបាន | `score >= 50 && score <= 100` |
| 11 | `')' or ',' expected` | `println("Sum = " + (a + b);` | ភ្លេចបិទតង្កៀប | បិទតង្កៀបឱ្យគ្រប់គូ |

**សារពិត (ជាមួយ `^` ចង្អុលកន្លែង):**

```text
ErrorMissingImport.java:3: error: cannot find symbol
        Scanner input = new Scanner(System.in);
        ^
  symbol:   class Scanner
  location: class ErrorMissingImport
ErrorMissingImport.java:3: error: cannot find symbol
        Scanner input = new Scanner(System.in);
                            ^
  symbol:   class Scanner
  location: class ErrorMissingImport
2 errors
```

```text
ErrorForgotNew.java:5: error: cannot find symbol
        Scanner input = Scanner(System.in);
                        ^
  symbol:   method Scanner(InputStream)
  location: class ErrorForgotNew
1 error
```

```text
ErrorWrongNextMethod.java:6: error: incompatible types: possible lossy conversion from double to int
        int age = input.nextDouble();
                                  ^
1 error
```

```text
ErrorStringToInt.java:6: error: incompatible types: String cannot be converted to int
        int age = input.nextLine();
                                ^
1 error
```

```text
ErrorLossyResult.java:3: error: incompatible types: possible lossy conversion from double to int
        int total = 2.5 * 4;
                        ^
1 error
```

```text
ErrorPlusPrecedence.java:3: error: bad operand types for binary operator '>'
        System.out.println("Result: " + 5 > 3);
                                          ^
  first type:  String
  second type: int
1 error
```

```text
extra/ErrorTextCompare.java:4: error: bad operand types for binary operator '=='
        System.out.println("age == 20 : " + age == 20);
                                                ^
  first type:  String
  second type: int
1 error
```

```text
ErrorAssignNotCompare.java:4: error: incompatible types: int cannot be converted to boolean
        boolean isTwenty = (age = 20);
                                ^
1 error
```

```text
ErrorLogicalOnNumbers.java:3: error: bad operand types for binary operator '&&'
        boolean result = 5 && 3;
                           ^
  first type:  int
  second type: int
1 error
```

```text
extra/ErrorChainCompare.java:4: error: bad operand types for binary operator '<='
        boolean ok = 50 <= score <= 100;
                                 ^
  first type:  boolean
  second type: int
1 error
```

```text
ErrorMissingParen.java:5: error: ')' or ',' expected
        System.out.println("Sum = " + (a + b);
                                             ^
1 error
```

## I2. Runtime errors (កំហុសពេល run)

| កូដ / ស្ថានភាព | សារ (JDK 25) | មូលហេតុ | វិធីកែ |
|---|---|---|---|
| វាយ `abc` ពេល `nextInt()` រង់ចាំលេខ | `java.util.InputMismatchException` | ទិន្នន័យមិនត្រូវប្រភេទ | វាយលេខត្រឹមត្រូវ (Week 14 នឹងរៀនគ្រប់គ្រង) |
| `int` ចែកនឹង `0` | `java.lang.ArithmeticException: / by zero` | ចែកលេខគត់នឹងសូន្យ | កុំបញ្ចូល `0` ក្នុង Week 3 (Week 14) |
| `printf("%d", doubleValue)` | `java.util.IllegalFormatConversionException: d != java.lang.Double` | format មិនត្រូវនឹងប្រភេទ | ប្រើ `%.2f` សម្រាប់ `double` |

> ក្នុងកម្មវិធី Week 3 សារកំហុសពេល run ទាំងនេះបង្ហាញបន្ទាត់ `at ClassName.main(File.java:N)` — **N គឺលេខបន្ទាត់ដែលមានបញ្ហា** ។

សារពិតសម្រាប់ `InputMismatchException` (input: `abc`):

```text
Enter your age: abc
Exception in thread "main" java.util.InputMismatchException
	at java.base/java.util.Scanner.throwFor(Scanner.java:977)
	at java.base/java.util.Scanner.next(Scanner.java:1632)
	at java.base/java.util.Scanner.nextInt(Scanner.java:2297)
	at java.base/java.util.Scanner.nextInt(Scanner.java:2251)
	at RuntimeInputMismatch.main(RuntimeInputMismatch.java:7)
```

សារពិតសម្រាប់ចែកលេខគត់នឹង `0` (`RuntimeDivideByZero.java`):

```text
Exception in thread "main" java.lang.ArithmeticException: / by zero
	at RuntimeDivideByZero.main(RuntimeDivideByZero.java:5)
```

សារពិតសម្រាប់ `printf("%d")` ជាមួយ `double` (`ErrorPrintfMismatch.java`):

```text
GPA: Exception in thread "main" java.util.IllegalFormatConversionException: d != java.lang.Double
	at java.base/java.util.Formatter$FormatSpecifier.failConversion(Formatter.java:4662)
	at java.base/java.util.Formatter$FormatSpecifier.printInteger(Formatter.java:3200)
	at java.base/java.util.Formatter$FormatSpecifier.print(Formatter.java:3155)
	at java.base/java.util.Formatter.format(Formatter.java:2761)
	at java.base/java.io.PrintStream.format(PrintStream.java:1183)
	at java.base/java.io.PrintStream.printf(PrintStream.java:1081)
	at ErrorPrintfMismatch.main(ErrorPrintfMismatch.java:4)
```

## I3. Logical mistakes (កំហុសតក្កវិជ្ជា — កម្មវិធី run បាន តែលទ្ធផលខុស)

| ស្ថានភាព | កូដ | លទ្ធផលខុស | វិធីកែ |
|---|---|---|---|
| Integer division | `double average = (s1 + s2) / 2;` (`s1 = 90`, `s2 = 85`) | `87.0` (ត្រូវ `87.5`) | `(s1 + s2) / 2.0` |
| `nextLine()` ក្រោយ `nextInt()` | មើល B8 | `Name: []` | ហៅ `input.nextLine();` បន្ថែម |
| ភ្ជាប់អត្ថបទជំនួសបូក | `"Total: " + 5 + 3` | `Total: 53` | `"Total: " + (5 + 3)` |
| `x =+ 5` ជំនួស `x += 5` | `x =+ 5;` (`x = 10`) | `5` (ត្រូវ `15`) | `x += 5;` |
| `0.1 + 0.2` | `System.out.println(0.1 + 0.2);` | `0.30000000000000004` | ធម្មតា; បង្ហាញដោយ `printf("%.2f")` |
| `double` ចែកនឹង `0` | `10.0 / 0.0` | `Infinity` (មិនមែន error) | ពិនិត្យតម្លៃ (Week 4) |

សារពិតសម្រាប់ `DoubleDivideByZero.java` (`10.0 / 0.0`, `10.0 % 0.0`, `0.1 + 0.2`):

```text
Infinity
NaN
0.30000000000000004
```

សារពិតសម្រាប់ `LogicMistakeAverage.java`:

```text
Average: 87.0
```

## I4. Problems running programs with input

| បញ្ហា | មូលហេតុ | វិធីកែ |
|---|---|---|
| IntelliJ: វាយមិនចេញ | cursor មិននៅក្នុងផ្ទាំង Run | ចុចក្នុងផ្ទាំង **Run** ហើយវាយ |
| VS Code: វាយទិន្នន័យមិនបាន / កម្មវិធីរង់ចាំគ្មានទីបញ្ចប់ | កំពុងប្រើ Debug Console | ប្តូរ `java.debug.settings.console` ទៅ `integratedTerminal` ឬប្រើ Terminal (`javac` + `java`) |
| កម្មវិធី "គាំង" ហើយមិនបង្ហាញអ្វី | កម្មវិធីរង់ចាំ input តែមិនមាន prompt | ថែម `System.out.print("...")` មុនអាន |
| `nextDouble()` មិនទទួល `2.5` | locale ប្រើ `,` ជាសញ្ញាទសភាគ | វាយ `2,5` ឬកំណត់ locale របស់ម៉ាស៊ីន (គ្រូពិនិត្យមុនថ្នាក់) |
| កម្មវិធីរំលង input ឈ្មោះ | បញ្ហា `nextLine()` (B8) | ហៅ `input.nextLine();` បន្ថែម |

*End of Week 3 Lesson Content.* Continue with `Week-03-Teacher-Guide.md`.

---
*Instructor: Mr. SET YUTH · COMP 3151 Java Programming I · 2026 · Week 3*
