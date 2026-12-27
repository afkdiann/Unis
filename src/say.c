#include <stdio.h>
#include "say.h"

void say(int count, char **args){
    if(count > 1){
        for(char **arg = args + 1; arg < args + count; arg ++){
            printf("%s", *arg);
            if(arg + 1 != args + count){
                printf(" ");
            }
        }
    }
    printf("\n");
}
