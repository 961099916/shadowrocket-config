# shadowrocket-config

个人维护的 iOS [Shadowrocket](https://apps.apple.com/app/shadowrocket/id932747118) 配置。

## 日常推荐（国内直连 / 国外代理 + 去广告）

订阅：

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/daily.conf
```

手机上还要：

1. 首页至少添加并**选中一个代理节点**  
2. 底部或全局路由选 **配置**（不要选「代理」全局翻、也不要「直连」）  
3. 配置里下载并**选中** `daily.conf` → 断开再开 VPN  
4. 设置 → 订阅：打开「打开时更新 / 自动后台更新」

效果：微信/淘宝/银行等走直连；Google / GitHub / 外网走当前节点；广告域名 REJECT。

## 仅去广告（全局直连）

若只想当广告过滤器、不翻墙，用：

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/adblock.conf
```

## 仓库结构

| 路径 | 用途 |
| --- | --- |
| `daily.conf` | **日常常开**：国内直连、国外代理、去广告 |
| `adblock.conf` | 纯去广告（全部直连） |
| `rules/cn-apps-reject.list` | 国内常用 App 广告域名 |
| `rules/cn-direct.list` | 国内常用站点直连域名 |
| `rules/custom-reject.list` | 你自己补的拦截 |
| `modules/` | 路径级 / 开屏（需 HTTPS 解密）；含七猫模块 |

## 维护

- 漏拦广告 → `rules/cn-apps-reject.list` 或 `custom-reject.list`  
- 国内站误走代理 → 把域名加进 `rules/cn-direct.list`  
- 国外站误直连 → 检查是否被写进 `cn-direct.list`，或节点/GEOIP 是否异常  
- list 里不要写策略名（`REJECT`/`DIRECT` 在 conf 里指定）

## 可选增强

见 [`modules/README.md`](modules/README.md)。另引 [blackmatrix7 AdvertisingLite](https://github.com/blackmatrix7/ios_rule_script)。

## 局限

视频贴片 / 信息流原生广告、同域开屏仍可能残留；路径级需 MITM。GEOIP 依赖 Shadowrocket 内置库，极端 CDN 场景用 `cn-direct.list` 补洞。

## License

个人自用。第三方规则版权归原作者。
