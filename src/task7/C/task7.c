#include "task7.h"

// Find length of a string
int find_len(const char *s) {
	int l = 0;
	while(s[l]) {
		l++;
	}
	return l;
}

int task7(const char *input, char *output) {
	// Your code here
	// Copy the first longest substring of input with no repeating characters to output
	
	// output = the longest sub-string found so far
 	// current_substring = current sub-string we're building
	char current_substring[BUFFER_SIZE] = ""; 
	int i = 0;
	int current_substring_len = 0;
	int output_len = 0;
	output[0] = '\0'; // output is a C string, use for finding length later

	while (input[i] != '\0') {  // for each char in input
		int appeared = 0; // False

		int j = 0;
		while (current_substring[j] != '\0') {
			if (input[i] == current_substring[j]) {
				appeared = 1; // True
				break;
			}
			j++; 
		}

		if (appeared == 1) { // if current input char is repeated in current_substring
			// remove chars in current_substring up to and including the repeated char 
			// but keep the repeated char i because that'll be the beginning of the next current_substring
			int removed_chars = j + 1;
			for (int k = 0; k <= current_substring_len - removed_chars; k++) {
				current_substring[k] = current_substring[k + removed_chars];
			}
			current_substring_len -= removed_chars;
		}
		// add the current input char to current_substring
		current_substring[current_substring_len] = input[i];
		current_substring_len++;
		current_substring[current_substring_len] = '\0';

		// save the longest substring to output
		if (current_substring_len > output_len) {
			for (int x = 0; x <= current_substring_len; x++) {
				output[x] = current_substring[x];
			}
			output_len = current_substring_len;
		}
		i++;
	}
	return find_len(output);
}
