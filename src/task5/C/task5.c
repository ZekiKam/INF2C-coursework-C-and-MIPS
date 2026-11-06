#include "task5.h"

// Find length of a string
int find_len(const char *s) {
	int l = 0;
	while(s[l]) {
		l++;
	}
	return l;
}

int task5(const char *str1, const char *str2) {
	// Your code here
	int l1 = find_len(str1);
	int l2 = find_len(str2);
	int count = 0;

	// If pattern is empty: no matches
	if (l2 == 0) {
		return 0;
	}

	// Count the number of occurrences of str2 in str1
	for (int i=0; i < (l1-l2+1); i++) {
		int match = 1; // True

		for (int j=0; j < l2; j++) {
			if (str1[i+j] != str2[j]) {
				match = 0; // False
				break;
			}
		}

		if (match == 1) {
			count++; 
		}
	}
	return count;
}
