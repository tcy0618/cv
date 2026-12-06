// 履歷：Typst 版（應徵棒球數據公司的專用版，通用版在 ../202612/）
// 編譯（在 resume/ 底下執行，照片放在 resume/ 共用）：
//   typst compile --root . 202612/resume.typ
// 即時預覽：typst watch --root . 202612/resume.typ
// 各專案的詳細紀錄在 ../旭瑞文化/features/ 等資料夾；這裡只放精簡版。

// ── 版面設定 ────────────────────────────────────────────
#let accent = rgb("#1f5f8b")
#let muted = rgb("#666666")

// 大頭貼：把照片存成同資料夾的 photo.jpg，再把下一行改成 #let photo = "photo.jpg"
#let photo = "../photo.jpeg"  // 照片放在 resume/ 共用，不進版控（.git/info/exclude）

#set document(title: "楊庭彰 — 資深後端工程師", author: "楊庭彰")
#set page(paper: "a4", margin: (x: 1.5cm, y: 0.95cm))
// 英數字用 Helvetica Neue，中文自動退回蘋方
#set text(font: ("Helvetica Neue", "PingFang TC"), size: 9.2pt, lang: "zh", region: "tw")
#set par(leading: 0.54em, justify: false)
#set list(indent: 0.2em, body-indent: 0.5em, spacing: 0.36em, marker: text(fill: accent)[•])
#show link: set text(fill: accent)

#show heading.where(level: 2): it => {
  v(0.25em)
  text(size: 11.5pt, weight: "bold", fill: accent, it.body)
  v(-0.55em)
  line(length: 100%, stroke: 0.6pt + accent)
  v(0.1em)
}

// 一段經歷的標題列：公司／職稱在左，期間在右
#let job(company, title, period) = {
  v(0.3em)
  grid(
    columns: (1fr, auto),
    [#text(weight: "bold", company) #h(0.4em) #text(fill: muted, title)],
    text(fill: muted, period),
  )
  v(-0.25em)
}

// 技能列：類別｜主力｜用過
#let skill-row(category, main, used) = (
  text(weight: "bold", category),
  main,
  text(fill: muted, used),
)

#let sep = [#h(0.45em)·#h(0.45em)]

// 連到 cv repo 的詳細紀錄（路徑相對於 repo 根目錄）
#let cv-base = "https://github.com/tcy0618/cv/blob/main/"
// 有詳細紀錄的條目：標題本身就是連結（藍色），點了跳到 cv repo 對應的頁面
#let proj(name, path) = link(cv-base + path)[#text(weight: "bold", name)]
// 句中的關鍵字連結（不加粗）
#let ref(name, path) = link(cv-base + path)[#name]
#let co(name, path) = link(cv-base + path)[#text(weight: "bold", name)]

// ── 抬頭 ────────────────────────────────────────────────
#grid(
  columns: (1fr, auto),
  align: (left + horizon, right + horizon),
  [
    #text(size: 22pt, weight: "bold")[楊庭彰]
    #h(0.6em)
    #text(size: 12pt, fill: muted)[資深後端工程師]
    #v(-0.3em)
    #text(fill: muted)[
      新北市 #sep
      #link("mailto:b02201026@ntu.edu.tw")[b02201026\@ntu.edu.tw] #sep
      #link("https://github.com/tcy0618")[github.com/tcy0618] #sep
      #link("https://www.linkedin.com/in/%E5%BA%AD%E5%BD%B0-%E6%A5%8A-a5519a194/")[LinkedIn]
    ]
  ],
  if photo != none {
    box(clip: true, radius: 50%, width: 2.1cm, height: 2.1cm, image(photo, width: 2.1cm, height: 2.1cm, fit: "cover"))
  },
)

// ── 簡介 ────────────────────────────────────────────────
== 簡介

