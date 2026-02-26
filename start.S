.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global reset_handler

.type vtable, %object
vtable:
  .word __stack_start // Верхівка стека
  .word reset_handler+1 // Обробник скидання (Thumb)
.size vtable, .-vtable

reset_handler:
  ldr r0, =__stack_start // Завантажити адресу вершини стека
  mov sp, r0 // Ініціалізувати SP
  bl  lab1 // Виклик lab1, результат у r0

halt:
  b halt // Нескінченний цикл
