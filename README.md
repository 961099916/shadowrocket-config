# shadowrocket-config

个人维护的 iOS [Shadowrocket](https://apps.apple.com/app/shadowrocket/id932747118) 去广告配置。默认**全局直连 + 广告 REJECT**，可当作纯去广告工具；也可只订阅本仓规则，叠到你现有分流配置上。

## 订阅（推荐）

1. Shadowrocket → **配置** → 右上角 **+**
2. 粘贴：

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/adblock.conf
```

3. **下载** → 选中该配置 → 首页断开再开启 VPN  
4. **设置 → 订阅**：打开「打开时更新」「自动后台更新」

## 仓库结构

| 路径 | 用途 |
| --- | --- |
| `adblock.conf` | 主配置（订阅这个） |
| `rules/custom-reject.list` | **你自己维护**的拦截规则（改这里即可） |
| `modules/` | 可选模块说明（路径级 / 开屏，需 HTTPS 解密） |

## 维护自定义拦截

编辑 `rules/custom-reject.list`，每行一条，例如：

```
DOMAIN-SUFFIX,ads.example.com
DOMAIN,ad.tracker.example.com
DOMAIN-KEYWORD,pangolin
```

提交到 `main` 后，手机端更新配置即可。策略已在 `adblock.conf` 里指定为 `REJECT`，list 里**不要**再写策略名。

排查漏拦：Shadowrocket → 数据 → 代理 → 开日志，复现广告后看请求域名，把该域名加进 `custom-reject.list`。

## 可选增强

- 路径级 / 开屏：见 [`modules/README.md`](modules/README.md)（需安装并信任 HTTPS 解密证书）
- 社区规则源已内嵌引用 [blackmatrix7 AdvertisingLite](https://github.com/blackmatrix7/ios_rule_script)（每日更新）；本仓只维护你的自定义补充

## 局限

视频贴片、信息流原生广告、同域业务接口里的广告位，域名规则往往拦不干净；开屏可能有本地缓存。详见答疑词条与实践记录。

## License

个人自用配置，按需 fork / 改。第三方规则版权归原作者。
