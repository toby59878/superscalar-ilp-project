# RISC-V Superscalar 指令排程與資源瓶頸分析

大葉大學 資訊工程學系｜計算機組織 期末專題（**編號 2**）

- **組員**：陳柏任（F1306026）、陳宇恩（F1306030）
- **分析工具**：`riscv64-linux-gnu-gcc`、`llvm-mca`
- **開發與測試平台**：GitHub Codespaces（Ubuntu Linux）

## 1. 專題簡介

本專題以 RISC-V 64 位元指令集為平台，設計兩支具對比性的 C 測試程式（拆分為 4 條獨立運算鏈的 `high_ilp.c`，以及具連續 RAW 真資料相依鏈的 `low_ilp.c`），透過 `llvm-mca` 進行兩組靜態微架構效能實驗：

1. **不同微架構配置比較（`-O1` 基準版）**：比較單發射循序（`rocket-rv64`）、雙發射循序（`sifive-u74`）與三發射亂序（`sifive-p450`）。
2. **編譯器靜態指令排程比較（`sifive-u74` 雙發射循序核心）**：比較 GCC `-O0`、`-O1` 與 `-O3` 之總指令數、總週期、IPC 與組合語言排程差異。

## 2. 環境需求與安裝

本專案腳本與工具鏈須於 **Linux 環境（Ubuntu 或 GitHub Codespaces）** 執行，Windows 檔案總管無法直接雙擊執行 `.sh` 檔。

```bash
sudo apt update
sudo apt install -y gcc-riscv64-linux-gnu llvm
```

## 3. 專案檔案說明

| 檔案名稱 | 類型 | 說明 |
| :--- | :--- | :--- |
| `high_ilp.c` / `low_ilp.c` | C 原始碼 | 高／低指令層級平行度測試程式 |
| `high_ilp.s` / `low_ilp.s` | RISC-V 組合語言 | `-O1` 基準版輸出檔（實驗一輸入） |
| `high_ilp_O0.s` / `high_ilp_O3.s` | RISC-V 組合語言 | `high_ilp` 於 `-O0` 與 `-O3` 下之輸出檔 |
| `low_ilp_O0.s` / `low_ilp_O3.s` | RISC-V 組合語言 | `low_ilp` 於 `-O0` 與 `-O3` 下之輸出檔 |
| `run_demo.sh` | Shell 腳本 | 一鍵編譯並重現所有實驗數據與時序圖 |
| `test_ilp.c` / `test_ilp.s` | 測試檔 | 早期環境驗證用檔案 |
| `README.md` | 說明文件 | 本專案之環境建置、執行方式與結果摘要 |

## 4. 執行 Demo 與重現實驗

在專案根目錄執行：

```bash
chmod +x run_demo.sh
./run_demo.sh
```

腳本將依序完成：
1. 以 GCC `-O0` / `-O3` 重新編譯 `high_ilp.c` 與 `low_ilp.c`。
2. 執行三種微架構模型（`rocket-rv64`、`sifive-u74`、`sifive-p450`）之 `llvm-mca` 數據比較。
3. 印出 `sifive-p450` 執行 `high_ilp.s` 的單輪管線時序圖（`Timeline view`）。
4. 執行 `sifive-u74` 下 `-O0` 與 `-O3` 的靜態指令排程數據對比。

若需另外檢視 `-O0` 與 `-O3` 組合語言差異，可執行：

```bash
grep -A 20 "high_ilp:" high_ilp_O0.s
grep -A 22 "high_ilp:" high_ilp_O3.s
```

## 5. 實驗結果摘要（100 次迴圈）

### 實驗一：不同微架構配置比較（`-O1` 基準版）

| 微架構模型 | 架構類型 | 發射寬度 | High ILP 週期 / IPC | Low ILP 週期 / IPC |
| :--- | :--- | :---: | :---: | :---: |
| `rocket-rv64` | 單發射循序（1-Issue In-Order） | 1 | 2,001 / **1.00** | 1,701 / **1.00** |
| `sifive-u74` | 雙發射循序（2-Issue In-Order） | 2 | 1,404 / **1.42** | 1,604 / **1.06** |
| `sifive-p450` | 三發射亂序（3-Issue OoO） | 3 | 673 / **2.97** | 1,603 / **1.06** |

> **模型相容性備註**：本環境 LLVM 版本中 `xiangshan-nanhu`、`sifive-p670` 與 `syntacore-scr7-rv64` 缺少完整指令排程模型（`instruction-level scheduling information`），因此最終選用內建完整排程資訊的 `sifive-p450` 作為三發射亂序對照基準。

### 實驗二：編譯器靜態指令排程比較（`sifive-u74`）

| 測試程式 | 最佳化等級 | 總指令數 | 總週期 | IPC | 相對 `-O0` 加速 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| High ILP | `-O0` | 9,900 | 11,204 | 0.88 | 1.00× |
| High ILP | `-O1` | 2,000 | 1,404 | 1.42 | 7.98× |
| High ILP | `-O3` | 2,000 | 1,103 | **1.81** | **10.16×** |
| Low ILP | `-O0` | 8,800 | 10,404 | 0.85 | 1.00× |
| Low ILP | `-O1` | 1,700 | 1,604 | 1.06 | 6.49× |
| Low ILP | `-O3` | 1,700 | 1,604 | 1.06 | 6.49× |

## 6. 分析工具限制與未來展望

- **`llvm-mca` 為靜態分析工具**：假設理想快取（不模擬真實 Cache Miss / DRAM 延遲），亦不含動態分支預測誤測與作業系統排程成本，僅評估穩態基本區塊之指令吞吐量與排程停頓。
- **未來延伸**：可進一步導入 `gem5` RISC-V `O3CPU` 進行動態循環精確模擬，並搭配 `Konata` 檢視實際快取未命中與分支預測錯誤造成的管線清空。