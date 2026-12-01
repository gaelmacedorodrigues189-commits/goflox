#include "serial.hpp"
extern "C" [[noreturn]] void kernel_main(){
 serial::init();
 serial::line("================================");
 serial::line("       GOFLOX OS x86_64");
 serial::line("================================");
 serial::line("[OK] Kernel C++ freestanding");
 serial::line("[OK] Console serial COM1");
 serial::line("[INFO] Sistema independente");
 serial::line("[TODO] Boot protocol Limine oficial");
 serial::line("[TODO] GDT/IDT, memoria, drivers, processos");
 for(;;) asm volatile("hlt");
}
