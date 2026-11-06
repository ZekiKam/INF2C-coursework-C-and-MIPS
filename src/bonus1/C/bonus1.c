#include "bonus1.h"

/*
Plan, check for:
- [ high ] 1. Ignore comments (// and /,* *,/) 
- [ low ]  2. Ignore syntax characters inside strings and character literals (e.g. char s = '}' and char *str = "(hello)" )
- [ high ] 3. Check matching (), {} and [] using a stack
- [ high ] 4. Check missing semicolons
- [ mid ]  5. Check basic variable declarations
- [ mid ]  6. Check basic assignment and arithmetic expressions
- [ mid ]  7. Check function declaration and definition structure
- [ mid ]  8. Check if/else syntax
- [ mid ]  9. Check for/while/do-while syntax
*/


// 1. Ignore comments (// and /,* *,/) - copy task6
int remove_comments(const char *input, char *output) {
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

/*
// 2. Ignore syntax characters inside strings and character literals
int remove_syntax_chars(const char *s) {
    //
}
*/

// 3. Check matching brackets (), {}, []
int check_brackets(const char *s) {
    int i = 0;
    
    // use a stack to keep track of bracket pairs
    char stack[BUFFER_SIZE];
    int pointer = 0;
    while (s[i] != '\0') {
        if (s[i] == '(' || s[i] == '{' || s[i] == '[') { // if s[i] == open bracket
            stack[pointer] = s[i]; // Add s[i] to the stack
            pointer++; // increment pointer
        }
        // branch1
        else if (s[i] == ')' || s[i] == '}' || s[i] == ']') { // elif s[i] == close bracket
            if (pointer == 0) { // stack is empty (i.e. there is no opening bracket)
                return 1;
            }
            else { // stack is non-empty (i.e. there is something, but need to check if it's the right type of opening bracket)
                if (s[i] == ')') {
                    // branch2
                    if (stack[pointer-1] != '(') { // is the top item in the stack currently a '('?
                        return 1; // incorrect syntax if not
                    }
                }
                // branch3
                if (s[i] == ']') {
                    // branch4
                    if (stack[pointer-1] != '[') {
                        return 1;
                    }
                }
                // branch5
                if (s[i] == '}') {
                    // branch6
                    if (stack[pointer-1] != '{') {
                        return 1;
                    }
                }
                // pop the opening bracket from the stack by decrementing pointer
                pointer--;
            }
        }
        // other non-bracket chars -> continue next iteration
        i++; // move on to next char
    }
    if (pointer != 0) { // after iterating through the entire file, there is still a bracket left on the stack -> incomplete bracket pair
        return 1; 
    }
    else {
        return 0;
    }
}

// 4. Check missing semicolons
/*
Not every new-line requires a ;
Example of don't require:
if (...) {
    ...
}

Plan:
1. Loop through char by char
2. Look for '\n' which indicates new-line
3. Ignore spaces, tabs and carriage returns
4. Ignore empty lines too
5. If the last non-space char of the line before '\n' is: ;, {, }, : -> valid
6. Otherwise, return 1 for missing a semi-colon
*/
int check_semicolons(const char *s) {
    int i = 0;
    while (1) { 
        // keep looping char by char until the end of file
        if (s[i] == '\0' || s[i] == '\n') { // look for the end of a line or end of file
            // Find the last non-space char of the line before '\n'
            int j = 1;
            char c = '\0'; 
            // inner_while
            while (((i-j) >= 0) && (s[i - j] != '\n')) { // keep searching backwards from the current pos until you reach the previous '\n'
                if (s[i-j] != ' ' && s[i-j] != '\t' && s[i-j] != '\r') { // first non-space char from '\n'
                    c = s[i-j];
                    break; // found the last not-ignorable char of the line 
                }
                j++;
            }
            // branch2
            if (c != '\0') { // ignore empty lines
                // If not empty line: check whether the line has a valid ending 
                if (!(c == ';' || c == ':' || c == '{' || c == '}')) {
                    return 1; // if not, probs missed a semi-colon
                }
            }
        }
        // branch1
        if (s[i] == '\0') { // ensures final line is checked
            break; // stop the infinite loop when reached final line
        }
        i++; // check next char
    }
    return 0;
}

/*
// 5. Check basic variable declarations
int check_variables(const char *s) {
    //
}

// 6. Check basic assignment and arithmetic expressions
int check_expressions(const char *s) {
    //
}

// 7. Check function declaration and definition structure
int check_func_dec(const char *s) {
    //
}

// 8. Check if/else syntax
int check_if_else(const char *s) {
    //
}

// 9. Check for/while/do-while syntax
int check_loops(const char *s) {
    //
}
*/

// Main function
int bonus1(const char *input) {
    /* Add your code here. */
    // A buffer for storing commentless input
    char new_input[BUFFER_SIZE];
    // Remove comments and syntax characters that are inside strings and character literals
    remove_comments(input, new_input);
    // If function 2 implemented, uncomment the two lines below
    //task6(input, no_comment_input);
    // remove_syntax_chars(no_comment_input, new_input);

    // Return 1 and end the program if any checks failed
    if (check_brackets(new_input)) {
        return 1;
    }
    if (check_semicolons(new_input)) {
         return 1;
    }

    /*
    if (check_variables(new_input)) {
        return 1;
    }
    if (check_expressions(new_input)) {
        return 1;
    }
    if (check_func_dec(new_input)) {
        return 1;
    }
    if (check_if_else(new_input)) {
        return 1;
    }
    if (check_loops(new_input)) {
        return 1;
    }
    */

    // Return 0 if pass all checks
    return 0;    
}
