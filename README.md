# AdGuard 过滤器订阅镜像

原始订阅地址保持不变。域名规则和 AdGuard 过滤器由 [ImAubrey/v2ray-rules-dat](https://github.com/ImAubrey/v2ray-rules-dat) 一起生成。外部同步任务每四小时检查同一份快照的八个文件，通过 SHA-256 校验后同步到 `main`。源站未更新、校验失败时继续使用原版本。

| 订阅 | 用途 |
| --- | --- |
| [rule/all.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/rule/all.txt) | 汇总列表，也是外置库 ADGUARD-GITHUB 的同源文本 |
| [rule/adgh.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/rule/adgh.txt) | AdGuard Home 的域名和正则分类 |
| [rule/domain.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/rule/domain.txt) | 域名规则 |
| [rule/regex.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/rule/regex.txt) | 正则分类 |
| [rule/hosts.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/rule/hosts.txt) | Hosts 格式 |
| [rule/modify.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/rule/modify.txt) | 带修饰符等规则 |
| [rule/mylist.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/rule/mylist.txt) | 参与汇总的手写规则 |
| [single-custom-list.txt](https://raw.githubusercontent.com/ImAubrey/AdGuard-Rule/main/single-custom-list.txt) | 独立私人分类 |

修改规则请到[主仓规则目录](https://github.com/ImAubrey/v2ray-rules-dat/tree/master/block-list/adguard)。订阅源、手写规则和独立私人分类分别在 `upstreams.txt`、`mylist.txt` 和 `single-custom-list.txt` 中维护。原 Java 工程仅作历史参考，直接修改本镜像的文本会在同步时被覆盖。

[查看主仓生成记录](https://github.com/ImAubrey/v2ray-rules-dat/actions/workflows/block-list.yml) · [同步脚本](scripts/sync-adguard.sh) · [旧版说明](https://github.com/ImAubrey/AdGuard-Rule/blob/5bb6de39ff4c000ead79ec183a2ea66a7c48c2af/README.md)


## 镜像维护

当前由独立的定时任务执行同步。仓库内的 Actions 入口仅作备用，运行需要仓库允许 Actions。
在本仓库的干净 `main` 检出目录中使用已有 Git 身份执行以下命令。检查模式不会发布文件。

```bash
bash scripts/sync-adguard.sh --check
bash scripts/sync-adguard.sh --verify-download
```

维护者可使用 `--publish` 同步。脚本固定读取域名主仓已发布的 `block-list` 提交，仅写入经过校验的八个订阅文件，拒绝覆盖本地改动或未推送的提交。若切换到其他同步方式，请先停止旧的定时任务。
