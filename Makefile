PATH := $(HOME)/xenon/bin/:$(PATH)

HvxShadowBoot.bin: HvxShadowBoot.asm
	xenon-as HvxShadowBoot.asm -o HvxShadowBoot.o
	xenon-objcopy -O binary HvxShadowBoot.o HvxShadowBoot.bin

clean:
	rm -f *.bin *.o

.PHONY: clean
