#include "task6.h"

/*
----- Psuedocode ------
FOR every character [i] in input file:

	IF comment == 0 (not inside comment):
		IF current chars are // (check i and i+1):
			comment = 1 
			skip both chars

		ElIF current chars are /,* (check i and i+1:
			comment = 2
			skip both chars
		
		ELSE:
			write current char [i] to output
	
	ELIF comment == 1 (inside line comment):
		IF current char is \n:
			comment = 0 (reached the end of a line comment, so reset to not inside comment)
			write newline to output
		
		ELSE:
			skip current char
	
	ELIF comment == 2 (inside block comment):
		IF current chars are *,/ (check i and i+1):
			comment = 0
			skip both chars
		
		ELSE:
			skip current char
*/

int task6(const char *input, char *output) {
	// Your code here
	// Copy input to output with all comments removed

	int comment = 0; // not inside a comment = 0; inside a line comment = 1; inside a block comment = 2
	int output_index = 0; // for writing to output file
	int i = 0; // counter for looping through input file char by char

	while (input[i] != '\0') {// while current char is not NUL

		if (comment == 0) {
			// Start of a line comment
			if ((input[i] == '/') && (input[i+1] == '/')) {
				// branch1 in MIPS
				comment = 1;
				i += 2; // advance i past the second char so it doesn't get checked again
			}

			// Start of a block comment
			else if ((input[i] == '/') && (input[i+1] == '*')) {
				output[output_index] = ' '; // insert a space when detected the beginning of a block comment
				// so that e.g. int/**/x = 1 will result in int x = 1 instead of intx = 1
				output_index++;
				// branch2 in MIPS
				comment = 2;
				i += 2; // advance i past the second char so it doesn't get checked again
			}
			
			// In the middle of a comment
			else {
				output[output_index] = input[i];
				i++;
				output_index++;
			}
		}

		// Inside line comment
		else if (comment == 1) {
			// Reached the end of a line comment
			if (input[i] == '\n') {
				// branch 3
				comment = 0;
				output[output_index] = input[i];
				output_index++;
			}
			i++;
		}

		// Inside block comment
		else if (comment == 2) { 
			if ((input[i] == '*') && (input[i+1] == '/')) {
				/// branch 4
				comment = 0;
				i += 2; // advance i past the second char so it doesn't get checked again
			}
			else {
				i++;
			}
		}
	}
	// NUL-terminated result and return its byte length
	output[output_index] = '\0';
	return output_index;
}