#!/bin/sh

# 1. 檢查參數數量是否少於 2 個
if [ $# -lt 2 ]; then
    echo "錯誤：請提供兩個參數。用法：$0 <檔案路徑> <寫入字串>"
    exit 1
fi

writefile=$1
writestr=$2

# 2. 提取出檔案所在的上層目錄路徑 (例如從 /tmp/a/b.txt 提取出 /tmp/a)
dirpath=$(dirname "$writefile")

# 3. 如果該目錄不存在，就自動建立它 (-p 代表可以連同多層未建立的父目錄一起建立)
if [ ! -d "$dirpath" ]; then
    mkdir -p "$dirpath"
fi

# 4. 將字串寫入檔案 (使用 > 覆蓋寫入)
echo "$writestr" > "$writefile"

# 5. 檢查上一個指令是否執行成功 ($? 拿取上個指令的結束狀態碼，0 代表成功)
if [ $? -ne 0 ]; then
    echo "錯誤：無法建立或寫入檔案 '$writefile'"
    exit 1
fi