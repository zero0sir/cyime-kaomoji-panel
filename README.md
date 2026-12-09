# CyIME 流行顔文字（面板插件）

**下载（永远指向最新版）：** <https://github.com/zero0sir/cyime-kaomoji-panel/releases/latest/download/kaomoji-panel.xipk> ｜ [全部版本与更新日志](https://github.com/zero0sir/cyime-kaomoji-panel/releases)

为 [CyIME 输入法](https://github.com/Cyletix/CyIME) 的表情面板补充 Simeji 风格的流行颜文字。CyIME 自带颜文字以欧美风为主、日语日常分类偏少偏老；本插件通过官方 EmojiPlugin 接口，在 **Emoji 标签页**新增 9 个分类、396 条精选颜文字（流行 / 笑・草 / 泣・ぴえん / 照れ・推し / 挨拶・日常 / 謝罪・焦り / 怒・真顔 / 動物 / 驚き・応援），2 列大格显示，长款不截断。

## 安装

1. 下载 `kaomoji-panel.xipk`，在 CyIME 插件管理中从文件安装并启用。
2. 打开键盘 → 表情键 → Emoji 页，分类条里即可看到新增的 9 个分类；面板会记住上次停留的分类。

## 在线词库

内置词库离线可用。词库更新时，在插件设置页点「更新在线词库」即可同步 [jp-kaomoji-dict](https://github.com/zero0sir/jp-kaomoji-dict) 的最新版（经 jsDelivr 下发，校验条数后才落库，失败保留旧库）。

**注意：更新完成后，请在插件管理页把本插件关闭再打开一次，表情面板才会刷新（这是 CyIME 本体的加载行为）。**

## 已知限制（CyIME 本体行为，非插件缺陷）

- 插件分类只能出现在 Emoji 页，不能进入「颜文字」页（该页只读本体数据）。
- 表情面板的搜索搜不到插件条目；点过的插件颜文字不会进入「最近使用」。
- 少数颜文字在不同手机字体下字形略有差异。

## 许可

插件代码 MIT。词库条目为 Unicode 符号组合的整理集合，来源见词库仓说明。
