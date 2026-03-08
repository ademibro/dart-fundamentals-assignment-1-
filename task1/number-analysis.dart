// Task 1: Number Analysis App Style)
void main() {
  print('=' * 60);
  print('           NUMBER ANALYSIS APP');
  print('=' * 60);
  
  // List of integers to analyze
  List<int> numbers = [34, -7, 89, 12, -45, 67, 3, 100, -2, 55];
  
  // Run analysis
  analyzeNumbers(numbers);
  
  // Test empty list
  print('\n' + '🧪' * 20);
  print('         TESTING EMPTY LIST');
  print('🧪' * 20);
  analyzeNumbers([]);
}

// Enum for operation types
enum Operation { max, min, sum }

// Main analysis function
void analyzeNumbers(List<int> data) {
  if (data.isEmpty) {
    print('\n⚠️  List is empty. Cannot perform analysis.');
    return;
  }
  
  // Get results using unified function
  int maxVal = processList(data, Operation.max);
  int minVal = processList(data, Operation.min);
  int sumVal = processList(data, Operation.sum);
  double avgVal = sumVal / data.length;
  
  // Display results
  print('\n' + '📊' * 15);
  print('      ANALYSIS RESULTS');
  print('📊' * 15);
  print('Numbers: $data');
  print('-' * 30);
  print('Maximum : $maxVal');
  print('Minimum : $minVal');
  print('Sum     : $sumVal');
  print('Average : ${avgVal.toStringAsFixed(2)}');
  print('Count   : ${data.length}');
  print('📊' * 15);
  
  // Demonstrate loops (required for Q4)
  demonstrateLoops(data);
}

// Unified processing function
int processList(List<int> list, Operation op) {
  int result = list[0];
  
  if (op == Operation.max) {
    for (int i = 1; i < list.length; i++) {
      if (list[i] > result) result = list[i];
    }
  } else if (op == Operation.min) {
    for (int i = 1; i < list.length; i++) {
      if (list[i] < result) result = list[i];
    }
  } else if (op == Operation.sum) {
    for (int i = 1; i < list.length; i++) {
      result += list[i];
    }
  }
  
  return result;
}

// Demonstrate loop types (required for Q4)
void demonstrateLoops(List<int> list) {
  print('\n🔄 LOOP DEMONSTRATION');
  print('-' * 40);
  
  // Traditional for loop
  print('1. Traditional for loop (with index):');
  for (int i = 0; i < 3 && i < list.length; i++) {
    print('   list[$i] = ${list[i]}');
  }
  
  // For-in loop
  print('\n2. For-in loop (values only):');
  int count = 0;
  for (int val in list) {
    if (count < 3) {
      print('   value: $val');
      count++;
    }
  }
}