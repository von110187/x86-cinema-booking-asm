# MBO Cinema Booking System — x86 Assembly (DOS)

> Group project — 4 members | Built with 16-bit x86 Assembly (MASM), targeting MS-DOS via INT 21h

---

## Overview

A fully functional cinema ticketing system written entirely in x86 Assembly language. The system runs on DOS and handles the complete customer journey — from account registration and login through movie selection, food ordering, wallet top-up, payment processing, and ticket cancellation.

This project demonstrates practical low-level programming skills: direct register manipulation, memory-mapped I/O via DOS interrupts, and arithmetic without any standard library support.

---

## Features

| Module | Description |
|--------|-------------|
| Registration & Login | Username/password input with validation and confirmation |
| Movie Information | Displays showtimes, ratings, dates, and pricing for 5 films |
| Food Order | Package selection with quantity input and order summary |
| Wallet | Balance top-up with minimum amount validation |
| **Payment** *(my module)* | Multi-step fee calculation, SST computation, confirmation flow |
| **Cancellation** *(my module)* | Retrieves stored transaction state and processes ticket cancellation |

---

## My Contribution — Payment & Cancellation Modules

**Lines 947–1313 (`PAYMENT PROC`) and Lines 1316–1539 (`CANCELLATION PROC`)**

These two modules are the most arithmetically intensive parts of the project. Key implementation details:

- **Ticket fee calculation** — price lookup by movie number using `CMP`/`JE` chains, then multiplied against ticket quantity using 16-bit `MUL`
- **Food fee calculation** — separate package price lookup and quantity multiplication, accumulated into a running total
- **SST (5.9% service tax) computation** — approximated using integer arithmetic: `MUL 59` followed by `DIV 1000`, avoiding floating-point entirely since 16-bit DOS Assembly has no FPU support in this context
- **Total aggregation** — ticket fee + food fee + SST combined into a final payable amount stored in a `DW` variable
- **Integer-to-ASCII display** — stack-based digit reversal loop using `DIV BX` (BX=10), `PUSH DX` per remainder, then `POP`/`ADD 48` to convert each digit to its ASCII character for DOS output via `INT 21h`
- **Cancellation state** — mirrors the payment module by reading back the stored transaction values (`MOVIE_TICKET_TOTAL2`, `P_TOTAL_AMOUNT2`) to display the cancellation summary without re-prompting the user

The integer-to-ASCII display routine follows the standard x86 DOS pattern for printing integers; the fee arithmetic, price lookup logic, and SST approximation are original implementations integrated around it.

---

## Technical Details

| Item | Detail |
|------|--------|
| Language | x86 Assembly (MASM syntax) |
| Memory model | `.MODEL SMALL` |
| OS target | MS-DOS (16-bit) |
| I/O | DOS INT 21h (AH=01h input, AH=09h string output, AH=02h char output) |
| Arithmetic | 16-bit register arithmetic (`AX`, `BX`, `DX`); `MUL`/`DIV` for fee and SST calculation |
| Data segment | `.DATA` section with `DB`/`DW` variables for all state |
| Total file size | ~1,550 lines |

---

## Running the Project

This project targets 16-bit MS-DOS. To run it on a modern machine:

1. Install [DOSBox](https://www.dosbox.com/)
2. Mount the project directory inside DOSBox:
   ```
   mount c /path/to/project
   c:
   cinema-booking.exe
   ```

To re-assemble from source (requires MASM or TASM):
```
masm cinema-booking.asm
link cinema-booking.obj
```

---

## Repository Contents

| File | Description |
|------|-------------|
| `cinema-booking.asm` | Full Assembly source (~1,550 lines) |
| `cinema-booking.exe` | Compiled DOS executable |
| `cinema-booking.obj` | Assembled object file |

---

## Module Ownership (Group Work Disclosure)

This was a 4-person group project. Modules are tagged by author in the `.DATA` section of the source file. My contribution covers the **Payment** and **Cancellation** procedures.

The other modules (registration/validation, login, movie info display, food ordering) were built by my teammates.
