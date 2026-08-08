# Systems Programming: Kernel, Hypervisor, Security, Performance

From-scratch implementations in C covering the full stack of low-level engineering: kernel internals, memory management, concurrency, virtualization, security hardening, and performance.

Built module by module. Each one has clean code, tests, and documentation.

---

## What is Here

### 01 - Data Structures and Algorithms
**Status:** working on linked list

Linked lists, hash tables, trees, heaps, graphs, sorting, searching.

---

### 02 - Memory Management
**Status:** not started yet

Page allocators, buddy systems, slabs, page tables, demand paging.

---

### 03 - Concurrency
**Status:** not started yet

Spinlocks, mutexes, RCU, memory ordering, lock-free structures.

---

### 04 - Kernel Development
**Status:** not started yet

Boot, interrupts, scheduling, memory, syscalls, VFS.

---

### 05 - Virtualization
**Status:** not started yet

VT-x/SVM, VMCS, VM exits, EPT/NPT, guest memory, vCPUs.

---

### 06 - Security Hardening
**Status:** not started yet

Stack protection, KASLR, W^X, safe parsing, fuzzing.

---

### 07 - Testing and Experiments
**Status:** not started yet

QEMU tests, benchmarks, stress tests, debugging.

---

## Build and Run

```bash
git clone git@github.com:medelkadiri/systems-prep.git
cd systems-prep/01-foundational-data-structures-and-algorithms/linked-list
make
make test
```

Each module is self-contained with its own Makefile and README.

---

## Layout

```
01-foundational-data-structures-and-algorithms/
02-memory-management-and-virtual-memory/
03-concurrency-and-lock-free-programming/
04-operating-system-kernel-development/
05-hypervisor-and-virtualization-development/
06-kernel-security-hardening/
07-integration-tests-and-system-experiments/
docs/        Design documents, notes, references
scripts/     Build and test automation
tools/       Debugging and inspection utilities
```

---

## Contributing

Found a bug or want to improve something, open an issue or PR.

## License

MIT
