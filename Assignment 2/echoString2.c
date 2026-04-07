#include <stdio.h>
#include <unistd.h>
#include <string.h>

int main(void)
{
  char aString[200];
  char *stringPtr = aString;

  write(STDOUT_FILENO, "Enter a text string: ",
        strlen("Enter a text string: "));

  read(STDIN_FILENO, stringPtr, 1);
  while (*stringPtr != '\n')
  {
    stringPtr++;
    read(STDIN_FILENO, stringPtr, 1);
  }
  *stringPtr = '\0';

  printf("You entered:\n%s\n", aString);

  return 0;
}
