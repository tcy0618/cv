# 影音串流平台

期間：2022/4 ～ 2024/2
角色：主要後端開發者、小組負責人

## 是什麼
影音串流與直播平台，含短影音、長影片、貼文、直播、遊戲、商城等功能；同一套後端服務多個 App（以 app code 區分）。

## 技術棧
- 語言：Python
- 框架：Django、Django REST framework、Celery
- 資料庫：MySQL、Redis、MongoDB
- 訊息佇列：RabbitMQ、RocketMQ、MQTT（IM）
- 儲存：AWS S3、騰訊 COS、金山 KS3、Backblaze B2、FastDFS
- 可觀測性：ELK、Elastic APM
- 測試：Django TestCase、factory-boy、Faker、fakeredis、freezegun、parameterized

## 做了什麼
- 串接三方(金流/支付/遊戲)
  - 支付：數十家支付服務商，程式碼中約 180 個支付通道代碼（微信、支付寶、銀行卡、抖音等，多為聚合支付商）
  - 遊戲：PG、OB、瓦力三家遊戲商 API，加上遊戲錢包與遊戲紀錄
  - 簡訊驗證碼
- 雲端儲存上傳模組化
  - 專案同時用到 AWS S3、騰訊 COS、金山 KS3、Backblaze B2、FastDFS 等多家儲存（並非全部由我串接）
  - 我把上傳功能抽成統一的 Uploader 介面（上傳、上傳附屬檔、刪除、複製），呼叫端只依賴介面，不需要知道背後是哪家廠商；換廠商或多家同步只改模組內部
- 影音：mp4 轉 HLS、AES 加密串流檔與直播圖片
- 即時訊息與佇列：MQTT（IM）、RocketMQ
- 後台：營運後台的功能（活動設定、審核、報表等）跟著對應的前台功能一起寫在各功能文件裡
- 錢包與提現：主流程很少變動，多半是在既有框架下增減功能；更多時候是確認正常流程，以及以這些資料表為來源拉報表
- 其他接觸過的模組：僅讀程式碼、補測試、或以其資料表拉資料
  - 商城與訂單、支付周邊（冷卻、檢查、大額用戶配置）、用戶風控與驗證碼、直播、代理、渠道包、VIP 與兌換碼、客服工單、邀請碼
- [同一套後端拆出新 App（多產品 app code）](features/多產品拆分.md)
- [遊戲排行榜(高流量、高數據量)](features/遊戲排行榜.md)
- [資料庫優化](features/資料庫優化.md)
- [api優化](features/api優化.md)
- [忠實幸運金（用戶行為聚合＋登入時預熱）](features/忠實幸運金.md)
- [報表與數據統計](features/報表與數據統計.md)
- [域名動態替換](features/域名替換.md)
- [內容模組：快取與串流輸出](features/內容快取與串流輸出.md)
- [小說內容自動匯入（串接爬蟲服務）](features/小說爬蟲串接.md)
- [即時通訊（IM／私訊）與跨服務溝通](features/即時通訊.md)
- [App 幾乎不強更：後端的彈性設計與緊急補救](features/不強更下的後端彈性.md)
- [競標功能(子用戶系統)](features/競標系統.md)
- [重構(performance-wise/readability-wise)](features/refactor.md)
- [單元測試與 API 測試（覆蓋率約 10% → 65% 以上）](features/測試.md)
- 後台二次驗證登入(OTP/2FA)
