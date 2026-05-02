# codex-noval-2-manga

🚀 用 Codex 写小说，用 Image 2 画漫画，把分镜继续交给 Seedance 2.0 这类影视生成工具。`codex-noval-2-manga` 是一个面向 Codex CLI 和 Codex App 的小说到漫画 direct-render skill bundle。它把小说、短篇、章节摘录或原创故事材料，整理成可以被图像生成 agent 直接执行的漫画生产包：剧本、视觉设计、角色参考、页面 prompt、逐页渲染命令和质量检查。

过去，小说创作常常是一条很窄的路。作者先写文字，等待读者，等待市场验证，等待足够大的成功，才可能获得漫画或动画改编机会。这个顺序不是创作规律，而是生产资料稀缺造成的行业路径。图像生成 agent，例如 Image 2，以及 Seedance 2.0 这类影视生成工具，正在把这条路改写。一个作者不再只能把故事停留在文字里。你可以先让 Codex 帮你写出小说和漫画脚本，再让 Image 2 生成黑白漫画页，最后把稳定的漫画分镜、角色和镜头语言交给视频生成工具继续推进动画化。

这不是“一键替代创作”。真正有价值的仍然是故事判断、人物压力、镜头选择和连续性管理。这个仓库解决的是另一件事：让普通创作者第一次拥有一条可复制、可检查、可迭代的路径，从小说出发，当天看到漫画形态，并把漫画继续变成影视分镜资产。人人都可以开始写小说。人人都可以用 agent 把自己的小说推向漫画。新的创作工业，不应该只属于已经成功的人。

![示例总览](examples/direct-english-episode/renders/contact-sheet-page-02-11.png)

## 这个仓库是什么

`codex-noval-2-manga` 包含四个 Codex skills、安装脚本、检查脚本、direct-render 示例、页面 prompt、角色参考图和 10 页示例漫画页。当前推荐路线是“详细漫画页脚本 + 共享风格 DESIGN.md + 人物参考图 + GPT Image 2 / Image 2 direct page render”。它默认不要求单独的 storyboard PNG，因为本仓库的示例实验显示，在很多早期漫画生产场景里，精确页面脚本、稳定角色参考和严格 prompt 约束，比额外传入粗分镜更容易得到自然页面构图。

这个项目的核心判断很简单。小说改漫画的难点不是先画一张漂亮图，而是保持故事压力、人物身份、场景连续性、道具证据链和对白经济性。图像模型负责生成页面，Codex 负责把故事拆成它能执行的生产语言。

## 内容与版权声明

本仓库不包含第三方小说、漫画、动画、角色设定、分镜、版权图像或受保护的设计资产。仓库中的示例小说片段、角色设定、视觉说明、prompt、角色参考图和漫画页面，均来自 Codex 辅助生成与本地工作流实验，用于展示小说到漫画的技术路径。项目与 OpenAI、ByteDance、Seedance 或任何相关商标所有者没有官方从属关系；文中产品名只用于说明可接入的创作工具类型。

代码、文档、skills、示例 prompt、示例设计材料和示例图像按 [Apache License 2.0](LICENSE) 发布。使用者仍应对自己的输入素材、生成结果、商用发布和平台合规负责。

## 目录结构

```text
codex-noval-2-manga/
├── AGENT_GUIDE.md
├── LICENSE
├── NOTICE
├── README.md
├── install.sh
├── scripts/
│   ├── check_install.sh
│   └── render_example_page.sh
├── skills/
│   ├── manga-adaptation-pipeline/
│   ├── manga-script-adaptation/
│   ├── manga-visual-design/
│   └── manga-image-prompt/
└── examples/
    └── direct-english-episode/
        ├── character-references/
        ├── design/
        ├── prompts/
        ├── renders/
        ├── reviews/
        └── script/
```

`manga-adaptation-pipeline` 是总控 skill。`manga-script-adaptation` 负责把故事变成漫画页脚本。`manga-visual-design` 负责 `DESIGN.md`、人物参考和风格稳定。`manga-image-prompt` 负责把页面脚本写成符合 GPT Image 2 / Image 2 direct render 使用方式的最终页面 prompt。Agent 安装、启动和故障处理请直接读 [AGENT_GUIDE.md](AGENT_GUIDE.md)。

## 安装前提

