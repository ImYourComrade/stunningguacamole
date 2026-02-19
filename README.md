# Lab 1

## Compile
print_hello.s: gcc -nostdlib -no-pie print_hello.s -o hello ./hello
task_1.s: gcc -no-pie task_1.s print_ram.c -o task1
task_2.s: gcc -no-pie task_2.s print_ram.c -o task2
task_3.s: gcc -no-pie task_3.s print_ram.c -o task3
task_4.s: gcc -no-pie task_4.s print_ram.c -o task4

## Run
./hello
./task1
./task2
./task3
./task4
