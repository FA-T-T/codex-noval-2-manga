# Direct English Episode Example

这个示例展示 `codex-noval-2-manga` 的 direct page render 路线。页面 prompt 不使用分镜图，只使用人物参考图。完整 prompt 等于 `prompts/common-direct-english-template.txt` 加对应的 `prompts/page-XX.txt`。

本示例中的故事、角色设定、prompt、人物参考图和漫画页面均为 Codex 工作流生成的演示材料，不包含第三方小说、漫画、动画或受保护角色设计。

![contact sheet](renders/contact-sheet-page-02-11.png)

| Page | Image | Prompt |
| --- | --- | --- |
| 02 | <img src="renders/page-02.png" width="220"> | [page-02.txt](prompts/page-02.txt) |
| 03 | <img src="renders/page-03.png" width="220"> | [page-03.txt](prompts/page-03.txt) |
| 04 | <img src="renders/page-04.png" width="220"> | [page-04.txt](prompts/page-04.txt) |
| 05 | <img src="renders/page-05.png" width="220"> | [page-05.txt](prompts/page-05.txt) |
| 06 | <img src="renders/page-06.png" width="220"> | [page-06.txt](prompts/page-06.txt) |
| 07 | <img src="renders/page-07.png" width="220"> | [page-07.txt](prompts/page-07.txt) |
| 08 | <img src="renders/page-08.png" width="220"> | [page-08.txt](prompts/page-08.txt) |
| 09 | <img src="renders/page-09.png" width="220"> | [page-09.txt](prompts/page-09.txt) |
| 10 | <img src="renders/page-10.png" width="220"> | [page-10.txt](prompts/page-10.txt) |
| 11 | <img src="renders/page-11.png" width="220"> | [page-11.txt](prompts/page-11.txt) |

主要经验是：人物参考足以锚定身份，页面构图可以交给模型，但 direct text 要保持短。符纸、账册、招牌等没有明确 quoted text 的表面，应要求模型画成空白、横线或抽象印记，否则容易出现伪文字。
