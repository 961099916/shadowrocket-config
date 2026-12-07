# 可选模块（路径级 / 开屏）

域名级国内 App 规则已在 `rules/cn-apps-reject.list`；这里只补「同域路径 / 开屏 JSON」层。

域名 `REJECT` 拦不住「同域路径广告」或「开屏 JSON」时，再开这一层。

## 前置：HTTPS 解密

1. 配置 ⓘ → **HTTPS 解密** → 开启 → **安装证书**
2. 系统设置 → 已下载描述文件 → 安装
3. 通用 → 关于本机 → **证书信任设置** → 完全信任 Shadowrocket 根证书

注意更耗电；部分 App（如抖音）不宜对业务域解密。

## 推荐社区模块

在 Shadowrocket **配置 → 模块**（或扩展配置）中添加：

```
https://raw.githubusercontent.com/blackmatrix7/ios_rule_script/master/rewrite/Shadowrocket/AdvertisingLite/AdvertisingLite.sgmodule
```

需要更激进（含更多脚本）可试 AllInOne（体积更大、误杀风险更高）：

```
https://raw.githubusercontent.com/blackmatrix7/ios_rule_script/master/rewrite/Shadowrocket/AllInOne/AllInOne.sgmodule
```

本仓暂不镜像第三方模块正文，避免过期副本；只维护你自己的 `custom-reject.list` 与 `adblock.conf`。


## 七猫小说

域名级已写入 `rules/cn-apps-reject.list`（更新 `daily.conf` / `adblock.conf` 即生效）。

搜索页 / 开屏等路径级：配置 → 模块，添加：

```
https://raw.githubusercontent.com/961099916/shadowrocket-config/main/modules/qimao-adblock.sgmodule
```

并开启 HTTPS 解密、安装且信任证书。七猫会检测 VPN/MITM，无法保证 100% 干净。

规则已合并：可莉 LoonKissSurge、vokins/ad、toimc gist、zqzess SevenCat、mraxu float-adv、SMAdHosts 开屏域。更新后请同时更新 `daily.conf` 与本模块。
