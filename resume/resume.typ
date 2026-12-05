// 履歷：Typst 版
// 編譯：typst compile resume.typ        （產生 resume.pdf）
// 即時預覽：typst watch resume.typ
// 各專案的詳細紀錄在 ../旭瑞文化/features/ 等資料夾；這裡只放精簡版。

// ── 版面設定 ────────────────────────────────────────────
#let accent = rgb("#1f5f8b")
#let muted = rgb("#666666")

// 大頭貼：把照片存成同資料夾的 photo.jpg，再把下一行改成 #let photo = "photo.jpg"
#let photo = none

#set document(title: "楊庭彰 — 資深後端工程師", author: "楊庭彰")
#set page(paper: "a4", margin: (x: 1.5cm, y: 0.95cm))
// 英數字用 Helvetica Neue，中文自動退回蘋方
#set text(font: ("Helvetica Neue", "PingFang TC"), size: 9.3pt, lang: "zh", region: "tw")
#set par(leading: 0.58em, justify: false)
#set list(indent: 0.2em, body-indent: 0.5em, spacing: 0.42em, marker: text(fill: accent)[•])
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

約 8 年後端開發經驗，台大數學系畢業。做過遊戲、SDN 網路設備、電商內部系統、影音串流與直播平台。目前在日均約 2,700 萬次 API 請求的直播平台（大型活動與知名主播首播時流量數倍於平日），一邊維護有 8 年歷史的 PHP 系統，一邊獨力從零建置 TypeScript／NestJS 的新產品後端；日常以 Claude Code 等 AI 工具輔助開發與 review。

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
  ..skill-row[語言][PHP、TypeScript、Python][JavaScript（Node.js）、SQL、Shell script],
  ..skill-row[框架][NestJS、Slim、Django、Laravel][Flask、FastAPI、CodeIgniter、workerman],
  ..skill-row[資料庫][MySQL、PostgreSQL、Redis][MongoDB、Elasticsearch（搜尋）],
  ..skill-row[訊息佇列][RabbitMQ（AMQP）、Redis 佇列][Celery、RocketMQ、MQTT、Socket.IO],
  ..skill-row[第三方整合][跨產品串接、FCM v1、個推、Google Play、S3 直傳][遊戲商、金流、簡訊、Google OAuth、OpenAI],
  ..skill-row[前端][][jQuery、Bootstrap、Handlebars（SSR 後台頁面）],
  ..skill-row[測試][Jest（單元＋e2e）、testcontainers][Django TestCase、factory-boy、PHPUnit],
  ..skill-row[開發流程][SDD（規格先行＋AI agent 實作與 review）][TDD],
  ..skill-row[基礎設施][Docker、Docker Compose、GitLab CI][Kubernetes、GCP、AWS（S3、SES、ECR）],
  ..skill-row[可觀測性][ELK（log 查詢與線上排查）、pino 結構化 log][],
  ..skill-row[開發工具][Git、Claude Code、Cursor][SVN],
)

#v(0.2em)
*擅長的事*
- *大型舊系統的清理與重構*：在 8 年歷史、缺乏測試的 codebase 中安全刪除 3,500 個下線檔案，逐一確認無引用。
- *併發與資料一致性*：用交易、列鎖、固定取鎖順序與條件式更新（CAS）處理報名、結算、錢包流水與活動計分的同時操作，並用真實 DB 的 e2e 重現搶跑。
- *高流量、快取與線上排查*：日均 2,700 萬次請求產品的快取策略與資料庫調校；用 ELK 追 log 定位線上問題並 hotfix。
- *帶人與團隊流程*：曾任小組負責人（分配工作、code review、跨組溝通）；把 review 發現轉成 lint 規則。

// ── 工作經歷 ────────────────────────────────────────────
== 工作經歷

#job[旭瑞文化（浪 Live）][資深後端工程師][2024 年 5 月 – 至今]
- *撲克賽事管理 SaaS 後端*（2026/9 起）：獨力從零建置（NestJS、TypeScript、PostgreSQL、Redis），涵蓋協會後台、玩家端 App 與賽事鐘，約 150 支 API、202 個測試檔。
- *舊程式清理*（2025/10–12）：539 筆 commit 刪除 3,500 個下線活動與舊 API 檔案（約 125 萬行）。
- *檔期活動後端*：開發 60 檔以上的節慶活動（榜單、任務、抽獎、獎勵下發），處理消費高併發下的計分與獎勵一致性。
- *跨產品與平台整合*：把陪玩（PlayOne）的聲播房接進浪 Live，以 AMQP 延遲任務同步進房狀態；推播遷到 FCM v1 並排查個推問題、Google Play 訂閱 API 升版。
- *影音轉檔*：把影片壓縮服務（ffmpeg CRF＋VMAF 依畫質自動壓縮、webp 動圖）接進浪 Live，以 RabbitMQ 觸發；調整轉檔參數與 webp 長度，S3 上傳改用 STS AssumeRole。
- *找禮物內部工具*（2026/6–9）：從零建立（NestJS），每小時增量同步、交易 upsert；LLM 語意搜尋並可降級。
- *營運後台與線上維運*：禮物配置 CRUD 重做、權限改查 DB、財務報表匯出；用 ELK 排查線上問題並 hotfix。

#job[恆遠科技][資深後端工程師／小組負責人][2022 年 4 月 – 2024 年 2 月]
- 影音串流平台主要開發者（Python、Django、MySQL、Redis、MongoDB），尖峰約 2,300 rps；負責快取策略、資料庫與 API 優化、高流量遊戲排行榜、競標系統、HLS 加密串流、後台 2FA。
- *大量第三方串接*：數十家支付服務商（約 180 個支付通道）、3 家遊戲商 API（PG、OB、瓦力）與簡訊服務；把多家雲端儲存（S3、COS、KS3、B2）的上傳封裝成統一介面，呼叫端不需知道廠商細節。
- *小組負責人*：分配工作、code review、協調其他組別；推動程式碼規範。
- *測試與重構*：團隊單元測試大多由我補齊，並以 TDD 重構既有模組；用 ELK 追 log 排查與優化線上問題。

#job[早期經歷][後端工程師][2018 年 11 月 – 2022 年 2 月]
- *雲海科技*（2021–2022）：Laravel 後台 web API、PHPUnit 測試、Swagger 文件、raw SQL 調校。
- *蝦皮*（2020）：Flask 內部營運工具，以 Celery 將耗時任務移到背景執行；MongoDB＋PostgreSQL。
- *越世實業*（2020）：SDN／SD-WAN 產品後端 RESTful API，主動導入 Laravel。
- *星爵科技*（2018–2020）：workerman 遊戲 WebSocket server、Python 多執行緒壓測機器人與數據工具。

// ── 學歷 ────────────────────────────────────────────────
== 學歷

#grid(
  columns: (1fr, auto),
  [#text(weight: "bold")[國立臺灣大學] #h(0.4em) 數學系 學士],
  text(fill: muted)[2013 – 2018],
)