你需要一个可用的 Codex 环境，CLI 或 App 均可。默认 skill 安装目录是 `~/.codex/skills`，也可以通过 `CODEX_HOME=/path/to/codex-home` 改到别处。

渲染后端依赖 `gpt-image-2-skill`。本仓库不打包后端 skill，因为图像后端应作为独立能力维护。默认查找路径是：

```bash
~/.codex/skills/gpt-image-2-skill/scripts/gpt_image_2_skill.cjs
```

如果你的后端 skill 安装在别的目录，渲染前设置：

```bash
export MANGA_GPT_IMAGE2_SKILL_ROOT=/path/to/gpt-image-2-skill
```

默认 provider 是 Codex 后端。如果你要走 OpenAI API 后端，需要先让 `gpt-image-2-skill` 能访问 `OPENAI_API_KEY`，然后渲染时设置：

```bash
export MANGA_IMAGE_PROVIDER=openai
```

## 一键安装

在仓库根目录运行：

```bash
./install.sh
```

安装脚本会把 `skills/manga-*` 复制到 `${CODEX_HOME:-$HOME/.codex}/skills/`。安装后检查：

```bash
./scripts/check_install.sh
```

如果你使用 Codex App，安装后建议新开一个会话；如果 App 没刷新 skill 列表，重启 App。Codex CLI 通常重新进入会话即可读取新 skill。

## 快速试跑示例

这个命令会用示例的共同 prompt、page 02 prompt 和 Lin Wen 人物参考重新生成第 2 页。它会消耗 1 次图像额度。

```bash
./scripts/render_example_page.sh 02
```

输出默认写到：

```text
examples/direct-english-episode/renders/regenerated-page-02.png
```

可以指定其他页：

```bash
./scripts/render_example_page.sh 06
./scripts/render_example_page.sh 11
```

页面 06 到 10 会自动使用 Lin Wen 和 Zhou Xiaoman 的人物参考。页面 11 会额外使用 Zhou Dahe 成人参考。

## 完整流程

完整流程的核心不是先画分镜，而是先把故事写成可以被页面 prompt 拍摄的脚本。一个合理顺序是：准备 `source/raw`，生成 source manifest，做剧本改编，生成视觉设计，写页面 prompt，做两轮 prompt review，先试跑 1 页，然后按额度顺序串行渲染。

创建新项目骨架：

```bash
python3 ~/.codex/skills/manga-adaptation-pipeline/scripts/bootstrap_project.py ./my-manga-project --project-name my-manga-project
```

把小说、短篇、章节摘录或你自己的故事素材放入：

```text
my-manga-project/source/raw/
```

生成 source manifest：

```bash
python3 ~/.codex/skills/manga-adaptation-pipeline/scripts/build_source_manifest.py ./my-manga-project
```

在 Codex CLI 或 Codex App 中调用总控 skill，可以直接写：

```text
[$manga-adaptation-pipeline] "读取 source/raw 中的故事素材，改编成一话 30 页黑白漫画。使用 direct page render 路线：先写详细 page script，再建立 DESIGN.md 和人物参考，再生成英文对白页面 prompt。不要生成分镜草稿。先试跑 1 页，确认风格后再继续。"
```

如果你的界面不支持 `[$skill]` 形式，也可以写：

```text
使用 $manga-adaptation-pipeline 处理当前项目。目标是一话 30 页，黑白硬线日式漫画，人物参考优先，英文对白直接进入画面，不使用分镜模块。
```

生成的关键文件通常是：

```text
script/source-diagnostic.md
script/adaptation-treatment.md
script/beat-sheet.md
script/page-script.md
script/cut-merge-ledger.md
design/DESIGN.md
design/characters/
design/renders/
prompts/page-XX-reviewed-render.txt
prompts/page-XX-two-round-review.md
renders/pages/
renders/quota-ledger.md
qc/
```

页面渲染必须走 wrapper，而不是直接调用通用图像工具：

```bash
~/.codex/skills/manga-adaptation-pipeline/scripts/render_with_gpt_image2.sh images edit \
  --prompt "$PROMPT" \
  --ref-image path/to/character-reference.png \
  --out renders/pages/page-02.png \
  --format png \
  --quality high \
  --size 1088x1536
```

## 单模块流程

你可以只调用某一个模块。这样适合调试，也适合把流程接入自己的项目管理方式。

### 只做剧本改编

