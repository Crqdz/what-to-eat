#!/usr/bin/env bash
# 今天吃什么？ - 随机选餐小工具
# Usage: ./eat.sh [选项]

set -euo pipefail

DATA_FILE="$(dirname "$0")/meals.txt"

DEFAULT_MEALS=(
  "麻辣烫" "黄焖鸡米饭" "兰州拉面" "沙县小吃"
  "麦当劳" "肯德基" "必胜客" "海底捞"
  "螺蛳粉" "酸辣粉" "肉夹馍" "凉皮"
  "煲仔饭" "烧腊饭" "寿司" "披萨"
  "汉堡王" "真功夫" "老乡鸡" "大米先生"
  "轻食沙拉" "越南河粉" "韩式拌饭" "咖喱饭"
  "煎饼果子" "油条豆浆" "小笼包" "馄饨"
  "炸鸡" "烤鱼" "火锅" "串串香"
)

usage() {
  echo "用法: $0 [选项]"
  echo ""
  echo "选项:"
  echo "  -c, --count N    选出 N 个候选（默认 1）"
  echo "  -f, --filter S   按关键词过滤（如 辣,面,轻食）"
  echo "  -l, --list       列出所有可选菜品"
  echo "  -a, --add ITEM   添加自定义菜品"
  echo "  -h, --help       显示帮助"
  exit 0
}

if [[ ! -f "$DATA_FILE" ]]; then
  printf "%s\n" "${DEFAULT_MEALS[@]}" > "$DATA_FILE"
fi

COUNT="${COUNT:-1}"

case "${1:-}" in
  -l|--list)
    echo "可选菜品："
    cat "$DATA_FILE" | nl -ba -s ". "
    ;;
  -a|--add)
    ITEM="${2:-}"
    if [[ -z "$ITEM" ]]; then
      echo "用法: $0 --add \"菜品名\""
      exit 1
    fi
    if grep -qxF "$ITEM" "$DATA_FILE"; then
      echo "'$ITEM' 已存在"
    else
      echo "$ITEM" >> "$DATA_FILE"
      echo "已添加 '$ITEM'"
    fi
    ;;
  -f|--filter)
    FILTER="${2:-}"
    grep -i "$FILTER" "$DATA_FILE" > /tmp/eat_filter.txt 2>/dev/null || true
    if [[ ! -s /tmp/eat_filter.txt ]]; then
      echo "没有找到包含 '$FILTER' 的菜品"
      exit 1
    fi
    shuf -n "$COUNT" /tmp/eat_filter.txt | sed "s/^/🎲 /"
    rm -f /tmp/eat_filter.txt
    ;;
  -c|--count)
    COUNT="$2"
    shuf -n "$COUNT" "$DATA_FILE" | sed "s/^/🎲 /"
    ;;
  -h|--help|*)
    usage
    ;;
esac
