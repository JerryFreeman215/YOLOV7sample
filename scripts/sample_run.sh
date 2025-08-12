#!/bin/bash

# 1. 获取脚本所在的绝对路径
SCRIPT_PATH=$(cd "$(dirname "$0")" && pwd)

# 2. 基于脚本路径，构建项目根目录的路径
PROJECT_PATH=$(dirname "${SCRIPT_PATH}")

# 3. 构建可执行文件 'main' 的绝对路径
MAIN_EXECUTABLE_PATH="${PROJECT_PATH}/out/main"

# --- 安全检查 (非常推荐) ---
# 检查 'main' 文件是否存在且可执行
if [ ! -x "${MAIN_EXECUTABLE_PATH}" ]; then
    echo "[ERROR] Executable file not found or is not executable: ${MAIN_EXECUTABLE_PATH}"
    echo "[ERROR] Please build the project first by running 'sample_build.sh'"
    exit 1
fi

echo "[INFO] The sample starts to run"
echo "[INFO] Executing: ${MAIN_EXECUTABLE_PATH}"

# 4. 直接用绝对路径执行 main
time ${MAIN_EXECUTABLE_PATH}

# 5. 检查上一条命令的退出码，判断是否成功
if [ $? -ne 0 ];then
    echo "[ERROR] The program runs failed. Check the log for details."
else
    echo "[INFO] The program runs successfully. Please check the results in '${PROJECT_PATH}/out/' directory."
fi