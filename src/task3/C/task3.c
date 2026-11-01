#include "task3.h"

void task3(int rows) {
	// Your code here to implement the functionality for task3
	// Empty diamond pattern given number of rows
	for (int i = 1; i <  2 * rows; i++) { //total lines = 2 * row - 1
		int j;
		int left_spaces;
		int gaps;

		if (i <= rows) { // upper-half of the diamond
			j = i;
		}
		else {
			j = 2 * rows - i; // 1..n..1
		}

		left_spaces = 2 * (rows - j); // leading spaces before the first star
		// the top and bottom of the diamond (just left spaces and one star)
		if (j == 1) {
			//inner_loop1
			// Print left spaces
			for (int k = 0; k < left_spaces; k++) {
				printChar(' ');
			}
			printChar('*'); // print the star
		}

		else {
			//inner_loop1 again
			// print left spaces
			for (int k = 0; k < left_spaces; k++) {
				printChar(' ');
			}
			printChar('*'); // print the star
			
			// Print gaps
			gaps = 4 * j - 5;
			//inner_loop2
			for (int k = 0; k < gaps; k++) { 
				printChar(' ');
			}
			printChar('*'); // print the star
		}
		printLn();
 	}
}
