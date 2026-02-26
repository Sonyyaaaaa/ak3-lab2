/* Скрипт лінкера.
 * Розміщення памʼяті.
 */
MEMORY
{
  FLASH ( rx ) : ORIGIN = 0x08000000, LENGTH = 1M /* Код у Flash */
  RAM   ( rxw ) : ORIGIN = 0x20000000, LENGTH = 128K /* Дані у RAM */
}

/* Верх стека, кінець RAM */
__stack_start = ORIGIN(RAM) + LENGTH(RAM);

