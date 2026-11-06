// changing this file is not required for the coursework, only change if you
// know what you are doing feel free to change the body of the function in
// respective ".c" file
#ifndef BONUS1_H
#define BONUS1_H
#include "libio.h"
/* Return 0 for valid syntax, 1 for a syntax error. */
int bonus1(const char *input);

// Individual syntax checking functions
int check_brackets(const char *s);
int check_semicolons(const char *s);

/*
int check_variables(const char *s);
int check_expressions(const char *s); 
int check_func_dec(const char *s);
int check_if_else(const char *s);
int check_loops(const char *s);
*/

#endif
