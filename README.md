# Systems, Kernel, Hypervisor & Security

From-scratch implementations in C covering data structures, memory management, concurrency, kernel development, hypervisor internals, and security hardening.

Each module is self-contained with its own README, Makefile, and tests.

## What's Inside

01-foundational-data-structures-and-algorithms/
    Arrays, linked lists, hash tables, trees, heaps, graphs, sorting, searching.

02-memory-management-and-virtual-memory/
    Physical page allocators, buddy systems, slab allocators, page-table walkers,
    virtual address space management, demand paging.

03-concurrency-and-lock-free-programming/
    Spinlocks, mutexes, condition variables, RCU patterns, memory barriers,
    lock-free queues, hazard pointers, atomic reference counting.

04-operating-system-kernel-development/
    Freestanding kernel: boot, GDT/IDT, interrupts, timer, memory manager,
    scheduler, system calls, VFS layer.

05-hypervisor-and-virtualization-development/
    VMXON/VMXOFF, VMCS, VM-exit handling, EPT, guest memory isolation,
    virtual devices, vCPU management.

06-kernel-security-hardening/
    Stack canaries, KASLR, W^X, safe arithmetic, hardened allocators,
    input validation, coverage-guided fuzzing.

07-integration-tests-and-system-experiments/
    End-to-end tests, QEMU boot tests, benchmarks, leak detection, stress tests.

docs/         Design docs, learning notes, security notes, references.
scripts/      Build, test, QEMU, and formatting automation.
tools/        Host-side debugging and inspection utilities.

## Getting Started

git clone git@github.com:medelkadiri/systems-prep.git
cd systems-prep/01-foundational-data-structures-and-algorithms
make
make test

## Contributing

Issues and PRs welcome.

## License

MIT
