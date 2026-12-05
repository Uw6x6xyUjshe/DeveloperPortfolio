cat << 'EOF' > Linux/system_profile.md
# Workstation System Profile

**Student:** Kunal Singh Thakur | **Roll No:** 2601010003 | **GitHub:** [Uw6x6xyUjshe](https://github.com/Uw6x6xyUjshe)

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | [REPLACE_WITH_lscpu_OUTPUT] |
| Total & Available RAM | [REPLACE_WITH_free_h_OUTPUT] |
| Primary Storage Size & Type | [REPLACE_WITH_lsblk_OUTPUT] |
| OS Name & Kernel Version | [REPLACE_WITH_uname_a_OUTPUT] |

## Binary Number Representation

### 1. Decimal 75 to Binary (Repeated Division by 2)
- 75 ÷ 2 = 37 remainder **1**
- 37 ÷ 2 = 18 remainder **1**
- 18 ÷ 2 = 9 remainder **0**
- 9 ÷ 2 = 4 remainder **1**
- 4 ÷ 2 = 2 remainder **0**
- 2 ÷ 2 = 1 remainder **0**
- 1 ÷ 2 = 0 remainder **1**
- **Result (bottom to top):** `1001011`

### 2. Binary 110101 to Decimal (Positional Weight Method)
- (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
- = 32 + 16 + 0 + 4 + 0 + 1
- = **53**

### 3. Why Digital Systems Use Binary
Computers use binary internally because digital circuits and transistors reliably operate in two distinct voltage states: **ON (`1`)** and **OFF (`0`)**, minimizing electrical noise and signal errors.
EOF

