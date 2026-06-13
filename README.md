# 🍽️ 今天吃什么？

> 选择困难症救星 —— 一行命令，帮你随机选餐

## 简介

一个超轻量级的 Bash 脚本，帮你从各种菜品中随机挑选！专为"选择困难症"患者设计。

## 安装

无需安装，直接下载即可使用：

```bash
# 克隆仓库
git clone https://github.com/<你的用户名>/what-to-eat.git
cd what-to-eat

# 或者只下载脚本
curl -O https://raw.githubusercontent.com/<你的用户名>/what-to-eat/main/eat.sh
```

## 使用方法

```bash
# 随机选 1 个
./eat.sh

# 随机选 5 个候选
./eat.sh -c 5

# 列出所有菜品
./eat.sh -l

# 按关键词筛选
./eat.sh -f 辣

# 添加自定义菜品
./eat.sh -a "烧烤"
```

## 默认菜品列表

30+ 常见菜品，涵盖中餐、快餐、轻食等类别：

- 🍜 中餐：麻辣烫、黄焖鸡、兰州拉面、螺蛳粉、酸辣粉...
- 🍔 快餐：麦当劳、肯德基、汉堡王、必胜客...
- 🥗 轻食：沙拉、越南河粉、韩式拌饭...

## 自定义

运行 `./eat.sh -a "你的菜品"` 即可添加到列表中。

## License

MIT License — 自由使用，无需付费。
