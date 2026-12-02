# juxu-voice

**juxu-voice** 是 [句序（Juxu）](https://github.com/nameoverflow/juxu) 的独立语音输入与文字整理核心仓库，采用纯 [Geisha](https://github.com/geisha-lang/geisha.gsa) 编写，面向 macOS 与 iOS 双端共享。

## 仓库组成

- **`src/`（纯 Geisha 包 `juxu_voice`）**：零 UI、零平台依赖的双端共享核心库：
  - `config.gsa`：语音配置、JSON 编解码、解耦的 ASR × Polish 路由（支持**云端 BYOK**、**混合极速：本地识别 + 云端整理**、**100% 本地离线**）。
  - `prompt.gsa`：上下文裁剪与隐私黑名单策略、Prompt 注入防护、ASR 热词/上下文构造、口语整理与选中文本改写 Prompt、幻觉过滤与文本规范化。
  - `stabilizer.gsa`：流式局部转写稳定器（`VoicePartialStabilizer`）与延迟埋点时间线（`VoiceSessionTimeline`）。
- **`helpers/juxu-qwen-asr/`**：macOS Apple Silicon 常驻 Qwen3-ASR 0.6B MLX 推理辅助进程，支持独立构建与按需分包下载（`make engine-tarball`），不再拖大主输入法安装包体积。

## 验证与构建

```sh
make check          # Geisha 类型检查
make test           # 运行纯 Geisha 单元测试
make qwen-helper    # 构建 macOS Qwen3-ASR 辅助进程与 mlx.metallib
make engine-tarball # 打包可按需下载的 macOS 本地引擎分包
```

## 开源协议

本项目核心代码采用 [WTFPL v2](LICENSE) 协议；`helpers/juxu-qwen-asr/` 的第三方归属声明见其目录内 `THIRD_PARTY_NOTICE.md` 与 `LICENSE.speech-swift`。
