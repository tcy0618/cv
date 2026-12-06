# 浪 Live App 後端

期間：2024/5 ～ 至今（主要 release 分支上約 1,587 筆去重 commit）

## 技術棧
- 語言：PHP 8.4、Node.js（即時聊天室）、Python（影片轉檔）
- 框架：Slim 3
- 資料庫：MySQL、Redis（多套）、Elasticsearch
- 訊息佇列：RabbitMQ（AMQP）、自家非同步任務佇列
- 外部服務：FCM v1、個推、Google Play Developer API、AWS S3（STS）
- 可觀測性：ELK

## 服務分工
- **App 後端（PHP）**：一般的客戶端請求。
- **即時聊天室（Node.js、Socket.IO）**：接收客戶端的上報事件、聊天室互動。
- **用戶狀態服務（狀態機）**：另一組維護的 Node.js 服務，維護用戶狀態並負責私訊等即時推送；我沒有改過它的程式碼，但日常工作和它密切相關。
- 三者怎麼配合（例如看播時長：聊天室收上報、狀態機維護狀態、App 後端計時），以及出問題時怎麼跨服務追查，見 [看播任務的排查案例](features/線上問題排查.md#看播任務的時長計算錯誤)。

## Features
- [檔期活動與排行榜（主線）](features/檔期活動與排行榜.md)：約 65 檔活動，排行榜相關 commit 173 筆；高流量、高度客製化、消費計分一致性。
- [日常線上問題排查（與客戶端合作）](features/線上問題排查.md)：由後往前逐層確認資料；貼圖、家族紅包、看播任務三個案例。
- [大規模舊程式清理](features/舊程式清理.md)：539 筆 commit 刪除 3,500 個檔案（約 125 萬行）。
- [refactor for readability](features/refactor.md)：可讀性重構的做法與團隊分享。
- [簡訊驗證碼防刷](features/驗證碼防刷.md)：開放中港澳手機號碼時加上人機驗證；改用自家 token 與廠商解耦，換 token 的 API 本身也有冷卻與次數上限。
- [第三方服務升版](features/第三方服務升版.md)：FCM 升到 HTTP v1（API key 改成 token）、個推離線過期時間、Google Play 訂閱 API。

## 其他
- **Redis 雙寫改造（2025/12，未上線）**：既有快取與資料改成同時寫入新舊兩套 Redis，作為搬遷前置，涉及 78 個檔案（service、排程、腳本）。後續搬遷沒有推進到上線。
- **用戶資料快取重構**：用戶資料快取改成可部分重載；加 request scope 查詢快取，榜單改讀快取。
- **跨產品串接：陪玩（PlayOne）↔ 浪 Live（2024/11 ～ 2025/10）**：類似 IG／Threads 的模式，讓陪玩的聲播房出現在浪 Live。串接對方 server、同步房間與用戶狀態、私訊分享房間、聲播排行榜入口；把進房通知搬到 AMQP，並新增延遲任務與 consumer，解決多端登入時用戶不在列表的問題。
- **影音轉檔：DBO 影片壓縮（2024/9 ～ 2025/9）**
  - DBO（Dynamic BitRate Optimizer）是既有的 Python worker：用 ffmpeg CRF 降碼率，再以 Netflix VMAF 評估畫質，取不低於門檻的最小檔案；另外產生縮圖與 webp 動圖。目的是降低卡頓與 CDN 成本。
  - 我的部分：把它接進浪 Live，並調整轉檔參數（`yuv420p`／`high` profile）、webp 長度與動圖幀數。
  - App 後端：新增影片服務，依情境（用戶上傳、主播）透過 RabbitMQ 觸發壓縮並接 callback。
  - 影片轉檔服務（Python）：壓縮後上傳 S3 改用 STS AssumeRole 臨時憑證（2024-09-03）；調整 webp 長度與壓縮指令。
- **即時聊天室**：批次禁言 API（開播時由 App 後端非同步呼叫）、短影音進房互動（戳一戳）、修正聊天室沒回 response 導致 App 後端呼叫逾時。
- **與狀態機的資料同步**：用戶換房時，同步寫入狀態機使用的 Redis；修正 App 後端通知狀態機的判斷邏輯（2024/12）。
- **Python 與 PHP 之間的溝通機制**：自製 Python（kombu）與 PHP 透過 Redis／RabbitMQ 溝通的機制。
- 配合 BI 的埋點與索引、過期 Redis key 清理腳本。
