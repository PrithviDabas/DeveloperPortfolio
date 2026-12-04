CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
RAM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
RAM_AVAIL=$(free -h | awk '/^Mem:/ {print $7}')
DISK_INFO=$(lsblk -d -o NAME,SIZE,ROTA,TYPE | awk '$4=="disk" {type=($3=="0"?"SSD":"HDD"); print $1 " — " $2 " (" type ")"; exit}')
OS_NAME=$(grep -m1 '^PRETTY_NAME=' /etc/os-release | cut -d= -f2 | tr -d '"')
KERNEL_VER=$(uname -r)

cat << EOF > Linux/system_profile.md
# Workstation System Profile

**Student:** Prithvi Dabas | **Roll No:** 2601410052

## Hardware & OS Specifications

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | ${CPU_MODEL} (${CPU_CORES} cores) |
| Total RAM & Available RAM | ${RAM_TOTAL} total / ${RAM_AVAIL} available |
| Primary Storage Size & Type | ${DISK_INFO} |
| Operating System & Kernel Version | ${OS_NAME} / Linux ${KERNEL_VER} |

## Commands Used

\`\`\`bash
lscpu | grep -E "Model name|CPU\(s\):"
free -h
lsblk -d -o NAME,SIZE,ROTA,TYPE
uname -a
\`\`\`

## Binary Number Representation (Manual Step-by-Step Conversions)

### 1. Decimal 109 to Binary (Repeated Division by 2)

- 109 ÷ 2 = 54 remainder **1** (LSB)
- 54 ÷ 2 = 27 remainder **0**
- 27 ÷ 2 = 13 remainder **1**
- 13 ÷ 2 = 6 remainder **1**
- 6 ÷ 2 = 3 remainder **0**
- 3 ÷ 2 = 1 remainder **1**
- 1 ÷ 2 = 0 remainder **1** (MSB)

Reading remainders from bottom (MSB) to top (LSB):
**109₁₀ = 1101101₂**

Verification: (1 × 64) + (1 × 32) + (0 × 16) + (1 × 8) + (1 × 4) + (0 × 2) + (1 × 1) = 64 + 32 + 8 + 4 + 1 = **109**.

### 2. Decimal 52 to Binary (Last Two Digits of Roll No. 2601410052)

- 52 ÷ 2 = 26 remainder **0** (LSB)
- 26 ÷ 2 = 13 remainder **0**
- 13 ÷ 2 = 6 remainder **1**
- 6 ÷ 2 = 3 remainder **0**
- 3 ÷ 2 = 1 remainder **1**
- 1 ÷ 2 = 0 remainder **1** (MSB)

Reading remainders from bottom to top:
**52₁₀ = 110100₂**

Verification: (1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (0 × 1) = 32 + 16 + 4 = **52**.

### 3. Binary 10110110₂ to Decimal (Positional Weights)

| Bit | 1 | 0 | 1 | 1 | 0 | 1 | 1 | 0 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Power of 2 | 2⁷ | 2⁶ | 2⁵ | 2⁴ | 2³ | 2² | 2¹ | 2⁰ |
| Weight | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |
| Value | 128 | 0 | 32 | 16 | 0 | 4 | 2 | 0 |

Sum: 128 + 32 + 16 + 4 + 2 = **182₁₀**
EOF

