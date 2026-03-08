# Dart Fundamentals Assignment 

**Name:** Adem Yibre
**Student ID:** ATE/9662/15
**Course:** Mobile Application

---

## 📋 Overview

this document implements 
- **Pure functions** with no side effects
- **Enum types** for type-safe operations
- **Function composition** (reusing simpler functions)
- **Immutable data** where possible
- **Separation of pure computation from effects**

The functional paradigm focuses on *what* the program does rather than *how* it does it, leading to code that is more predictable, testable, and easier to reason about.

---

## 📁 Repository Structure
---
```
dart-fundamentals-assignment/
├── task1/
│ └── number_analysis.dart # Number Analysis App
├── task2/
│ └── calculator_app.dart # Async Calculator App
├── reflection.md # Answers to Q1-Q10
└── README.md # This file
```
---

## 🎯 Task 1: Number Analysis App

The program analyzes a list of 10 integers with both positive and negative values:
```dart
List<int> numbers = [34, -7, 89, 12, -45, 67, 3, 100, -2, 55];
```
Key Features
Enum for Type Safety

```dart
enum Operation { max, min, sum }
```
Unified Processing Function

```dart
int processList(List<int> list, Operation op) {
  int result = list[0];
  for (int i = 1; i < list.length; i++) {
    if (op == Operation.max && list[i] > result) result = list[i];
    else if (op == Operation.min && list[i] < result) result = list[i];
    else if (op == Operation.sum) result += list[i];
  }
  return result;
}
```
Function Composition

```dart
int sumVal = processList(data, Operation.sum);
double avgVal = sumVal / data.length;  // Average reuses sum
```
Loop Demonstration (for Q4)

```dart
// Traditional for loop (with index)
for (int i = 0; i < 3; i++) print('list[$i] = ${list[i]}');

// For-in loop (values only)
for (int val in list.take(3)) print('value: $val');
```
Empty List Handling

```dart
if (data.isEmpty) {
  print('⚠️ List empty. Cannot analyze.');
  return;
}
```
---
Sample Output
```
📊 ANALYSIS RESULTS
Numbers: [34, -7, 89, 12, -45, 67, 3, 100, -2, 55]
Maximum : 100 | Minimum : -45 | Sum : 306 | Average : 30.60

🔄 LOOP DEMONSTRATION
Traditional for: list[0]=34, list[1]=-7, list[2]=89
For-in: value=34, value=-7, value=89
```
---
🧮 Task 2: Async Calculator App
Key Features
Immutable Task Class

```dart
class Task {
  final double a, b; final String op;
  const Task(this.a, this.b, this.op);
}
```
---
Pure Arithmetic Functions

```dart
double add(double a, double b) => a + b;
double sub(double a, double b) => a - b;
double mul(double a, double b) => a * b;
double div(double a, double b) {
  if (b == 0) throw ArgumentError('Cannot divide by zero');
  return a / b;
}
```
---
1500ms Delay AFTER Calculation (core requirement)

```dart
Future<double> compute(Task task) async {
  double result;
  switch (task.op) {
    case 'add': result = add(task.a, task.b); break;
    case 'sub': result = sub(task.a, task.b); break;
    case 'mul': result = mul(task.a, task.b); break;
    case 'div': result = div(task.a, task.b); break;
    default: throw ArgumentError('Unknown op: ${task.op}');
  }
  await Future.delayed(Duration(milliseconds: 1500)); // 1.5s delay
  return result;
}
```
---
Error Handling with try-catch

```dart
try {
  double res = await compute(task);
  print('✅ Result: $task = $res');
} catch (e) {
  print('❌ Error: $e'); // Friendly message, program continues
}
```
---
Seven Test Operations

```dart
var tasks = [
  Task(10, 5, 'add'), Task(10, 5, 'sub'), Task(10, 5, 'mul'),
  Task(10, 2, 'div'), Task(10, 0, 'div'), // Error
  Task(15, 3, 'div'), Task(8, 2, 'pow')   // Error
];
```
5 successes × 1500ms = 7500ms total delay

2 errors (immediate, no delay)

---
Sample Output
```
⏳ add(10,5) → ✅ 15.0 [1500ms]
⏳ sub(10,5) → ✅ 5.0  [1500ms]
⏳ mul(10,5) → ✅ 50.0 [1500ms]
⏳ div(10,2) → ✅ 5.0  [1500ms]
⏳ div(10,0) → ❌ Cannot divide by zero
⏳ div(15,3) → ✅ 5.0  [1500ms]
⏳ pow(8,2)  → ❌ Unknown op: pow
```
---

Requirements Met
Task 1
`List<int>` with 8+ numbers (positive and negative) ✓

`findMax()` with manual loop (via processList) ✓

`findMin()` with manual loop (via processList) ✓

`calculateSum()` with manual loop (via processList) ✓

`calculateAverage()` reuses sum ✓

Empty list handling with message ✓

Loop demonstration (traditional vs for-in) ✓
---
Task 2
Calculator class with name property ✓

`add()`, `sub()`, `mul()`, `div() `methods ✓

`div()` throws ArgumentError on zero ✓

`computeAsync()` returns Future<double> ✓

Switch statement for operation selection ✓

Future.delayed(1500ms) after calculation ✓

try-catch error handling with friendly messages ✓

`main()async` with 7 operations (including errors) ✓

---
## 🚀 How to Run in DartPad
Open dartpad.dev

Select "Dart" (not Flutter)

Copy/paste the code

Click "Run"

Task 2 will show a 1.5 second pause between each successful operation.
