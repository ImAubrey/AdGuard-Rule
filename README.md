# AdGuard 过滤器订阅镜像

原始订阅地址保持不变。域名规则和 AdGuard 过滤器由 [ImAubrey/v2ray-rules-dat](https://github.com/ImAubrey/v2ray-rules-dat) 一起生成。主仓外置库发布成功后，独立同步任务核对八个文件的 SHA-256，随后将完整快照与 [SHA256SUMS](SHA256SUMS) 一起推送到本仓 `main`。源站未更新、校验失败时继续使用原版本。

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

自动同步由[主仓工作流](https://github.com/ImAubrey/v2ray-rules-dat/actions/workflows/block-list.yml)负责，独立于本仓 Actions 和本地定时器。需要重试时，在该工作流的 `master` 分支手动运行并勾选 `mirror_only`。这只同步已发布的快照，不重建规则。

在本仓根目录可用 `sha256sum -c SHA256SUMS` 验证全部订阅。备用脚本支持在干净的 `main` 检出目录中复查源站与镜像差异。

```bash
bash scripts/sync-adguard.sh --check
bash scripts/sync-adguard.sh --verify-download
```

紧急情况下维护者可用已有 Git 身份执行 `--publish`。它只会快进发布八个校验过的文件和对应清单，拒绝覆盖未提交改动或未推送的提交。
