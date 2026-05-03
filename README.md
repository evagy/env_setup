# env_setup

这是一个用于快速在新设备上设置开发环境的仓库。

## 使用方法

1. 克隆仓库：
   ```bash
   git clone https://github.com/<your-username>/env_setup.git
   cd env_setup
   ```
2. 运行初始化脚本：
   ```bash
   ./setup.sh
   ```

## 目录说明

- `setup.sh`：主安装脚本，包含常见开发环境初始化逻辑。
- `config/`：可用于存放自定义配置文件，例如 `.bashrc`、`.gitconfig`、`.vimrc` 等。

## 自定义

你可以在 `setup.sh` 中添加你常用的软件安装、系统配置、环境变量设置等内容，也可以将个人配置文件链接到 `~/` 目录。

## 许可

MIT License。