約 8 年後端開發經驗，台大數學系畢業。做過遊戲、SDN 網路設備、電商內部系統、影音串流與直播平台。目前在日均約 2,700 萬次 API 請求的直播平台（大型活動與知名主播首播時流量數倍於平日），一邊維護有 8 年歷史的 PHP 系統，一邊獨力從零建置 TypeScript／NestJS 的新產品後端，也是團隊第一個密集用 AI 開發、以規格與 lint／e2e 約束產出的產品。

// ── 技能 ────────────────────────────────────────────────
== 技能

#table(
  columns: (auto, 1fr, 1fr),
  stroke: none,
  inset: (x: 0pt, y: 0.2em),
  column-gutter: 1.2em,
  table.header(
    text(fill: muted, size: 8.5pt)[類別],
    text(fill: muted, size: 8.5pt)[主力（近期正式環境）],
    text(fill: muted, size: 8.5pt)[用過],
  ),
  table.hline(stroke: 0.4pt + luma(200)),
  ..skill-row[語言][TypeScript（Node.js）、PHP、Python][JavaScript、SQL、Shell script],
  ..skill-row[框架][NestJS、Django、Laravel、Slim][Flask、FastAPI、CodeIgniter、workerman],
  ..skill-row[資料庫][MySQL、PostgreSQL、Redis][MongoDB、Elasticsearch（搜尋）],
  ..skill-row[訊息佇列][RabbitMQ（AMQP）、Redis 佇列][Celery、RocketMQ、MQTT、Socket.IO],
  ..skill-row[第三方整合][跨產品串接、FCM v1、個推、Google Play、S3 直傳][遊戲商、金流、簡訊、Google OAuth、OpenAI],
  ..skill-row[前端][營運後台頁面（旭瑞，少量）][jQuery、Bootstrap、Handlebars（SSR）],
  ..skill-row[開發流程][SDD（規格先行＋AI）、自動化測試（單元＋e2e）][TDD],
  ..skill-row[基礎設施][Docker（Dockerfile、Compose）、GitLab CI][Kubernetes、GCP、AWS],
)

#v(0.2em)
*擅長的事*
- *資料庫設計與資料一致性*：MySQL／PostgreSQL 的讀寫分離、分表、交易與鎖設計，併發情境用自動化測試保證。
- *獨立從零建置*：一人完成架構、開發規範、API 與測試（NestJS＋PostgreSQL，約 150 支 API）。
- *資料同步與統計*：排程增量同步與 upsert；在沒有 BI 團隊時，由後端產出每日彙總統計與報表。
- *大型舊系統的清理與重構*：在 8 年歷史、缺乏測試的系統中安全刪除大量下線程式，不破壞既有 API 合約。
- *高流量、快取與線上排查*：高流量產品的快取策略與資料庫調校；用 ELK 追 log 定位線上問題並 hotfix。
- *需求釐清與跨職能溝通*：規格不完整或常改時，先整理成 API 合約與問題清單和 PM 對齊；既有功能不透明時，整理出資料流程，用非技術的語言說明給產品與 QA。
- *帶人與團隊流程*（恆遠期間）：擔任小組負責人，分配工作、code review、協調其他組別，並推動程式碼規範。

// ── 工作經歷 ────────────────────────────────────────────
== 工作經歷 #h(1fr) #text(size: 8pt, weight: "regular", fill: muted)[藍字可點，連到詳細紀錄]

