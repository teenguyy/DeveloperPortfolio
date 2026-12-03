# System Profile

**Student:** Tanishk Choudhary · B.Tech CSE (AI-ML), K.R. Mangalam University
**Machine:** Lenovo LOQ laptop, Ubuntu 26.04.1 LTS running on WSL2

## Hardware and OS Specifications

Collected with `lscpu`, `free -h`, `lsblk` and `uname -a`.

| Component | Specification |
|-----------|---------------|
| CPU Model | 13th Gen Intel(R) Core(TM) i5-13450HX |
| CPU Cores | 8 physical cores, 16 threads (2 threads per core) |
| Total RAM | 7.6 GiB (memory given to WSL2) |
| Available RAM | 7.0 GiB |
| Primary Storage Size | 1007 GB (WSL2 virtual disk, `/dev/sdd`) |
| Storage Type | SSD (laptop's internal NVMe drive; in `lsblk -d -o NAME,SIZE,ROTA`, `ROTA = 0` means SSD and `1` means HDD) |
| Operating System | Ubuntu 26.04.1 LTS (Resolute Raccoon) |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 (x86_64) |

Commands used:

```bash
lscpu | grep -E "Model name|^CPU\(s\)|Core\(s\) per socket|Thread\(s\) per core"
free -h
lsblk -d -o NAME,SIZE,ROTA,TYPE
uname -a
```

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from the last step up to the first gives **75 = 1001011₂**.

Check: 64 + 8 + 2 + 1 = 75 ✔

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Position | 5 | 4 | 3 | 2 | 1 | 0 |
| Weight (2ⁿ) | 32 | 16 | 8 | 4 | 2 | 1 |
| Bit × Weight | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**, so **110101₂ = 53**.

### Why computers use binary

Computers use binary because their circuits are made of transistors that are reliably either off or on, and these two states map directly to the digits 0 and 1.
