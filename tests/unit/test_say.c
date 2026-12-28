#include <criterion/criterion.h>
#include <criterion/redirect.h>
#include "../../src/say.h"

void redirect_output(void){
    cr_redirect_stdout();
    cr_redirect_stderr();
}

Test(say, test_say_no_arg, .init=redirect_output){
    say(1, NULL);
    fflush(stdout);
    cr_assert_stdout_eq_str("\n");
}

Test(say, test_say_one_arg, .init=redirect_output){
    char *args[] = {"./say", "hello"};

    say(2, args);
    fflush(stdout);
    cr_assert_stdout_eq_str("hello\n");
}

Test(say, test_say_two_args, .init=redirect_output){
    char *args[] = {"./say", "hello", "world!"};

    say(3, args);
    fflush(stdout);
    cr_assert_stdout_eq_str("hello world!\n");
}
