#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""daily_tip.py — indie-dev-skills「今日一技」确定性渲染器（纯标准库，无人值守）

每天从 daily/tips.jsonl 轮换一条 tip：按「日期序数取模」选条目（确定性，无随机），
替换 README 的 daily-tip 标记区，追加月度归档 daily/archive/YYYY-MM.md，
并用北京时间钉死的作者日期提交（防 runner 延迟导致绿格子落错天）。

设计要点（与 skill-lint.ps1 的关系）：
  - 本脚本与 daily/ 均在 skills/ 目录之外，不触发 lint 的目录扫描；
  - 渲染进 README 的文案不出现「数字 个 …skill」句式（lint 第 5 项对账）；
  - 生成的归档 .md 不含真实 SSH URL（lint 第 6 项红线）。

用法：
  python scripts/daily_tip.py                 # 渲染 + 归档 + 本地 commit（不 push）
  python scripts/daily_tip.py --dry-run       # 只打印卡片与归档行，不写不提交
  python scripts/daily_tip.py --date 2026-12-10  # 指定日期（测试/补跑）
  push 由 .github/workflows/daily-tip.yml 的 workflow 步骤执行（git 纪律：脚本不推送）。
"""
import argparse
import json
import os
import subprocess
import sys
from datetime import datetime, timedelta, timezone
from pathlib import Path

# Windows 控制台默认 GBK，打不出 ⭐ 等字符；runner 是 UTF-8 无影响（幂等）
if sys.stdout.encoding and sys.stdout.encoding.lower() not in ("utf-8", "utf8"):
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")

BEIJING = timezone(timedelta(hours=8))
ROOT = Path(__file__).resolve().parent.parent
README = ROOT / "README.md"
TIPS_FILE = ROOT / "daily" / "tips.jsonl"
ARCHIVE_DIR = ROOT / "daily" / "archive"
MARK_START = "<!-- daily-tip:start -->"
MARK_END = "<!-- daily-tip:end -->"


def load_tips():
    """逐行解析 tips.jsonl，任何一行坏 JSON 立即终止（语料是唯一真相源）。"""
    tips = []
    with TIPS_FILE.open(encoding="utf-8") as f:
        for n, raw in enumerate(f, 1):
            line = raw.strip()
            if not line:
                continue
            try:
                tip = json.loads(line)
            except json.JSONDecodeError as e:
                sys.exit(f"[FATAL] tips.jsonl 第 {n} 行解析失败: {e}")
            for key in ("id", "skill", "cat", "tip"):
                if not str(tip.get(key) or "").strip():
                    sys.exit(f"[FATAL] tips.jsonl 第 {n} 行缺字段 {key}")
            tips.append(tip)
    if not tips:
        sys.exit("[FATAL] tips.jsonl 为空")
    return tips


def interleave(tips):
    """按 skill 轮转交错：保证相邻两天的 tip 来自不同 skill。确定性，无随机。

    轮次 r 取每个 skill 组的第 r 条，按文件内 skill 首次出现顺序轮转。
    """
    order, groups = [], {}
    for tip in tips:
        key = tip["skill"]
        if key not in groups:
            order.append(key)
            groups[key] = []
        groups[key].append(tip)
    out, r = [], 0
    while len(out) < len(tips):
        progressed = False
        for key in order:
            if r < len(groups[key]):
                out.append(groups[key][r])
                progressed = True
        if not progressed:
            break
        r += 1
    return out


def pick(tips, date_str):
    d = datetime.strptime(date_str, "%Y-%m-%d").date()
    return tips[d.toordinal() % len(tips)]


def render_card(tip, date_str):
    src = f"skills/{tip['cat']}/{tip['skill']}/SKILL.md"
    return (
        f"{MARK_START}\n"
        f"## ⭐ 今日一技（{date_str}）\n\n"
        f"> {tip['tip']}\n\n"
        f"—— 出自 [`{tip['skill']}`]({src})，每日自动轮换 · [往期归档](daily/archive/)\n"
        f"{MARK_END}"
    )


def current_section(readme_text):
    if MARK_START not in readme_text or MARK_END not in readme_text:
        sys.exit("[FATAL] README 缺少 daily-tip 标记区（首次部署需人工插入一次）")
    return readme_text.split(MARK_START, 1)[1].split(MARK_END, 1)[0]


def splice(readme_text, card):
    head = readme_text.split(MARK_START, 1)[0]
    tail = readme_text.split(MARK_END, 1)[1]
    return head + card + tail


def archive_line(tip, date_str):
    src = f"../skills/{tip['cat']}/{tip['skill']}/SKILL.md"
    return f"- **{date_str}** — {tip['tip']}（[`{tip['skill']}`]({src})）\n"


def append_archive(date_str, line):
    month_file = ARCHIVE_DIR / f"{date_str[:7]}.md"
    ARCHIVE_DIR.mkdir(parents=True, exist_ok=True)
    new_file = not month_file.exists()
    with month_file.open("a", encoding="utf-8") as f:
        if new_file:
            f.write(f"# 今日一技归档 {date_str[:7]}\n\n")
        f.write(line)


def commit(date_str, tip_id):
    changed = subprocess.run(
        ["git", "status", "--porcelain"],
        cwd=ROOT, capture_output=True, text=True, check=True,
    ).stdout.strip()
    if not changed:
        print("[skip] 无变更可提交")
        return
    env = dict(os.environ)
    stamp = datetime.now(BEIJING).strftime("%Y-%m-%dT%H:%M:%S+08:00")
    env["GIT_AUTHOR_DATE"] = stamp
    env["GIT_COMMITTER_DATE"] = stamp
    subprocess.run(["git", "add", "README.md", "daily/"], cwd=ROOT, check=True)
    subprocess.run(
        ["git", "commit", "-m", f"daily: tip {date_str} ({tip_id})"],
        cwd=ROOT, check=True, env=env,
    )
    print(f"[ok] committed: daily: tip {date_str} ({tip_id})（push 由 workflow/人工执行）")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--date", default=datetime.now(BEIJING).strftime("%Y-%m-%d"))
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    tips = interleave(load_tips())
    tip = pick(tips, args.date)
    card = render_card(tip, args.date)
    line = archive_line(tip, args.date)

    readme_text = README.read_text(encoding="utf-8")
    if args.date in current_section(readme_text):
        print(f"[skip] README 已包含 {args.date} 的 tip（幂等保护）")
        return

    if args.dry_run:
        print(card)
        print()
        print(line.strip())
        print(f"\n[dry] 共 {len(tips)} 条语料，今日命中 {tip['id']}")
        return

    README.write_text(splice(readme_text, card), encoding="utf-8")
    append_archive(args.date, line)
    print(f"[ok] README 已更新，今日命中 {tip['id']} ({tip['skill']})")
    commit(args.date, tip["id"])


if __name__ == "__main__":
    main()
