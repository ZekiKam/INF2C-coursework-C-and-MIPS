#include "task4.h"

//return 0 if identical, 1 otherwise

// Find length of a string
int find_len(const char *s) {
	int l = 0;
	while(s[l]) {
		l++;
	}
	return l;
}

// str1 and str2 are pointers
int task4(const char *str1, const char *str2) {
	// Your code here
	// Compare char by char
	int l1 = find_len(str1);
	int l2 = find_len(str2);
	if (l1 != l2) {
		return 1; //diff length return 1
	}
	int i = 0;
	while (i < l1) {
		if (str1[i] != str2[i]) {
			return 1; //any different char return 1
		}
		i++;
	}
	return 0; //all char the same return 0
}
