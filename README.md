# shadowrocket-config

个人维护的 iOS [Shadowrocket](https://apps.apple.com/app/shadowrocket/id932747118) 去广告配置。默认**全局直连 + 广告 REJECT**，可当作纯去广告工具。

## 订阅

1. Shadowrocket → **配置** → 右上角 **+**
2. 粘贴：

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/adblock.conf
```

3. **下载** → 选中 → 首页断开再开 VPN  
4. **设置 → 订阅**：打开「打开时更新」「自动后台更新」

已订阅过的：在配置列表对该文件点 **更新**，再重连 VPN。

## 仓库结构

| 路径 | 用途 |
| --- | --- |
| `adblock.conf` | 主配置（订阅这个） |
| `rules/cn-apps-reject.list` | **国内常用 App** 广告域名（微博/淘宝/京东/小红书/知乎/B站/网易云/豆瓣/美团/饿了么/高德/百度等） |
| `rules/custom-reject.list` | 你自己从日志补漏的规则 |
| `modules/` | 路径级 / 开屏模块说明（需 HTTPS 解密） |

## 维护

- 国内 App 漏拦：优先改 `rules/cn-apps-reject.list`（按 App 分区）  
- 偶发域名：写进 `rules/custom-reject.list`  
- list 里**不要**写 `REJECT`（策略在 conf 里）  
- 排查：数据 → 代理 → 开日志 → 复现广告 → 把域名加进对应 list → push → 手机更新配置  

刻意避开容易误杀的主业务 API（如 B 站主 API、京东 `mapi`、饿了么 `client-api`）。拼多多建议用日志补精确主机，不做整站后缀拦截。

## 可选增强

见 [`modules/README.md`](modules/README.md)。社区规则另引 [blackmatrix7 AdvertisingLite](https://github.com/blackmatrix7/ios_rule_script)。

## 局限

视频贴片、信息流原生广告、同域业务 JSON 里的广告位，域名规则往往不够；开屏可能有本地缓存。路径级需 MITM。

## License

个人自用。第三方规则版权归原作者。
