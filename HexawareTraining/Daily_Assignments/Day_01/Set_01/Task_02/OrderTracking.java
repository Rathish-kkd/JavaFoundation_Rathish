Task 02 - Sorting Trace
Input: [100, 200, 300, 400, 500]

Order: Descending
1. Bubble Sort
Swap if the left element is smaller than the right element.

Pass 1:
100 200 300 400 500
200 100 300 400 500
200 300 100 400 500
200 300 400 100 500
200 300 400 500 100
100 is fixed.

Pass 2:
200 300 400 500 100
300 200 400 500 100
300 400 200 500 100
300 400 500 200 100
200 is fixed.

Pass 3:
300 400 500 200 100
400 300 500 200 100
400 500 300 200 100
300 is fixed.

After pass 4: [500, 400, 300, 200, 100]
2. Merge Sort
Split the array and merge in descending order.
       [100, 200, 300, 400, 500]
             /             \
    [100, 200, 300]      [400, 500]
        /      \          /     \
   [100, 200] [300]    [400]   [500]
      /   \
   [100] [200]
Merge 1: [100] + [200]
      -> [200, 100]

Merge 2: [200, 100] + [300]
      -> [300, 200, 100]

Merge 3: [400] + [500]
      -> [500, 400]

Final merge:
[300, 200, 100] + [500, 400]
      -> [500, 400, 300, 200, 100]
3. Built-in Sort
Input         : 100 200 300 400 500
Arrays.sort() : 100 200 300 400 500
Reverse       : 500 400 300 200 100

4. Comparison
Algorithm	Time	
Bubble Sort	O(n²)	
Merge Sort	O(n log n)
Built-in Sort	O(n log n) 

All three give the same result. For 10,000 records, bubble sort needs 49,995,000 comparisons. Merge sort scales better, while built-in sort is optimized and easy to use.
