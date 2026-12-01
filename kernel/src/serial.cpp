#include "serial.hpp"
#include <stdint.h>
static inline void outb(uint16_t p,uint8_t v){asm volatile("outb %0,%1"::"a"(v),"Nd"(p));}
static inline uint8_t inb(uint16_t p){uint8_t v;asm volatile("inb %1,%0":"=a"(v):"Nd"(p));return v;}
namespace serial {
void init(){outb(0x3f9,0);outb(0x3fb,0x80);outb(0x3f8,3);outb(0x3f9,0);outb(0x3fb,3);outb(0x3fa,0xc7);outb(0x3fc,0x0b);}
void write(const char*s){if(!s)return;while(*s){while(!(inb(0x3fd)&0x20))asm volatile("pause");outb(0x3f8,(uint8_t)*s++);}}
void line(const char*s){write(s);write("\r\n");}
}
