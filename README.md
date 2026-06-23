# Assembly Language Final Assignment

A collection of 16-bit x86 assembly language programs from a Computer Organization and Assembly Language final assignment. The programs use DOS interrupt services and MASM/TASM-style syntax.

## Contents

```text
.
├── PART-1/
├── PART-2/
├── PART-3/
├── PART-4/
├── PART-5/
├── PART-6/
├── PART-7/
└── PART-8/
```

The repository contains 32 assembly source files covering small console programs, loops, conditional logic, arithmetic routines, and reusable procedures.

## Topics Practiced

- DOS interrupt `int 21h` input/output
- Registers and stack usage
- Conditional jumps and loops
- Arithmetic operations
- Procedure definitions and calls
- Decimal output routine implementation
- Multi-part assembly assignment structure

## Run

These programs are intended for a 16-bit DOS assembly environment such as MASM/TASM in DOSBox or a compatible emulator.

Typical MASM-style workflow:

```text
masm PART-1\p1.asm;
link p1.obj;
p1.exe
```

Typical TASM-style workflow:

```text
tasm PART-1\p1.asm
tlink p1.obj
p1.exe
```

## Notes

- Source files are organized exactly by assignment part.
- Assignment archives, generated files, screenshots, and documents are excluded so the repository stays focused on source code.
