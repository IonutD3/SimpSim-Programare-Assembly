# SimpSim - Programare Assembly și Arhitectura Procesoarelor

## 🇷🇴 Română

### Despre proiect

Acest proiect conține o colecție de programe realizate în limbaj Assembly, utilizând simulatorul **SimpSim**.

Programele au fost dezvoltate pentru aprofundarea conceptelor de programare low-level și arhitectură a procesoarelor, utilizând setul de instrucțiuni disponibil în SimpSim.

Exercițiile abordează operații aritmetice la nivel de registru, citirea și scrierea datelor în memorie, adresarea indirectă, manipularea pointerilor, prelucrarea șirurilor de caractere și accesarea datelor prin deplasări de memorie.

## 📁 Structura proiectului

```text
SimpSim-Programare-Assembly/
│
├── README.md
│
├── 01-Operatii-Aritmetice/
│   └── adunare.asm
│
├── 02-Operatii-cu-Memoria/
│   ├── citire-scriere-memorie.asm
│   └── accesare-memorie.asm
│
├── 03-Prelucrarea-Sirurilor/
│   ├── parcurgere-sir.asm
│   ├── numarare-caracter.asm
│   └── numarare-spatii.asm
│
├── 04-Parcurgere-Inversa/
│   └── parcurgere-inversa.asm
│
├── 05-Copierea-Datelor/
│   └── copiere-sir.asm
│
└── 06-Accesarea-Vectorilor/
    └── accesare-elemente-vector.asm
```

---

## 01. Operații aritmetice

### `adunare.asm`

Realizează o succesiune de operații de adunare folosind registrele procesorului.

**Funcționalitate:**
- Încarcă valori numerice în registrele R1–R5.
- Utilizează valori reprezentate în hexazecimal, zecimal și binar.
- Execută instrucțiuni succesive `addi`.
- Acumulează rezultatul operațiilor în registrul RA.
- Încheie execuția prin instrucțiunea `halt`.

**Instrucțiuni utilizate:** `load`, `addi`, `halt`.

---

## 02. Operații cu memoria

### `citire-scriere-memorie.asm`

Demonstrează scrierea valorilor în locații de memorie specifice și utilizarea acestora în operații aritmetice.

**Funcționalitate:**
- Încarcă valori numerice în registrele R1, R2 și R3.
- Scrie valorile la adresele `0xA0`, `0xA2` și `0xA4`.
- Utilizează instrucțiunea `store` pentru transferul datelor către memorie.
- Calculează suma valorilor încărcate în registre.

**Instrucțiuni utilizate:** `load`, `store`, `addi`, `halt`.

### `accesare-memorie.asm`

Demonstrează accesarea succesivă a unor valori stocate în memorie, utilizând adresarea indirectă și deplasări fixe.

**Funcționalitate:**
- Încarcă adresa de început a datelor în registrul RA.
- Citește valori din memorie folosind adresarea indirectă.
- Utilizează instrucțiunea `load` pentru preluarea datelor.
- Modifică adresa de acces prin instrucțiunea `addi`.
- Distribuie valorile citite în registrele R2–R6.

**Instrucțiuni utilizate:** `load`, `addi`, `halt`.

---

## 03. Prelucrarea șirurilor de caractere

### `parcurgere-sir.asm`

Implementează parcurgerea secvențială a unui șir de caractere până la identificarea terminatorului NULL.

**Funcționalitate:**
- Încarcă adresa de început a șirului în registrul R1.
- Utilizează R2 pentru incrementarea adresei.
- Citește fiecare caracter folosind adresarea indirectă `[R1]`.
- Compară caracterul citit cu valoarea NULL (`0`).
- Utilizează salturi condiționate și necondiționate pentru controlul buclei.
- Oprește execuția la întâlnirea terminatorului.

**Instrucțiuni utilizate:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

### `numarare-caracter.asm`

Implementează un algoritm de identificare și numărare a aparițiilor caracterului `c` într-un șir de caractere.

**Funcționalitate:**
- Încarcă adresa șirului în registrul R1.
- Citește caracterele succesiv din memorie.
- Compară fiecare caracter cu valoarea ASCII `63h`, corespunzătoare caracterului `c`.
- Incrementează registrul R3 atunci când găsește o potrivire.
- Oprește parcurgerea la întâlnirea terminatorului NULL.

**Instrucțiuni utilizate:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Rezultat:** Numărul aparițiilor caracterului `c` este acumulat în registrul R3.

### `numarare-spatii.asm`

Implementează identificarea și numărarea caracterelor spațiu (`space`) dintr-un șir de caractere.

**Funcționalitate:**
- Încarcă adresa de început a șirului în R1.
- Parcurge șirul caracter cu caracter.
- Compară fiecare caracter cu valoarea hexazecimală `20h`, reprezentând caracterul ASCII space.
- Incrementează contorul R3 la fiecare spațiu identificat.
- Utilizează terminatorul NULL pentru detectarea sfârșitului șirului.

