# shadowrocket-config

个人维护的 iOS [Shadowrocket](https://apps.apple.com/app/shadowrocket/id932747118) 配置：**国内直连 / 国外代理 + 去广告**。

规则优先引用 GitHub 高星上游（本仓只维护补丁与七猫等专项），手机端订阅后自动拉取。

## 自动更新上游规则

仓库已配置 GitHub Actions：每天北京时间 05:00 定时把 blackmatrix7 / NobyDa 等高星规则拉取到 `rules/upstream/`，有变更就自动 commit。

- Workflow：`.github/workflows/sync-upstream-rules.yml`
- 也可在 GitHub → Actions → **Sync upstream rules** → Run workflow 手动跑
- `daily.conf` / `adblock.conf` 已改为订阅本仓镜像地址，手机「更新配置」即可吃到最新合入

## 日常推荐

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/daily.conf
```

1. 首页选中代理节点  
2. 全局路由选 **配置**  
3. 下载并选中本配置 → 重连 VPN  
4. 设置 → 订阅：打开「打开时更新 / 自动后台更新」

## 上游来源（高星）

| 来源 | Stars（约） | 本仓用法 |
| --- | ---: | --- |
| [Johnshall/Shadowrocket-ADBlock-Rules-Forever](https://github.com/Johnshall/Shadowrocket-ADBlock-Rules-Forever) | 32k+ | 可选整包备选：`sr_ad_only.conf` / `lazy_group.conf` |
| [blackmatrix7/ios_rule_script](https://github.com/blackmatrix7/ios_rule_script) | 29k+ | `Advertising` + `Advertising_Domain` + `ChinaMax` + `ZhihuAds` |
| [NobyDa/Script](https://github.com/NobyDa/Script) | 8k+ | `Surge/AdRule.list` |
| [fmz200/wool_scripts](https://github.com/fmz200/wool_scripts) | 6k+ | 参考；路径级可按需自加模块 |
| 本仓 | — | `cn-apps-reject` / `cn-direct` / 七猫模块 |

完整 Advertising 体积较大，首次下载与每次更新会慢一些，属正常。

## 仅去广告（不翻墙）

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/adblock.conf
```

## 仓库结构

| 路径 | 用途 |
| --- | --- |
| `daily.conf` | 日常：分流 + 高星去广告 + 本仓补丁 |
| `adblock.conf` | 纯去广告（FINAL DIRECT） |
| `rules/cn-apps-reject.list` | 国内常用 App 广告域名补丁 |
| `rules/cn-direct.list` | 国内直连补丁（配合 ChinaMax） |
| `rules/custom-reject.list` | 你自己的补漏 |
| `modules/qimao-adblock.sgmodule` | 七猫路径级（需 HTTPS 解密） |

## 可选模块

通用路径级 / 开屏（blackmatrix7，需 MITM）：

```
https://raw.githubusercontent.com/blackmatrix7/ios_rule_script/master/rewrite/Shadowrocket/AdvertisingLite/AdvertisingLite.sgmodule
```

七猫：

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/modules/qimao-adblock.sgmodule
```

## 局限

视频贴片、信息流原生广告、检测 VPN/MITM 的 App（如七猫阅读页）无法靠规则 100% 去除。误杀时把域名从 REJECT 改为放行，或写进更高优先级的 DIRECT。

## License

个人自用。上游规则版权归原作者。
