# 仓颉语言练习（Cangjie Practice）

华为 ICT 大赛 · 中国大学生编程赛（仓颉赛道）备赛期间写的语法练习与 25 届赛题题解，本地环境为 Cangjie SDK 1.2.1（Windows）。

## 文件说明

| 文件 | 内容 | 思路 |
|---|---|---|
| `01_max_overlap.cj` | 25 届赛题：区间最大重叠数（会议室问题） | 起点、终点分别排序，双指针扫描统计同时进行中的区间数 |
| `02_min_words.cj` | 25 届赛题：用词表拼出整句所需的最少词数 | 动态规划 + `HashSet` 词表，按字符（`Rune`）切分 |
| `03_count_min_splits.cj` | 25 届赛题：最少拆分方案计数 | 在 DP 上同时维护最少词数与达到最少的方案数 |
| `04_search_splits.cj` | 25 届赛题：词表拆分方案计数（DFS 搜索版） | 回溯搜索所有拼接方式，记录已用词，词表去重 |
| `basics_closure.cj` | 语法练习：嵌套函数与闭包 | 返回函数类型、闭包捕获外层变量、嵌套函数修改外层可变变量 |
| `basics_iter.cj` | 语法练习：高阶函数 | 函数类型参数 `(Float64) -> Float64`，用 lambda 传入迭代函数 |
| `basics_readline.cj` | 语法练习：标准输入读取 | `readln()` 循环读行、`split` 解析、EOF 时用 `try/catch` 结束 |

## 编译运行

需要安装 Cangjie SDK（`cjc`）。每个 `.cj` 文件自带 `main`，单独编译即可：

```bash
cjc 01_max_overlap.cj -o 01_max_overlap.exe
./01_max_overlap.exe
```

## 备注

- `01`–`04` 为 25 届华为 ICT 大赛仓颉赛道赛题，题面与样例写在各自文件的注释或 `main` 里，以代码为准。
- 语法练习覆盖：基础数据类型与字符串、`ArrayList` / `HashMap` / `HashSet`、函数与 lambda、`struct`、`enum` 与模式匹配、标准输入输出。
- 仓库不含编译产物（`.exe`、`.cjo`），已在 `.gitignore` 中忽略。
