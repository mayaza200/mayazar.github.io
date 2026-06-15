---
title: 数据库系统期末复习
date: 2026-06-10
---


## 1.事务 (Transaction)

### 1.1 Serializability

- Conflict：
    - Ti 的指令 Ii 和 事务 Tj 的指令 Ij 冲突，当且仅当：
    - 1.两者访问同一个数据项 Q
    - 2.至少有一个指令是写操作
- Conflict Equivalent：
    - 一个调度 S 可以通过一系列非冲突指令的交换转换成调度 S'，则称 S 和 S' 是**冲突等价**