```text
[$manga-script-adaptation] "根据 source/raw 中前 10 章，选取最适合改编的一段，创作一话 30 页漫画脚本。每页给出 page goal、entry/exit state、reader question、conflict pressure、environment burden、object continuity、suggested page rhythm、key visual moments、direct-render text 和 page-turn beat。"
```

这个模块不写最终图像 prompt，也不渲染。它的产物应该足够详细，让后续 agent 不重读原文也能写页面 prompt。

### 只做视觉设计

```text
[$manga-visual-design] "为当前漫画项目建立 DESIGN.md。风格倾向线条感重的黑白日式漫画，白底，扎实黑线，禁止彩色、灰雾、数码晕染和伪文字。先生成人物设计 brief，再生成人物参考图 prompt。"
```

视觉模块的重点是稳定风格和人物身份。最终页面默认只传人物参考图，场景和道具图主要作为设计记忆，不默认作为 render reference。

### 只做页面 prompt

```text
[$manga-image-prompt] "读取 design/DESIGN.md 和 script/page-script.md，为第 02 页生成 GPT Image 2 页面 prompt。只使用人物参考图，不使用分镜图。英文对白直接写入图像，但每页文字保持短而精确。"
```

页面 prompt 必须包含共同风格锁、人物参考索引、页面 story function、suggested page rhythm、key visual moments、exact quoted text、text policy、change/preserve contract 和技术参数。

检查 prompt 是否过 gate：

```bash
python3 ~/.codex/skills/manga-image-prompt/scripts/check_prompt_ready.py ./my-manga-project 02
```

### 只做渲染

如果 prompt 已经存在，可以单独渲染。默认建议先渲染一页。确认风格没有彩色化、人物没有漂移、英文对白没有严重错字后，再串行继续。

```bash
MANGA_IMAGE_PROVIDER=codex \
MANGA_IMAGE_JSON_EVENTS=1 \
~/.codex/skills/manga-adaptation-pipeline/scripts/render_with_gpt_image2.sh images edit \
  --prompt "$(cat prompts/page-02-reviewed-render.txt)" \
  --ref-image design/renders/lin-wen-character-sheet.png \
  --out renders/pages/page-02.png \
  --format png \
  --quality high \
  --size 1088x1536
```

不要并行渲染页面。并行会让失败模式更难定位，也会更快消耗额度。

## Prompt 规则

这个版本的 prompt 结构遵循一个固定顺序：输出用途、参考图权限、`DESIGN.md` 风格锁、页面故事功能、连续性与物件锁、页面节奏与关键画面、对白与文字、禁止项、change/preserve contract、技术参数。

黑白漫画项目中，任何彩色参考都只能提供身份和结构，不能提供色彩、光照、材质渲染方式或页面布局。每个页面 prompt 都必须重复这一点。

英文对白可以直接让图像模型生成，但要接受一个限制：模型对小字、道具表面文字、招牌、符纸、账册很容易产生伪文字。实践中最稳的策略是只让模型渲染少量气泡文字；没有明确 quoted text 的符纸、纸条、账本和招牌，都要求画成空白、横线、抽象印记或非语言墨痕。出版级页面应把文字独立成后期 lettering layer。

## 当前示例

示例目录是 [examples/direct-english-episode](examples/direct-english-episode)。它展示的是一个黑白漫画 direct-English batch：页面 02 到页面 11，每页 1088x1536，`png`，`quality high`。完整 prompt 的构成方式是：

```text
prompts/common-direct-english-template.txt
+ prompts/page-XX.txt
```

共同 prompt 在 [common-direct-english-template.txt](examples/direct-english-episode/prompts/common-direct-english-template.txt)。脚本资料在 [script/](examples/direct-english-episode/script)，风格资料在 [design/DESIGN.md](examples/direct-english-episode/design/DESIGN.md)，人物参考在 [character-references/](examples/direct-english-episode/character-references)。

### 人物参考

| 角色参考 | 图片 |
| --- | --- |
| Lin Wen | <img src="examples/direct-english-episode/character-references/lin-wen-character-sheet-v2-strict-ink.png" width="220"> |
| Zhou brothers | <img src="examples/direct-english-episode/character-references/zhou-brothers-character-sheet-v3-outline-ink.png" width="220"> |
| Zhou Dahe adult crop | <img src="examples/direct-english-episode/character-references/zhou-dahe-adult-reference-crop.png" width="220"> |