**Instrucțiuni utilizate:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Rezultat:** Numărul spațiilor este acumulat în registrul R3.

---

## 04. Parcurgere inversă

### `parcurgere-inversa.asm`

Demonstrează deplasarea unui pointer printr-un șir de caractere în două direcții: înainte și înapoi.

**Funcționalitate:**
- Încarcă adresa inițială a șirului în R1.
- Parcurge șirul prin incrementarea adresei.
- Detectează terminatorul NULL pentru identificarea sfârșitului șirului.
- Schimbă direcția deplasării prin încărcarea valorii `-1` în R2.
- Utilizează adresarea indirectă pentru citirea caracterelor în timpul deplasării inverse.

**Instrucțiuni utilizate:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Concepte demonstrate:** manipularea pointerilor, adresarea indirectă și deplasarea prin memorie în direcții diferite.

---

## 05. Copierea datelor

### `copiere-sir.asm`

Demonstrează transferul datelor unui șir de caractere dintr-o zonă de memorie într-o altă zonă.

**Funcționalitate:**
- Încarcă adresa de început a șirului în R1.
- Inițializează adresa de destinație în R2 (`0xF0`).
- Citește caracterele din memoria sursă folosind adresarea indirectă.
- Utilizează instrucțiunea `store` pentru scrierea datelor în zona de destinație.
- Incrementează separat adresa sursă și adresa destinație.
- Verifică terminatorul NULL pentru oprirea procesului de copiere.

**Instrucțiuni utilizate:** `load`, `store`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Concepte demonstrate:** transfer de date, adresare indirectă, manipularea pointerilor și accesarea a două regiuni de memorie.

---

## 06. Accesarea vectorilor

### `accesare-elemente-vector.asm`

Demonstrează accesarea succesivă a unor poziții din memoria asociată unui set de date, utilizând deplasări fixe ale adreselor.

**Funcționalitate:**
- Încarcă adresa de început a datelor în R0.
- Utilizează R1 pentru definirea deplasării dintre accesări.
- Citește valori din memorie folosind adresarea indirectă `[R0]`.
- Salvează valorile citite în registrele R2–R6.
- Modifică adresa de acces prin instrucțiunea `addi`.

**Instrucțiuni utilizate:** `load`, `addi`, `halt`.

**Concepte demonstrate:** adresare indirectă, deplasări de memorie și accesarea succesivă a datelor.

---

## 🛠️ Instrucțiuni Assembly utilizate

| Instrucțiune | Descriere |
|---|---|
| `load` | Încarcă valori imediate sau date din memorie în registre. |
| `store` | Scrie valorile registrelor în memorie. |
| `addi` | Execută adunări și permite modificarea adreselor. |
| `jmpEQ` | Execută un salt condiționat în funcție de egalitatea valorilor. |
| `jmp` | Transferă execuția către o etichetă specificată. |
| `halt` | Oprește execuția programului. |
| `move` | Transferă o valoare între registre. |
| `db` | Definește date și șiruri de caractere în memorie. |

## 🎯 Obiective de învățare

- Înțelegerea modului de funcționare a registrelor procesorului.
- Utilizarea adresării directe și indirecte.
- Înțelegerea organizării și accesării memoriei.
- Implementarea algoritmilor de parcurgere și prelucrare a șirurilor.
- Utilizarea pointerilor pentru accesarea și transferul datelor.
- Implementarea buclelor și a instrucțiunilor de salt condiționat.
- Înțelegerea execuției secvențiale a instrucțiunilor Assembly.

---

# SimpSim - Assembly Programming and Processor Architecture

## 🇬🇧 English

### About the project

This project contains a collection of Assembly programs developed using the **SimpSim** processor simulator.

The programs are designed to explore fundamental low-level programming and processor architecture concepts using the instruction set supported by SimpSim.

The exercises cover register-based arithmetic operations, memory read and write operations, indirect addressing, pointer manipulation, string processing and memory offset-based data access.

---

## 📁 Project Structure

```text
SimpSim-Programare-Assembly/
│
├── README.md
│
├── 01-Operatii-Aritmetice/
│   └── adunare.asm
│
├── 02-Operatii-cu-Memoria/
│   ├── citire-scriere-memorie.asm
│   └── accesare-memorie.asm
│
├── 03-Prelucrarea-Sirurilor/
│   ├── parcurgere-sir.asm
│   ├── numarare-caracter.asm
│   └── numarare-spatii.asm
│
├── 04-Parcurgere-Inversa/
│   └── parcurgere-inversa.asm
│
├── 05-Copierea-Datelor/
│   └── copiere-sir.asm
│
└── 06-Accesarea-Vectorilor/
    └── accesare-elemente-vector.asm
```

## 01. Arithmetic Operations

### `adunare.asm`

Performs a sequence of addition operations using processor registers.