#job[#co("旭瑞文化（浪 Live）", "旭瑞文化/旭瑞文化.md")][資深後端工程師][2024 年 5 月 – 至今]
- #proj("撲克賽事管理 SaaS 後端", "旭瑞文化/projects/撲克賽事管理平台/README.md")（開發中）：與合作協會共同定義、獨力從零建置，涵蓋協會後台、玩家端 App 與賽事鐘（約 150 支 API、202 個測試檔）；訂定架構與開發規範，負責獎金計算、併發控制、快取與檔案上傳。
- #proj("檔期活動後端", "旭瑞文化/projects/直播App後端/features/檔期活動與排行榜.md")：開發 60 檔以上的節慶活動（榜單、任務、抽獎、獎勵下發），處理高併發下的計分一致性與防超抽；配置出錯時，以 DB 紀錄與 log 還原事件並補分。
- #proj("舊程式清理", "旭瑞文化/projects/直播App後端/features/舊程式清理.md")：539 筆 commit 刪除 3,500 個下線檔案（約 125 萬行），不破壞舊版 App 的 API 合約。
- #proj("簡訊驗證碼防刷", "旭瑞文化/projects/直播App後端/features/驗證碼防刷.md")：串接人機驗證並改發自家 token 與廠商解耦；冷卻與次數上限避免付費服務被刷。
- #proj("跨產品與平台整合", "旭瑞文化/projects/直播App後端/README.md")：陪玩聲播房接進浪 Live；FCM、Google Play API 升版；接入影片壓縮服務。
- #proj("營運後台與線上維運", "旭瑞文化/projects/直播營運後台/README.md")：禮物配置重做、報表匯出、活動禮物同步防呆；與客戶端合作逐層排查線上問題。
- #proj("找禮物內部工具", "旭瑞文化/projects/禮物搜尋工具/README.md")：兼任 PM 規劃功能並從零建立（NestJS），每小時增量同步；LLM 語意搜尋並可降級。

#job[#co("恆遠科技", "恒遠科技/恒遠科技.md")][資深後端工程師／小組負責人][2022 年 4 月 – 2024 年 2 月]
- #proj("影音串流平台", "恒遠科技/projects/影音串流平台/README.md")：主要開發者（Python、Django、MySQL、Redis、MongoDB），尖峰約 2,300 rps；負責快取策略、#ref("讀寫分離與分表等資料庫設計", "恒遠科技/projects/影音串流平台/features/資料庫優化.md")、#ref("API 優化", "恒遠科技/projects/影音串流平台/features/api優化.md")、#ref("高流量遊戲排行榜", "恒遠科技/projects/影音串流平台/features/遊戲排行榜.md")、#ref("競標系統", "恒遠科技/projects/影音串流平台/features/競標系統.md")、HLS 加密串流、後台 2FA。
- #proj("大量第三方串接", "恒遠科技/projects/影音串流平台/README.md")：數十家支付服務商（約 180 個支付通道）、3 家遊戲商與簡訊服務；多家雲端儲存封裝成統一介面。
- #proj("測試與重構", "恒遠科技/projects/影音串流平台/features/測試.md")：團隊單元測試大多由我補齊，並以 TDD #ref("重構既有模組", "恒遠科技/projects/影音串流平台/features/refactor.md")；用 ELK 追 log 排查與優化線上問題。

#job[早期經歷][後端工程師][2018 年 11 月 – 2022 年 2 月]
- #co("雲海科技", "雲海科技/雲海科技.md")（2021–2022）：Laravel 後台 web API、PHPUnit 測試、Swagger 文件、raw SQL 調校。
- #co("蝦皮", "蝦皮台灣/蝦皮台灣.md")（2020）：Flask 內部營運工具，以 Celery 將耗時任務移到背景執行；MongoDB＋PostgreSQL。
- #co("越世實業", "越世實業/越世實業.md")（2020）：SDN／SD-WAN 產品後端 RESTful API，主動導入 Laravel。
- #co("星爵科技", "星爵科技/星爵科技.md")（2018–2020）：workerman 遊戲 WebSocket server、Python 多執行緒壓測機器人與數據工具。

// ── 學歷 ────────────────────────────────────────────────
== 學歷與興趣

#grid(
  columns: (1fr, auto),
  [#text(weight: "bold")[國立臺灣大學] #h(0.4em) 數學系 學士],
  text(fill: muted)[2013 – 2018],
)
#v(0.15em)
#text(weight: "bold")[興趣：棒球] #h(0.3em) 國高中打壘球，大學參加棒球校隊與系隊，畢業後持續打壘球至今；2003 年起看中職，近年主看 MLB；fantasy baseball、Baseball Savant 重度使用者；玩棒球遊戲、收藏球員卡。
