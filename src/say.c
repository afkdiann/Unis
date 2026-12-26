#include <stdio.h>
#include "say.h"

void say(int count, char **args){
    for(char **arg = args + 1; arg < args + count; arg ++){
        printf("%s ", *arg);
    }
    printf("\n");
}
