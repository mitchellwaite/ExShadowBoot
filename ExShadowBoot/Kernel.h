#pragma once
#include <xtl.h>

#ifdef __cplusplus
extern "C" {
#endif

// ULONG DbgPrint(PCSTR Format, ...);
#define DbgPrint(...)

typedef struct _XBOX_HARDWARE_INFO {
	DWORD Flags;
	BYTE NumberOfProcessors;
	BYTE PCIBridgeRevisionID;
	BYTE Reserved[6];
	WORD BldrMagic;
	WORD BldrFlags;
} XBOX_HARDWARE_INFO, *PXBOX_HARDWARE_INFO;

extern PXBOX_HARDWARE_INFO XboxHardwareInfo;

ULONG MmGetPhysicalAddress(PVOID VirtualAddress);

PVOID MmAllocatePhysicalMemoryEx(ULONG Region, ULONG Size, ULONG Protect, ULONG MinAddress, ULONG MaxAddress, ULONG Alignment);

typedef struct _KDPC {
    SHORT Type;
    BYTE InsertedNumber;
    BYTE TargetNumber;
    LIST_ENTRY DpcListEntry;
    PVOID DeferredRoutine;
    PVOID DeferredContext;
    PVOID SystemArgument1;
    PVOID SystemArgument2;
} KDPC, *PKDPC;

VOID KeInitializeDpc(KDPC *Dpc, PVOID DeferredRoutine, PVOID DeferredContext);

BOOL KeInsertQueueDpc(KDPC *Dpc, PVOID SystemArgument1, PVOID SystemArgument2);

VOID KeRetireDpcList(VOID);

BYTE KeRaiseIrql(BYTE NewIrql);

BYTE KeRaiseIrqlToDpcLevel(VOID);

VOID KfLowerIrql(BYTE Irql);

#ifdef __cplusplus
}
#endif