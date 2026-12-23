#!/bin/zsh

### miniconda
export MINICONDA_HOME="/opt/miniconda"
export PATH="$MINICONDA_HOME/bin:$PATH"

# 添加以下内容，隐藏 conda 环境提示
conda config --set changeps1 false

### 注意：
# 在脚本 /opt/miniconda/condabin/conda 第一行，会记录第一安装时的路径。
# 若移动 miniconda 至其他目录时，需要修改上述脚本中第一行内容。
# 记住，此脚本可直接编辑！！！