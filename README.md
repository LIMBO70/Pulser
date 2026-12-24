# Pulsar

基于 winSignIn 的重庆邮电大学 Android 工具应用：签到、周课表、待办查看与本地提醒。

## 下载

安装包及后续更新见 [Gitee 发行版](https://gitee.com/limboyjz/pulsar/releases)。GitHub 提供可自行构建的源码。

## 当前版本

1.30.0 / versionCode 76，applicationId 为 `org.example.winsignin`。最低 Android 8.0（API 26），targetSdk 36，compileSdk 37。原生库仅支持 arm64-v8a。

- 签到：账号密码登录、网页登录、会话刷新、二维码／数字／位置签到。
- 课表：周视图、课程详情、上课前通知及自定义提醒文字。
- 待办：只读查看与截止提醒，不包含软件内作业／考试提交。
- 个性化：默认深色、深浅模式、壁纸、主题色、字体与字号；默认使用液态玻璃，也可选 Haze 毛玻璃。
- 每日一句：日期下方纯正文，点击刷新、每日刷新，四种文字动效随机；关于页使用系统等宽字体。

## 1.30.0 考试安排

- 打开「功能 → 考试安排 → 查询我的考试」。入口来自[重庆邮电大学教务处](https://jw.cqupt.edu.cn/)的[考试安排](https://jwzx.cqupt.edu.cn/tysfrz/navication.php?id=stuKsap)。在校方页面登录并核对学生身份。Android 9 及以上使用独立 WebView 会话，Android 8 或设备缺少 WebView 时使用系统浏览器。
- 在线查询使用教务系统的登录状态，不向该网页自动填入畅课凭据。换人使用时，在考试查询页点「清除会话」。浏览器登录状态由浏览器管理。若网络受限，请尝试校园网、学校 VPN 或微信入口。
- 学校[考试与监考移动页](http://jwzxm.cqupt.edu.cn/mjwzx2022/ks/index.php)仅允许微信访问。点「微信查询入口」复制地址，在微信内打开。账号和密码只应在校方 HTTPS 统一认证页面填写。
- 离线查看时，选择「导入截图」或「粘贴文字」，核对课程名称、考试类型、编号、周次、星期、时间、考场与座位号，再确认保存。可多次导入同一学期不同截图。不同学期将提示替换，未识别时间的条目不导入。截图请尽量保留完整场次，长图可分段导入。
- 在线与离线记录相互独立。截图使用随包提供的中文识别模型，不上传图片。确认后的记录按首个本地账号隔离，未登录时归入本机访客。可在「编辑」中更正，或「清空」本机离线考试表。考试变更以学校最新页面为准。

## 1.29.2 课表日程与学期统计

- 点击课表中的空白格，格内出现「＋」和描边，底部显示星期和节次。再次点击同一格新建日程。点其他空格会改选，翻周或退出课表会取消选择。尚未同步教务课表时，可在同步页面选择「使用空白课表」。
- 新建时自动填入所选日期和时间，可快捷选择连续 1–4 节，或手动调整起止时间。支持单次、每周或隔周重复，限当天，重复期限最长两年。修改和删除重复日程作用于整个系列。
- 日程与课程共用同一套课表卡片，点击日程可编辑或删除，重叠时点卡片选择要查看的项目。横跨多个节次时按覆盖的节次显示，完全落在课间或上课时段外的日程显示在最近节次，实际时间以编辑框为准。点击左上角周次可按日期跳转。
- 过去的课程保持原来的颜色和文字亮度。当前课程仍有描边，下一节保留倒计时。
- 「功能 → 学期统计」直接显示课程数、次数、节数、早八、周负荷、星期分布和常用教室。只汇总教务排课，不计个人日程或实际出勤。已移除原有日程列表、找搭子和学期纪念卡。旧版个人日程仍保存在本机，切换账号不会删除。

## 待办与课程备注

- 待办按置顶状态和截止时间排列。向左或向右滑动顶卡，或点击「翻一张」，都会把顶卡移到底部，下一张在原位升起。轻拖后松开会回弹。最后一张翻过后回到第一张。只有一项时不显示翻卡控件。
- 点开课程后选择「课程备注提醒」。可以编辑每次上课的通用备注，或为某个日期单独设置。清空单次备注后保存即可恢复通用备注。开启上课通知后，备注会随提醒一起发送。旧版的未勾选物品保留在提醒文字里。
- 课表、日程和桌面小组件统一使用教务课程名和自动配色。旧版设置的简称和固定颜色不再显示。

## 日程与桌面组件

- 长按安卓桌面空白处，在小组件列表找到 Pulsar。可添加「下一项与今日安排」「空闲时间计算器」或「整周课表」。今日安排和整周课表均包含个人日程，点击主体打开课表。桌面会展示课程及日程内容，请按隐私需要选择是否添加。
- 空闲小组件按北京时间 08:00–22:30 计算，扣除课程、日程、路程和午饭时间。路程和午饭默认分别为 10、45 分钟，点击空闲组件可调整。系统省电或无精确闹钟权限时，组件切换可能推迟。
- 待办卡支持循环翻动和按钮切换。点「管理」可置顶、隐藏、编辑本地备注或单独设置提前量。隐藏不代表已提交，也不停止提醒。需开启「功能 → 提醒」中的待办截止提醒并授予通知权限。课程提醒支持时长预设、自定义分钟、通知预览和测试。
- 断网时可读取上次成功同步的课表、待办和公告。没有可用课表时空闲计算只参考个人日程。个人日程、课程偏好和待办快照使用本机密钥加密，卸载或清除应用数据前请留意无法恢复的本地记录。

## 1.28.0 维护版

- 同一畅课账号重新登录时沿用本地账号标识、设备标识、顺序和启用状态。合并需要服务端返回相同的非空账号 ID。
- 学期外显示状态提示。跨周时，停在本周的视图跟随新的一周，手动翻到的其他周保持不变。没有归属标识的旧课表需重新同步。
- 课表页面结构异常时拒绝用错误结果覆盖缓存。待办截止日期解析失败时保留该账号上一次同步的提醒。
- 统一认证密码只提交到学校 HTTPS 登录域名。限制带身份信息的网络请求跳转，避免将网络故障误报为登录过期。

## 发布公告

在 Gitee 的 `limboyjz/pulsar` 仓库 `master` 分支根目录编辑 `announcements.json`。应用启动时检查最新公告，首次看到或标题、日期、正文更新时自动弹出；内容不变时不会重复弹出。所有公告仍可在「功能 → 公告」查看和刷新。公告是公开内容，只在文件内填写可以公开的信息。

应用更新直接读取同一仓库的正式发行版。创建 `v主版本.次版本.修订版本` 标签，填写发行版说明并上传同包名、同签名的 APK 附件即可，无需 `update.json`。

```json
[
  {
    "title": "维护通知",
    "date": "2026-11-18",
    "body": "这里填写公告正文。\n用换行分开段落。"
  }
]
```

支持最多 30 条公告，按日期从新到旧排序。标题最多 100 字，正文最多 4,000 字，文件总长度不超过 64,000 个字符。清空为 `[]` 即下架全部公告。

## 代码与构建

Kotlin / Jetpack Compose UI，Rust / UniFFI / JNA 业务桥接；CameraX + 内置 ML Kit 扫码。玻璃依赖 Backdrop 2.0.1、Haze 1.7.3；不要直接将 Haze 升级到曾出现主线程死循环的 2.x。

需要 JDK 21、Android SDK 37 / Build Tools 37.0.0、Rust stable、Android NDK r27 或更新版本、cargo-ndk 4.x。设置 `JAVA_HOME`、`ANDROID_NDK_HOME`，并使 Cargo 与 Android SDK 工具可用。

```powershell
rustup target add aarch64-linux-android
cargo install cargo-ndk --locked
Push-Location rust
cargo test --locked --lib
cargo clippy --locked --lib -- -D warnings
cargo ndk -t arm64-v8a -P 26 -o ../app/src/main/jniLibs build --release --locked --lib
Pop-Location
./gradlew.bat :app:testDebugUnitTest :app:lintRelease :app:assembleRelease
```

先构建 Rust，再构建 APK。`.so` 不进入 Git，发行打包会检查原生库是否已生成。`rust/.cargo/config.toml` 保持 16 KiB ELF 段对齐。重新生成 Kotlin 绑定时启用 `bindgen` 特性：

```powershell
Push-Location rust
cargo run --features bindgen --bin uniffi-bindgen -- generate --library target/aarch64-linux-android/release/libwinsignin.so --language kotlin --out-dir ../work/generated-bindings
Pop-Location
```

生成内容先与现有绑定核对，不手改自动生成的 `rust/winsignin.kt`。

Release 开启 R8 与资源压缩，包位于 `app/build/outputs/apk/release/app-release-unsigned.apk`。使用受控 keystore、zipalign `-P 16` 与 apksigner 完成签名。`assembleOptimized` 使用同样的压缩配置及本机 debug keystore，供现有测试安装覆盖使用。签名文件与密码不得提交到仓库。

Windows 本机生成可覆盖历史安装的发布包时，先按上文重新编译 Rust 库，再运行 `./build-release.ps1 -RunTests`。脚本校验 APK 对齐、包名、版本、ABI、调试标记和历史签名。在 `outputs/` 下生成 APK 和 SHA-256 文件，R8 的 mapping 单独放在 `outputs/private/`，仅供维护者留存。长期归档时另行妥善备份历史签名密钥，切勿随 APK 分发。

## 验证

```powershell
./gradlew.bat :app:connectedDebugAndroidTest
./gradlew.bat -PtestOptimized :app:connectedOptimizedAndroidTest
```

默认设备测试覆盖玻璃、页面交互、扫码资源释放和通知。`testOptimized` 切换到独立发布冒烟测试源码 `src/releaseSmokeTest`，验证 R8 后的 Rust/JNA、内置二维码模型、真实 Keystore 迁移和发布安全配置。通知测试需开启系统通知权限、通知渠道与精确闹钟权限；测试应在专用设备或模拟器执行。

发布前还需：验证最终签名 APK、覆盖安装保留数据、至少三次冷启动、检查 crash buffer，并在实体设备验收学校登录／签到和省电状态下的通知送达。模拟器通过不替代校内真实账号验收。

GitHub Actions 工作流 `.github/workflows/android.yml` 自动执行 Rust 测试、Clippy、Android 单测、Lint 与未签名 Release 构建；第三方 Action 固定到已核验的提交。工作流不上传密钥、不签名、不发布 Release。本地已验证对应构建命令，远程工作流尚未运行。

## 数据与安全

- 账号 JSON 使用 Android Keystore AES-GCM 加密，兼容旧 JSON 与单账号数据迁移；读取失败保留原数据，需用户确认后才重置。
- 课表缓存使用 Keystore 加密，按第一个账号的本地 ID 隔离；系统备份及设备迁移不导出应用数据。
- Release 关闭 WebView 调试。WebView 与 CameraX 在离开页面后释放；后台暂停签到列表轮询。
- 网络响应有大小上限。学校仍依赖的 HTTP 域名仅在平台网络配置中单独放行；Rust 网络栈不受该平台配置约束，学校 HTTP 传输本身仍未加密。
- 每日一句在线历史最多保留 365 条；开源版内置少量双语示例，支持在线更新、历史缓存与自选壁纸。

## 发布边界与来源

当前可覆盖安装的交付沿用既有开发证书。归档时应私下保存已有发行包对应的签名密钥和 R8 mapping，便于覆盖安装和还原崩溃栈。开源版使用程序绘制的默认壁纸、图标与头像标记。校园跑模拟功能和关于页音乐仅留在本地版本。签名材料和本地构建输出不入库。

开源库、字体及参考来源见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

项目源码采用 [MIT 许可证](LICENSE)。第三方组件适用各自的许可证。
