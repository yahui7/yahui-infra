# Yahui Infra

金融数据产品矩阵 — 部署基础设施。

## 仓库结构

```
yahui-infra/
├── docker-compose.yml          # 主编排文件
├── docker-compose.vps.yml      # VPS 覆盖（隐藏端口）
├── clone-apps.sh               # 一键克隆所有应用仓库
├── nginx/
│   ├── nginx.conf
│   └── conf.d/
│       ├── vm-path.conf        # VM 阶段路径代理
│       └── vps-subdomain.conf  # VPS 阶段子域名代理
└── scripts/
    ├── deploy.sh               # 部署
    ├── update.sh               # 更新
    ├── backup.sh               # 备份
    └── status.sh               # 状态检查
```

## 快速开始

```bash
# 1. 克隆基础设施
git clone git@github.com:yahui7/yahui-infra.git /opt/yahui/yahui-infra

# 2. 克隆所有应用
cd /opt/yahui/yahui-infra
./clone-apps.sh

# 3. 部署
./scripts/deploy.sh
```

## 应用仓库

| 仓库 | 描述 | 端口 |
|------|------|------|
| [data-generator](https://github.com/yahui7/data-generator) | 金融数据生成器 | 8001 |
| [data-quality-tool](https://github.com/yahui7/data-quality-tool) | 数据质量智能检测 | 8002 |
| [aml-assessment](https://github.com/yahui7/aml-assessment) | 洗钱风险评估系统 | 8003 |
| [report-generator](https://github.com/yahui7/report-generator) | 通用报告生成器 | 8006 |
| [ai-data-diagnosis](https://github.com/yahui7/ai-data-diagnosis) | AI 就绪度诊断 | 8007 |
| [bcm-system](https://github.com/yahui7/bcm-system) | BCM 业务连续性管理系统 | 8008 |
| [financial-data-portfolio](https://github.com/yahui7/financial-data-portfolio) | 个人作品集门户 | 80 |

## 更新流程

```bash
# 更新所有应用
./scripts/update.sh all

# 更新单个应用
./scripts/update.sh aml-assessment

# 备份数据库
./scripts/backup.sh
```
