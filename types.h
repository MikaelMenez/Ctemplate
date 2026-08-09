#ifndef RUST_TYPES_H
#define RUST_TYPES_H

/*
 * Redefinição de tipos em C para nomes equivalentes em Rust.
 * Esta versão não utiliza bibliotecas externas (como <stdint.h>).
 * Nota: Os tamanhos assumidos abaixo são válidos para a maioria das
 * arquiteturas modernas (LP64).
 */

typedef signed char i8;
typedef unsigned char u8;
typedef signed short i16;
typedef unsigned short u16;
typedef signed int i32;
typedef unsigned int u32;
typedef signed long long i64;
typedef unsigned long long u64;

/* Em sistemas 64-bit, long é 8 bytes */
typedef signed long isize;
typedef unsigned long usize;

typedef float f32;
typedef double f64;

/* Como não podemos usar stdbool.h, definimos um tipo booleano simples */
typedef unsigned char boolean;
#define True 1
#define False 0

#endif // RUST_TYPES_H
