# Simple Answer Book 答案之书

一个简约的桌面小组件：心里想一个问题，按一下，得到答案。

![截图](screenshot.png)

- **是 / 否**：翻页，停在“是”或“否”，各一半概率
- **求签**：六十支签，先看签号和等级，再解签，签解只有两个字
- 中英文切换，跟随系统深色模式
- 离线可用，没有账号，也不上传任何数据

## 电脑上用（Windows）

下载仓库（Code → Download ZIP），解压后双击 `open-widget.bat`，会用 Edge 打开一个小窗。

也可以直接用 Chrome 或 Edge 打开 `index.html`。点右上角的图钉，小窗会一直浮在其他窗口上面（需要 116 以上的版本）。

| 按键 | 作用 |
|---|---|
| 空格 / 回车 | 出结果 |
| 1 / 2 | 切换是否、求签 |
| L | 切换中英文 |
| Esc | 关掉记录 |

## 手机上用（iPhone）

`phone/` 里是手机版，带翻书和摇签动画，目前只有中文。需要先开启 GitHub Pages（Settings → Pages → Branch 选 `main`），再用 Safari 打开：

`https://<用户名>.github.io/simple-answer-book/phone/`

点分享 → 添加到主屏幕，联网打开一次，之后断网也能用。

## 改内容

签文在 `index.html` 的 `LOTS` 里，中文和英文写在一起。改完把 `sw.js` 里的版本号加一，已经安装的才会更新。

## English

A small desktop widget that answers yes or no, or draws one of 60 fortune sticks. Open `index.html` in Chrome or Edge and use the pin to keep it above other windows. It works offline and sends nothing anywhere.

结果都是随机的，图个乐。 Results are random and just for fun.

手机版内嵌了 Noto Serif SC 的部分字形（SIL Open Font License 1.1）。
