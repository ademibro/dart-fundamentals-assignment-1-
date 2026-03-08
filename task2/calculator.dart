// Task 2: Async Calculator App 
import 'dart:async';

// Named constant for delay - 1500ms
const Duration delay = Duration(milliseconds: 1500);

void main() async {
  print('=' * 60);
  print('       ASYNC CALCULATOR APP ');
  print('=' * 60);
  
  // Create calculator
  var calc = Calculator('AsynccCalc');
  
  // Run operations
  await calc.runOperations();
}

// Immutable task class
class Task {
  final double a;
  final double b;
  final String op;
  
  const Task(this.a, this.b, this.op);
  String toString() => '$op($a, $b)';
}

// Calculator class
class Calculator {
  final String name;
  
  Calculator(this.name);
  
  // Pure arithmetic functions
  double add(double a, double b) => a + b;
  double sub(double a, double b) => a - b;
  double mul(double a, double b) => a * b;
  
  double div(double a, double b) {
    if (b == 0) throw ArgumentError('Cannot divide by zero');
    return a / b;
  }
  
  // Async computation with 1500ms delay AFTER calculation
  Future<double> compute(Task task) async {
    double result;
    
    switch (task.op) {
      case 'add': result = add(task.a, task.b); break;
      case 'sub': result = sub(task.a, task.b); break;
      case 'mul': result = mul(task.a, task.b); break;
      case 'div': result = div(task.a, task.b); break;
      default: throw ArgumentError('Unknown op: ${task.op}');
    }
    
    await Future.delayed(delay); // 1500ms delay
    return result;
  }
  
  // Run operation with error handling
  Future<void> runTask(Task task) async {
    try {
      print('⏳ Calculating: $task');
      double res = await compute(task);
      print('✅ Result: $task = $res\n');
    } catch (e) {
      print('❌ Error: $e\n');
    }
  }
  
  // Run all operations
  Future<void> runOperations() async {
    print('\n🔷 $name');
    print('-' * 40);
    
    var tasks = [
      Task(10, 5, 'add'),
      Task(10, 5, 'sub'),
      Task(10, 5, 'mul'),
      Task(10, 2, 'div'),
      Task(10, 0, 'div'),  // Error
      Task(15, 3, 'div'),
      Task(8, 2, 'pow'),   // Error
    ];
    
    for (var t in tasks) {
      await runTask(t);
    }
  }
}