### 每页图片和 prompt

| Page | 成品图 | Page prompt |
| --- | --- | --- |
| 02 | <img src="examples/direct-english-episode/renders/page-02.png" width="220"> | [page-02.txt](examples/direct-english-episode/prompts/page-02.txt) |
| 03 | <img src="examples/direct-english-episode/renders/page-03.png" width="220"> | [page-03.txt](examples/direct-english-episode/prompts/page-03.txt) |
| 04 | <img src="examples/direct-english-episode/renders/page-04.png" width="220"> | [page-04.txt](examples/direct-english-episode/prompts/page-04.txt) |
| 05 | <img src="examples/direct-english-episode/renders/page-05.png" width="220"> | [page-05.txt](examples/direct-english-episode/prompts/page-05.txt) |
| 06 | <img src="examples/direct-english-episode/renders/page-06.png" width="220"> | [page-06.txt](examples/direct-english-episode/prompts/page-06.txt) |
| 07 | <img src="examples/direct-english-episode/renders/page-07.png" width="220"> | [page-07.txt](examples/direct-english-episode/prompts/page-07.txt) |
| 08 | <img src="examples/direct-english-episode/renders/page-08.png" width="220"> | [page-08.txt](examples/direct-english-episode/prompts/page-08.txt) |
| 09 | <img src="examples/direct-english-episode/renders/page-09.png" width="220"> | [page-09.txt](examples/direct-english-episode/prompts/page-09.txt) |
| 10 | <img src="examples/direct-english-episode/renders/page-10.png" width="220"> | [page-10.txt](examples/direct-english-episode/prompts/page-10.txt) |
| 11 | <img src="examples/direct-english-episode/renders/page-11.png" width="220"> | [page-11.txt](examples/direct-english-episode/prompts/page-11.txt) |

这批页面说明 direct render 路线是可行的。页面 04 到 11 保持了稳定的黑白线稿、清楚的人物身份和基本可读的英文对白。页面 03 暴露了一个真实问题：市场符纸和小道具上仍可能出现伪文字。这个问题不应该通过恢复分镜模块解决，而应该通过更强的 text policy 和后期 lettering 解决。

## Codex App 使用建议

在 Codex App 中打开这个仓库或你的漫画项目目录。安装 skill 后，新开会话，直接用自然语言触发 skill。App 场景下最实用的方式是先让 Codex 写脚本和 prompt，不急着渲染。等 prompt review 通过后，再明确说“先渲染第 1 页试跑”。如果结果过关，再继续批量串行生成。

可以这样开始：

```text
使用 $manga-adaptation-pipeline。把当前 source/raw 中的故事改编成一话 30 页漫画。黑白硬线日漫风格，背景白底，人物参考优先，英文对白直接进入图像。不要生成分镜草稿。先产出 script 和 DESIGN.md，再产出 page 02 的 prompt，审查后只渲染一页。
```

## Codex CLI 使用建议

CLI 下建议先用脚本创建项目骨架，再进入 Codex 会话。你可以把所有产物保存在项目目录中，让后续会话继续读写。

```bash
python3 ~/.codex/skills/manga-adaptation-pipeline/scripts/bootstrap_project.py ./my-manga-project
cd ./my-manga-project
codex
```

进入会话后输入：

```text
使用 $manga-script-adaptation 读取 source/raw，先完成 page-script.md。页面脚本要能直接支持 GPT Image 页面生成，不要写分镜 JSON。
```

脚本完成后再输入：

```text
使用 $manga-visual-design 建立 DESIGN.md 和人物参考 prompt。风格必须保持纯黑白线稿，不允许灰雾、彩色、数码晕染和伪文字。
```

最后输入：

```text
使用 $manga-image-prompt 为第 02 页生成 direct English page prompt。只传人物参考。prompt 经过两轮审查后再调用 render wrapper。
```

## 额度策略

图像额度有限。推荐策略是每次改变 prompt 模式后只渲染一页。通过后再串行生成后续页面。不要并行渲染。修复只用于人物身份错乱、风格漂移、画面不可读、剧情关键物件错误或剧情关键文字错。轻微构图丑、气泡换行差异、非关键道具伪字，不建议立刻消耗修复额度。

## 许可证

本仓库按 [Apache License 2.0](LICENSE) 发布。版权与示例来源说明见 [NOTICE](NOTICE)。
