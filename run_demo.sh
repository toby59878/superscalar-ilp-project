#!/usr/bin/env bash
set -e

echo "========================================================"
echo "  計算機組織專題 Demo：RISC-V Superscalar 指令排程分析"
echo "  陳柏任 (F1306026)"
echo "========================================================"

echo ""
echo "[Step 1] 編譯 High/Low ILP 測試程式 (-O0 / -O3)"
riscv64-linux-gnu-gcc -O0 -S high_ilp.c -o high_ilp_O0.s
riscv64-linux-gnu-gcc -O3 -S high_ilp.c -o high_ilp_O3.s
riscv64-linux-gnu-gcc -O0 -S low_ilp.c  -o low_ilp_O0.s
riscv64-linux-gnu-gcc -O3 -S low_ilp.c  -o low_ilp_O3.s
echo "編譯完成。"

echo ""
echo "[Step 2] 實驗一：三種微架構比較 (1-Issue / 2-Issue / 3-Issue OoO)"
for cpu in rocket-rv64 sifive-u74 sifive-p450; do
  echo "--- CPU: $cpu ---"
  echo "  [High ILP]"
  llvm-mca -mtriple=riscv64 -mcpu=$cpu high_ilp.s | grep -E "Dispatch Width|Instructions:|Total Cycles:|IPC:" | head -n 4
  echo "  [Low ILP]"
  llvm-mca -mtriple=riscv64 -mcpu=$cpu low_ilp.s  | grep -E "Dispatch Width|Instructions:|Total Cycles:|IPC:" | head -n 4
done

echo ""
echo "[Step 3] 管線時序對比：sifive-p450 (3-Issue OoO) 執行 high_ilp.s"
llvm-mca -mtriple=riscv64 -mcpu=sifive-p450 -timeline -timeline-max-iterations=1 high_ilp.s | grep -A 25 "Timeline view:"

echo ""
echo "[Step 4] 實驗二：編譯器靜態排程比較 (-O0 vs -O3 @ sifive-u74)"
for opt in O0 O3; do
  echo "--- GCC -$opt ---"
  echo "  [High ILP]"
  llvm-mca -mtriple=riscv64 -mcpu=sifive-u74 high_ilp_${opt}.s | grep -E "Instructions:|Total Cycles:|IPC:" | head -n 3
  echo "  [Low ILP]"
  llvm-mca -mtriple=riscv64 -mcpu=sifive-u74 low_ilp_${opt}.s  | grep -E "Instructions:|Total Cycles:|IPC:" | head -n 3
done

echo ""
echo "Demo 執行完畢！完整數據與圖表請參見專題報告與簡報。"