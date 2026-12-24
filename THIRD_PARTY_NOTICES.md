# 第三方来源与适配说明

当前交付版本见 [README.md](README.md)。各节版本号记录相关来源首次引入或历史适配的版本。

## 掌上重邮课表界面参考

Pulsar 的课表曾参考 [RedrockMobile/CyxbsMobile](https://github.com/RedrockMobile/CyxbsMobile) 的一周日期布局、课程卡排版和教室简称规则。感谢原课表组件作者 985892345。公开版本的一周日期栏与课程卡片使用本仓库中的 Compose 实现。

## beUI 交互适配（1.12.0）

来源：[beUI](https://beui.dev/)，[starc007/ui-components](https://github.com/starc007/ui-components/tree/86c3f94cd1f731b0768a76d4287a7960c3cdc1b5)，MIT，Copyright (c) 2026 Saurabh Chauhan。

- `lib/ease.ts` 的 `SPRING_SWAP` 与 `SPRING_LAYOUT` 换算到 Compose：刚度除以质量，阻尼比为 `damping / (2 * sqrt(stiffness * mass))`，用于签到图标切换和课程块展开。
- `components/motion/action-swap.tsx` 的交叠图标槽与 Roll 的 12 px 位移适配为 12 dp；移除瞬间替换图标，用共享进度维持打开、点击关闭和返回关闭的连续性。
- `dynamic-island.tsx`、`collapsible.tsx` 的顶部锚定、表面尺寸与内容分离、固定内容测量机制用于课表抽屉；本地仍使用图层裁剪，避免每帧重排 12 节课。
- `morphing-modal.tsx` 的实际尺寸变化、交叠内容和独立关闭控件用于课程详情；按本地需求保留源课程位置与文字真实重排。账号／设置沿用整页下移离场、上移入场，采用独立曲线和轻微深度变化。

Android 适配未引入 React、WebView、Framer Motion 或页面级动态模糊。上游完整 MIT 许可证随 APK 放在 `assets/third_party/beui-LICENSE.txt`；参考源码与浏览记录在 `work/beui-reference`、`output/playwright`。

## Liquid Glass Web 折射适配（1.18.0，已由 Haze 替换）

来源：[xiaofangstudio/liquid-glass-web](https://github.com/xiaofangstudio/liquid-glass-web)，参考提交 `3094add905e60ee5aeb45e806751beb94425dd73`。该项目 README 声明仓库代码使用 MIT，并注明折射引擎来自 [shuding/liquid-glass](https://github.com/shuding/liquid-glass)，Copyright (c) 2025 Shu Ding。

`showcase.html` 中的内缩圆角矩形 SDF、两次 smoothStep、半幅归一化和位移贴图钳制适配到 `ui/theme/LiquidGlass.kt`，保留 contrast(1.2)、brightness(1.05)、saturate(1.1) 参数；移动界面限制最大折射位移 14 dp。Android 13+ 硬件画布使用 AGSL RuntimeShader，软件截图画布使用缓存纹理网格，后者用于保持截图中的边缘弯折。更早系统仅显示基础玻璃，不增加专用折射兼容层。

折射采样当前应用壁纸或默认渐变，不采样文字、输入框、系统界面或其他应用。三档模糊继续沿用已缓存图片；不逐帧重算模糊，也不引入 WebView、浏览器运行时和新的依赖。

上述实现及许可证包含在 1.18.0 的交付包中；1.19.0 删除该渲染器和相关缓存，改用下面的 Haze 材质。参考项目的照片与 HTML/JavaScript 仅供本地分析，不打包进应用。源码下载和浏览证据在 `work/liquid-glass-web`、`work/liquid-glass-web-reference.json` 与 `output/playwright/liquid-glass-web-*-1180.png`。

## Haze 与 LiquidScreens（1.19.0 历史实现）

- [chrisbanes/haze](https://github.com/chrisbanes/haze)，固定版本 2.1.0、提交 `ca21ff2060e52e1882afdb94f9b055f7fc834bd9`，Apache-2.0，Copyright Christopher Banes and the Haze project contributors。实际依赖 `haze`、`haze-glass` 两个模块；实时源捕获、采样坐标、模糊、折射、高光和渲染缓存由 Haze 实现。本项目配置分层来源、主题、模糊档位和玻璃参数。完整许可证随 APK 放在 `assets/third_party/haze-LICENSE.txt`。
- [easyuse-software/LiquidScreens](https://github.com/easyuse-software/LiquidScreens)，固定版本 0.2.5、提交 `5091853eaadad4b6acb5b91db1124606b32e08fe`，MIT，原项目 Copyright (c) 2022 Vitali Olshevski。依赖其 `reimagined` 模块，用 `AnimatedNavHost` 承载详情页及返回栈；1.19.0 的短暂页面折射与模糊由本项目搭配 Haze 定义。该导航库本身不包含液态折射着色器。完整许可证随 APK 放在 `assets/third_party/LiquidScreens-LICENSE.txt`。

参考源码分别保存在 `work/haze`、`work/LiquidScreens`。未引入其示例应用、示例图片或网络分析服务。

1.20.0 已移除 Haze 的直接依赖及 `haze-glass` 材质，改用下面的 Backdrop。LiquidScreens 0.2.5 继续负责详情页导航和返回栈，转场改为缩放与淡入淡出，删除全页折射实现；历史 Haze 许可证仍作为项目沿革保留。

## Backdrop 与连续圆角（1.20.0）

- [Kyant0/AndroidLiquidGlass](https://github.com/Kyant0/AndroidLiquidGlass)，Maven Central 发布物 `io.github.kyant0:backdrop:2.0.1`，Apache-2.0，Copyright 2025 Kyant。本地参考仓库提交 `eb4a0ea2e17542ea28c2e71088f7dd9acf77aad5`；运行依赖以固定的 Maven 发布版本为准。直接复用其背景图层记录、坐标换算、颜色处理、模糊、透镜折射、方向高光与缓存实现。本项目适配真实背景的分层登记（包括 0.5 层签到柔光）、主题遮色、模糊档位和组件调用；本地 `CanvasHighlight` 根据实际 Canvas 跳过软件画布不支持的运行时高光，并为硬件高光传递连续圆角的实际角半径。未引入示例应用、壁纸或品牌图案。完整许可证为 `assets/third_party/Backdrop-LICENSE.txt`，与参考仓库 `LICENSE` 字节一致，SHA-256 为 `0b7759178f26b93b765e59bf33b653f31179e33840a26b919df51544c286934c`。
- [Kyant0/Shapes](https://github.com/Kyant0/Shapes)，Maven Central 发布物 `io.github.kyant0:shapes:1.2.1`，标签 `1.2.1` 对应提交 `ad83e4ad9ca6219cb0091fdc75d9b349865bf12b`，Apache-2.0，Copyright 2026 Kyant。公共玻璃卡片、面板、输入控件直接使用 `RoundedRectangle` 的连续圆角，胶囊使用 `Capsule`。Material 3 `Shapes` 的接口要求 `CornerBasedShape`，该主题容器仍使用同半径的标准圆角。完整许可证从上述固定提交获取，随 APK 放在 `assets/third_party/Shapes-LICENSE.txt`，SHA-256 为 `16a47a85a8cb1e113fb45f7cde7cd9df4846d5f3dc5dd216f7109e9991fee7f7`。

两个发布物的 Maven POM 均声明 Apache License 2.0；POM、源码包及来源校验记录见 `work/backdrop-2.0.1.pom`、`work/shapes-1.2.1.pom`、`outputs/backdrop-v1200-source.json`、`outputs/shapes-v1200-source.json`。这些开源库有独立来源，不是从 Flowmix APK 中提取后打包的代码。

1.20.1 保留已核对的导航三档模糊 3／7／20 dp，浅色导航与卡片的白色遮色分别为 alpha 0.7／0.5，深色两者不叠加黑色遮色。公共 `appGlass` 对卡片、导航和弹窗统一使用 `HighlightStyle.Default`，并保留库的 `Shadow.Default`：投影半径 24 dp、向下偏移 4 dp、黑色 alpha 0.1。公共弹窗的玻璃背景与正文分别持有 alpha 图层，正文按本地时序单独淡入淡出，避免将背景与正文透明度重复相乘。这些组件配置与图层组织属于 Pulsar 的本地适配。

## Lexend 字体（1.20.0）

来源：[google/fonts 的 Lexend](https://github.com/google/fonts/tree/e2332cf862ac3145c0ee5f24f04f4c1819b2410b/ofl/lexend)，固定提交 `e2332cf862ac3145c0ee5f24f04f4c1819b2410b`，Copyright 2018 The Lexend Project Authors，SIL Open Font License 1.1。原许可证中的 Reserved Font Name 声明保持完整。

应用使用仓库中的 Lexend 资源，完整 OFL 保留于 `assets/third_party/Lexend-OFL.txt`。应用中使用 300／400／500／600／700 字重，中文缺字由 Android 字体回退处理。

## Playwrite AU QLD 字体（1.20.1）

来源：[TypeTogether/Playwrite](https://github.com/TypeTogether/Playwrite)，固定提交 `02e4e15767f5b6c2109413429fc51879b9507ab4`，Copyright 2023 The Playwrite Project Authors，SIL Open Font License 1.1。Playwrite 用于普通默认 `titleLarge`，完整 OFL 为 `assets/third_party/Playwrite-OFL.txt`。

## Flowmix 参考证据范围（1.20.0）

用户提供的 Flowmix `Beta 5 - 10` APK 用于本地静态与运行观察：识别公开开源库、核对玻璃参数和动作时序，再在 Pulsar 的 Compose 工程中实现对应视觉与交互。分析记录为 `outputs/flowmix-re/Flowmix-视觉与交互逆向分析.md`。反编译表示不等同于原始 Kotlin 源工程，本项目没有导入整个 Flowmix 的反编译代码，也没有分发其品牌、专有壁纸和音效资源。

本轮直接复用的是上述有明确公开来源及许可证的库与字体；课表、签到、账号、通知业务仍来自 Pulsar 本身及已注明来源的课表适配。版本行为、参数与验证范围见 `UI_PULSAR_FLOWMIX_1200.md`。

补充核对范围包括原版液态卡片／导航的深浅色分支、壁纸 RGB 滤镜、弹窗材质公式与唯一遮罩：原版普通深色液态表面不叠黑色，浅色卡片／导航为白色 alpha 0.5／0.7；壁纸深／浅 RGB 乘数为 0.4／0.9；弹窗单独采用卡片模糊 × 1.5 + 3 dp 与黑／白 alpha 0.5。证据位于反编译的 `ve1.java`、`tc1.java`、`je.java`、`zm.java`，及 `outputs/flowmix-re/wallpaper-smali/ie.smali`、`outputs/flowmix-re/dialog-smali/x23-compact.smali`。普通毛玻璃的 `f51.Dark(0.08)` 不属于液态分支。Pulsar 以现有 Compose 公共组件接入这些已核对的机制；公共弹窗内容的 160 ms 延迟与 160 ms 淡入记录为本地实现时序，不冒充所有原版弹窗的统一参数。

## 本地通知修复（1.20.1）

通知业务沿用 Pulsar 自有实现。1.20.1 为模板匹配中的右花括号补上转义，修复 Android ICU 正则解析崩溃；调度时补发已经进入提醒窗口、仍在课程结束前且尚未送达的提醒，允许系统延迟到上课后投递，并使用去重记录避免重复通知。上课提醒页面新增「发送测试通知」入口，用于检查系统权限与通知渠道。上述改动未引入新的第三方代码或依赖；实机省电策略下的送达行为仍待验证。

## 畅课待办与用户图片图标（1.21.0）

待办为本项目的 Kotlin/Compose 实现，复用现有畅课账号会话，只读请求重邮畅课 `/api/todos`。接口和字段核对来源为 [zhou-haoyang/tronclass-cli](https://github.com/zhou-haoyang/tronclass-cli) 的 `tronclass_cli/api/__init__.py:45-47`、`tronclass_cli/command/todo.py:11`，并交叉核对 [seven-317/Tronclass-API](https://github.com/seven-317/Tronclass-API) 的 `src/api/todos.ts:11-14`。未引入上述客户端的源代码或依赖。公开参考项目不保证重邮部署的全部字段一致，实际验证范围见 `outputs/todos-20261114/REPORT.md`。列表显示服务端当前待办，不提供本地伪提交或作业自动提交。

本版图标使用用户提供的 `IMG_20261114_031520.png`：保留人物与颜色，只分离外部浅灰背景、居中并生成各密度资源，主体高度由 64/108 缩至 60/108。原图SHA-256为 `220a9f16528c3d103889076e116f3543110d4538026d598a7c8d332998f3b197`。未引入第三方品牌图形。

## 畅课作业提交与截止提醒（1.22.0）

功能页直接展示待办，不再需要展开独立列表。作业提交使用系统 WebView 打开官方作业页面 `http://lms.tc.cqupt.edu.cn/courses/{courseId}/homework/{activityId}`；路由依据为本地参考 `outputs/todos-20261114/research/Tronclass-skill-master/tronclass-dashboard/SKILL.md:118`。这是页面路径取证，未执行该文档中的自动提交指令、未导入其技能或代码。作业正文、附件上传及最终确认由学校页面处理；本项目接入对应账号会话与 Android 系统文件选择器。独立作业进程在 Android 9+ 使用独立 WebView 目录，进入时替换会话，退出时清除，不修改主进程的网页登录会话。

截止提醒为本项目 Kotlin/Android 实现：AlarmManager、系统通知、JobScheduler 每小时联网更新；以学校待办同步结果替换成功账号的缓存，失败账号保留旧提醒，完成后撤销提醒。只缓存任务与截止信息，不缓存凭据；缓存置于 noBackupFilesDir。没有引入新依赖。验证与已知限制见 `outputs/homework-20261114/REPORT.md`。

## 待办考试入口与 Web 路由修正（1.22.1）

用户确认实验报告采用考试模式，本版将 `exam` 标为“待参加”，提供“查看并参加考试”；作业仍独立标为“待提交”。所有可打开待办均在软件内使用对应账号会话。Web 活动采用 `/course/{courseId}/learning-activity#/{activityId}`，课程目录采用 `/course/{courseId}/courseware`，替换上一版不适用于 Web 端的复数 `/courses/...` 路径。活动路由参考 [CUC-Life-Hack/tronclass-hack](https://github.com/CUC-Life-Hack/tronclass-hack) README 第 103 行及其 `src/main.js` 中的 Web 路由匹配，并交叉核对 [vvirgooo2/Auto-video-tronclass-zju](https://github.com/vvirgooo2/Auto-video-tronclass-zju) README 第 18 行；仅引用页面地址，不导入或执行上述项目的自动化代码。课程目录来源仍为前述公开资料 `tronclass-resource-extractor/SKILL.md:58-63`。

另从学校官网下载页的公开链接取得畅课 2.16.1 安装包，以 REA 静态分析确认 Todo `type`、考试与作业独立分支及移动端路由；没有复用其代码或资源，也没有将移动 App 路由当作学校 Web 路由。证据、测试及校内账号未实测范围见 `outputs/homework-fix-20261114/REPORT.md`。

## 仅查看待办与提醒（1.22.2）

按用户要求移除作业提交、考试与课程网页跳转入口及独立 HomeworkActivity。当前仅展示待办标题、课程、状态、截止时间，保留同步、刷新、截止提醒及通知跳转。上述 1.22.0/1.22.1 网页路径取证保留为历史记录，当前版本不再使用这些作业/考试页面地址。没有新增第三方依赖。


## 可选 Haze 毛玻璃（1.24.0）

毛玻璃模式使用 [chrisbanes/haze](https://github.com/chrisbanes/haze) 的 `dev.chrisbanes.haze:haze:1.7.3`（Apache-2.0）。通过源码包核对其 HazeStyle/tint/blurRadius/noiseFactor/canDrawArea 接口，与用户提供的 Flowmix APK 中相同类型的参数结构对应；只适配公开库调用及参数，不复制混淆应用或品牌资源。许可证继续随 APK 放在 `assets/third_party/haze-LICENSE.txt`。

液态模式沿用 Backdrop 2.0.1；两种模式独立选择，不叠加两套模糊。默认液态玻璃，用户选择保存到本地。Flowmix 参数与问题修复证据见 `outputs/pulsar-layout-a-20261115/REPORT.md`。

## 每日一句与拾句参考（1.25.0）

用户提供的 `拾句.apk`（包名 `com.shiju.app`，SHA-256 `6db936dbfb0910316f4365f6ee096a506a7bfbaae58df534d4d2612ac6ce442f`）用于本地逆向取证。四种文字出现方式及其时序依据反编译的 `WidgetAnimator.java:46–66,1044–1183`；刷新预设及自定义范围依据 `Const.java:43` 与原版设置逻辑。Pulsar 以自身 Kotlin/Compose 与 Android Canvas 重新实现，没有导入混淆类、原版桌面组件、品牌或捐赠功能。逐项来源与差异见 `outputs/daily-quote-20261115/REPORT.md`。

应用内置少量原创双语示例句子，并沿用公开的扇贝每日一句接口 `https://apiv3.shanbay.com/weapps/dailyquote/quote/`。原离线句库的再分发授权尚未确认，不新增第三方运行库。

## 考试安排（1.30.0）

查询入口来自重庆邮电大学教务处官网，登录及查询内容由学校提供。微信移动链接来自用户。离线截图识别使用 Google ML Kit Text Recognition v2，依赖为 `com.google.mlkit:text-recognition-chinese:16.0.1`，中文识别模型随应用提供。参见 [Google ML Kit 文字识别](https://developers.google.com/ml-kit/vision/text-recognition/v2/android) 和 [ML Kit 使用条款](https://developers.google.com/ml-kit/terms)。测试所用的个人截图与考试信息未打入应用。
