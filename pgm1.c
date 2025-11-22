#include<stdio.h>
void selectionSort(int arr[], int n) { 
int i, j, minIndex, temp; 
// Loop over each element in the array 
for (i = 0; i < n-1; i++) { 
// Assume the current element is the minimum 
minIndex = i; 
// Find the minimum element in the remaining unsorted part of the  
array 
for (j = i+1; j < n; j++) { 
if (arr[j] < arr[minIndex]) { 
minIndex = j; 
} 
} 
// Swap the found minimum element with the first element of the  
unsorted part 
if (minIndex != i) { 
temp = arr[i]; 
arr[i] = arr[minIndex]; 
arr[minIndex] = temp; 
} 
} 
} 
void printArray(int arr[], int n) { 
for (int i = 0; i < n; i++) { 

printf("%d ", arr[i]); 
} 
printf("\n"); 
} 
int main() { 
int n; 
// Get the number of elements 
printf("Enter the number of elements: "); 
scanf("%d", &n); 
int arr[n]; 
// Get the array elements 
printf("Enter the elements of the array:\n"); 
for (int i = 0; i < n; i++) { 
scanf("%d", &arr[i]); 
} 
// Call the selection sort function 
selectionSort(arr, n); 
// Print the sorted array 
printf("Sorted array: \n"); 
printArray(arr, n); 
return 0; 
}


