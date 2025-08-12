echo "--- Starting ATC Wrapper Script ---"

export CPLUS_INCLUDE_PATH=/usr/include/c++/11/:/usr/include/aarch64-linux-gnu/c++/11/:/usr/include/aarch64-linux-gnu/

source /usr/local/Ascend/ascend-toolkit/set_env.sh

echo "Environment variables set. CPLUS_INCLUDE_PATH is now:"
echo "$CPLUS_INCLUDE_PATH"
echo "------------------------------------"

/usr/local/Ascend/ascend-toolkit/latest/bin/atc "$@"
