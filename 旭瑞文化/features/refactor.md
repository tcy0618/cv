- provided some insight of existing source code


## flow
- create example and practices refactor practice after discuss with team lead and senior engineers
- demo/sharing with real project practice
- display experienced repository pattern example and discuss


## refactor practices
- use enum instead of magic number
- use object instance instead of array
- split business logic and data service/repository/config先拆出
- 繼承跟trait關係
  - 活動 class 繼承 class `BaseClass`, use trait `Trait`, 但 trait 內部有些 function 是依賴 trait 的使用者去定義某些 attribute, 但是卻沒有加以限制, 且也導致某些沒有使用到 trait 類 method 卻需要定義這些 attribute, 從子類 class 去看是有點 confusing, example:
  ```php
  class Trait
  {
    public function getConfig()
    {
        return static::$config;  // not defined in trait
    }
  }

  class ActualClass
  {
    use Trait;
    public static $config = [];
  }
  ```

  - 除不多的共用service外使用到這個trait的都是活動class, 需要重新思考他是不是需要是一個trait, 或是abstract class?
- naming
  - SECONDS => 其實是使用到相關 redis key 的 expire time
  - variable內有一些數字，容易看了不知道在表達什麼
  - PROM_LIMIT => 省略了幾個字但提高誤導機率
- 同檔活動的多個sub活動都寫在同個活動class => 鑑於既有autoRoute架構，建議保留活動class以及entrypoint，sub活動獨立class，交由活動 class 的 entry point去 trigger/控制flow


## core concept:
```mermaid
graph TD;
    Controllers .-> CoreServices;
    Controllers --> Services;

    Services -->CoreServices;
    Services --> Repositories;
    Services --> Constants/RedisKeys/Configs;

    CoreServices --> Constants/RedisKeys/Configs;
    CoreServices --> Repositories;
    Repositories --> Constants/RedisKeys/Configs;
```


## 新增檔案/資料夾:
- 共用
  - Constants
  - Dataclasses
  - CoreServices
  - RedisKeys
- by 活動
  - Controller(entrypoint of API/scripts/微組件)
  - 活動資料夾
    - RedisKeys
    - Configs
    - Services
    - Repositories(should be removed)


## 問題:
CoreServices 使用到根據活動客製化的 Configs/RedisKeys 時，若使用動態綁定class/instance到CoreService的static variable上
- 優
  - 能保持原本理想的結構
- 缺
  - 雖然能work但IDE沒辦法幫助到我們
  - SubActivityService/活動Controller內使用到Config/RedisKeys class instance，由於是存在變數，除非手動specify type，不然IDE也不會幫忙
  - 沒辦法靜態檢查到是否有typo/漏掉實作的method等

Services 繼承 CoreServices，CoreServices內就能使用 static::xxx
- 優
  - 只要在各自活動的subclasses綁定該期活動客製化的Config/RedisKeys
- 缺
  - 很奇怪，還是有原本的問題

折衷，共用的一樣做綁定，by活動的可以直接調用


## conclusion
- magic number先改
- 剩下的優先順序:
  - 商業邏輯慢慢拆出去
  - 剩下再討論
- self-made DI to solve the problem above


## final version(example)
```PHP

class ActivityConfig
{
  // ...
}


class RedisKey extends BaseRedisKey
{
  // ...
}

class ActivityCoreService
{
  private $configGetter, $redisKeyGetter;
  public function __construct($configGetter, $redisKeyGetter)
  {
      $this->configGetter = $configGetter;
      $this->redisKeyGetter = $redisKeyGetter;
  }

  // ...
}

class SubActivityService
{
    private $redisDb = null;

    /** @var ActivityConfig $configGetter */
    private $configGetter;
    /** @var RedisKey $redisKeyGetter */
    private $redisKeyGetter;
    /** @var ActivityCoreService $coreService */
    private $coreService;

    public function __construct(
      ActivityConfig $configGetter,
      RedisKey $redisKeyGetter,
      ActivityCoreService $coreService
    ) {
      $this->configGetter = $configGetter;
      $this->redisKeyGetter = $redisKeyGetter;
      $this->coreService = $coreService;
    }

    // ...
}


class ActualActivityClass
{
  // self-made DI
  private static $instance = null;
  /** @var ActivityConfig $configGetter */
  private $configGetter;
  /** @var RedisKey $redisKeyGetter */
  private $redisKeyGetter;
  /** @var SubActivityService $service */
  private $service;
  /** @var ActivityCoreService $coreService */
  private $coreService;

  private function __construct(
    $configGetter,
    $redisKeyGetter,
    SubActivityService $service,
    ActivityCoreService $coreService
  ) {
    $this->configGetter = $configGetter;
    $this->redisKeyGetter = $redisKeyGetter;
    $this->service = $service;
    $this->coreService = $coreService;
  }

  public static function getInstance(): self
  {
    if (!is_null(self::$instance)) {
        return self::$instance;
    }

    $configGetter = new ActivityConfig();
    $redisKeyGetter = new RedisKey();
    $coreService = new ActivityCoreService(
        $configGetter,
        $redisKeyGetter
    );
    self::$instance = new self(
        $configGetter,
        $redisKeyGetter,
        new SubActivityService(
            $configGetter,
            $redisKeyGetter,
            $coreService
        ),
        $coreService
    );
    return self::$instance;
  }
}


```