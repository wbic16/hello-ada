# Ada 2022 — Will's Crash Course

Ada for someone who already knows Rust. No hand-holding.

## Why Ada

- **Design by Contract** built into the language (not a library)
- **SPARK** subset enables formal proof of absence of runtime errors
- **Tasking** model is part of the standard — no pthreads, no async/await bolted on
- **Strong typing** that makes Rust look loose in places
- **Safety-critical pedigree**: F-22, Space Station, London Underground signaling

Ada 2022 is the current standard. GNAT (GCC Ada) is the open-source toolchain.

## Install

```bash
# Ubuntu/Debian
sudo apt install gnat gprbuild

# macOS
brew install gnat

# Verify
gnat --version
```

## Modules (in order)

| # | File | Concept |
|---|------|---------|
| 01 | `src/01_hello.adb` | Syntax basics, with/use |
| 02 | `src/02_types.adb` | Strong typing, subtypes, ranges |
| 03 | `src/03_contracts.adb` | Pre/postconditions, type invariants |
| 04 | `src/04_arrays.adb` | Arrays, slices, aggregates |
| 05 | `src/05_records.adb` | Records, discriminants, variants |
| 06 | `src/06_generics.adb` | Generic packages and subprograms |
| 07 | `src/07_tasking.adb` | Tasks, protected objects, rendezvous |
| 08 | `src/08_ada2022.adb` | New in Ada 2022: `'Image`, `@`, parallel |

## Running

```bash
# Compile and run any example
gnatmake src/01_hello.adb && ./01_hello

# Or with gprbuild (project-based)
gprbuild hello_ada.gpr && ./obj/01_hello
```

## Mental Model (coming from Rust)

| Rust | Ada | Notes |
|------|-----|-------|
| `fn foo()` | `procedure Foo` / `function Foo return T` | Procedures don't return values |
| `mod` / `crate` | `package` | Spec (`.ads`) + body (`.adb`) |
| `trait` | `tagged type` + `interface` | OOP in Ada is explicit |
| `Result<T,E>` | exceptions + contracts | Ada uses exceptions for errors |
| `unsafe` | SPARK exclusion zones | SPARK is the safe subset |
| `#[derive]` | `with` aspects | Aspects = Ada's attribute system |
| lifetimes | `access` + `Storage_Pool` | Ada has manual memory, rarely needed |
| `Arc<Mutex<T>>` | `protected type` | Built-in, not a library |