**Functionality:**
- Loads numeric values into registers R1–R5.
- Uses hexadecimal, decimal, and binary representations.
- Executes consecutive `addi` instructions.
- Accumulates the results in register RA.
- Terminates execution using `halt`.

**Instructions:** `load`, `addi`, `halt`.

---

## 02. Memory Operations

### `citire-scriere-memorie.asm`

Demonstrates writing values to specific memory locations and using the loaded values in arithmetic calculations.

**Functionality:**
- Loads numeric values into registers R1, R2, and R3.
- Stores values at memory addresses `0xA0`, `0xA2`, and `0xA4`.
- Uses the `store` instruction for memory writes.
- Calculates the sum of the loaded values.

**Instructions:** `load`, `store`, `addi`, `halt`.

### `accesare-memorie.asm`

Demonstrates sequential access to stored memory values using indirect addressing and fixed offsets.

**Functionality:**
- Loads the initial data address into register RA.
- Reads values from memory using indirect addressing.
- Uses the `load` instruction to retrieve data.
- Updates memory addresses using `addi`.
- Stores retrieved values in registers R2–R6.

**Instructions:** `load`, `addi`, `halt`.

---

## 03. String Processing

### `parcurgere-sir.asm`

Implements sequential traversal of a NULL-terminated character string.

**Functionality:**
- Loads the string starting address into R1.
- Uses R2 to increment the memory address.
- Reads individual characters using indirect addressing `[R1]`.
- Compares each character against NULL (`0`).
- Uses conditional and unconditional jumps to control the loop.
- Stops execution when the terminator is reached.

**Instructions:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

### `numarare-caracter.asm`

Implements a character-searching and counting algorithm for the character `c`.

**Functionality:**
- Loads the string address into R1.
- Reads characters sequentially from memory.
- Compares each character against ASCII value `63h`, representing `c`.
- Increments register R3 whenever a match is found.
- Stops traversal when the NULL terminator is reached.

**Instructions:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Result:** The number of occurrences of `c` is accumulated in register R3.

### `numarare-spatii.asm`

Implements a routine for identifying and counting space characters in a string.

**Functionality:**
- Loads the string starting address into R1.
- Traverses the string character by character.
- Compares each character against hexadecimal value `20h`, representing ASCII space.
- Increments register R3 whenever a space is detected.
- Uses the NULL terminator to detect the end of the string.

**Instructions:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Result:** The number of spaces is accumulated in register R3.

---

## 04. Reverse Traversal

### `parcurgere-inversa.asm`

Demonstrates pointer movement through a character string in both forward and backward directions.

**Functionality:**
- Loads the initial string address into R1.
- Traverses the string by incrementing the address.
- Detects the NULL terminator to identify the end of the string.
- Changes the pointer movement direction by loading `-1` into R2.
- Uses indirect addressing to read characters during backward traversal.

**Instructions:** `load`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Concepts:** pointer manipulation, indirect addressing, and bidirectional memory traversal.

---

## 05. Data Copying

### `copiere-sir.asm`

Demonstrates transferring string data from one memory region to another.

**Functionality:**
- Loads the source string address into R1.
- Initializes the destination address in R2 (`0xF0`).
- Reads characters from source memory using indirect addressing.
- Uses the `store` instruction to write data into the destination region.
- Independently increments the source and destination addresses.
- Checks the NULL terminator to determine when to stop copying.

**Instructions:** `load`, `store`, `addi`, `jmpEQ`, `jmp`, `halt`.

**Concepts:** data transfer, indirect addressing, pointer manipulation, and access to separate memory regions.

---

## 06. Array Access

### `accesare-elemente-vector.asm`

Demonstrates sequential access to selected memory positions using fixed address offsets.

**Functionality:**
- Loads the initial data address into R0.
- Uses R1 to define the offset between accesses.
- Reads values from memory using indirect addressing `[R0]`.
- Stores retrieved values in registers R2–R6.
- Updates the memory address using `addi`.

**Instructions:** `load`, `addi`, `halt`.

**Concepts:** indirect addressing, memory offsets, and sequential data access.

---

## 🛠️ Assembly Instructions

| Instruction | Description |
|---|---|
| `load` | Loads immediate values or memory data into registers. |
| `store` | Writes register values into memory. |
| `addi` | Performs addition and supports address manipulation. |
| `jmpEQ` | Performs a conditional jump based on equality. |
| `jmp` | Transfers execution to a specified label. |
| `halt` | Terminates program execution. |
| `move` | Transfers a value between registers. |
| `db` | Defines data and character strings in memory. |

## 🎯 Learning Objectives

- Understanding processor register operations.
- Using direct and indirect memory addressing.
- Understanding memory organization and data access.
- Implementing string traversal and processing algorithms.
- Using pointers for data access and transfer.
- Implementing loops and conditional branching.
- Understanding sequential Assembly instruction execution.

---

## 👤 Autor / Author

**IonutD**
