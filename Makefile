CXX ?= x86_64-elf-g++
LD ?= x86_64-elf-ld
CXXFLAGS := -std=c++20 -O2 -Wall -Wextra -ffreestanding -fno-exceptions -fno-rtti -fno-stack-protector -fno-pic -fno-pie -m64 -mno-red-zone -mcmodel=kernel -Ikernel/include
LDFLAGS := -nostdlib -static -z max-page-size=0x1000 -T boot/linker.ld
BUILD := build
.PHONY: all kernel iso run clean
all: kernel
$(BUILD):
	mkdir -p $(BUILD)
$(BUILD)/kernel.o: kernel/src/kernel.cpp kernel/include/serial.hpp | $(BUILD)
	$(CXX) $(CXXFLAGS) -c $< -o $@
$(BUILD)/serial.o: kernel/src/serial.cpp kernel/include/serial.hpp | $(BUILD)
	$(CXX) $(CXXFLAGS) -c $< -o $@
kernel: $(BUILD)/kernel.elf
$(BUILD)/kernel.elf: $(BUILD)/kernel.o $(BUILD)/serial.o boot/linker.ld
	$(LD) $(LDFLAGS) $(BUILD)/kernel.o $(BUILD)/serial.o -o $@
iso: kernel
	@test -n "$(LIMINE_DIR)" || (echo "Defina LIMINE_DIR"; exit 1)
	@mkdir -p $(BUILD)/iso/boot/limine
	cp $(BUILD)/kernel.elf $(BUILD)/iso/boot/kernel.elf
	cp grub/limine.conf $(BUILD)/iso/boot/limine/limine.conf
	cp $(LIMINE_DIR)/limine-bios.sys $(BUILD)/iso/boot/limine/
	cp $(LIMINE_DIR)/limine-bios-cd.bin $(BUILD)/iso/boot/limine/
	cp $(LIMINE_DIR)/limine-uefi-cd.bin $(BUILD)/iso/boot/limine/
	xorriso -as mkisofs -R -r -J -b boot/limine/limine-bios-cd.bin -no-emul-boot -boot-load-size 4 -boot-info-table --efi-boot boot/limine/limine-uefi-cd.bin -efi-boot-part --efi-boot-image --protective-msdos-label $(BUILD)/iso -o $(BUILD)/goflox.iso
	$(LIMINE_DIR)/limine bios-install $(BUILD)/goflox.iso
run: iso
	qemu-system-x86_64 -m 512M -cdrom $(BUILD)/goflox.iso -serial stdio -no-reboot -no-shutdown
clean:
	rm -rf $(BUILD)
