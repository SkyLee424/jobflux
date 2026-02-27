<p align="center">
  <img src="./images/icon.svg" alt="Jobflux Logo">
</p>

<p align="center">
  <strong>🚀 你的 AI 面试专家：全流程、多维度、沉浸式的模拟面试平台</strong>
</p>

<p align="center">
  <!-- <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg?style=flat-square" alt="License"></a> -->
  <img src="https://img.shields.io/badge/Docker-Supported-2496ED.svg?style=flat-square&logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/LLM-Gemini%20|%20OpenAI%20|%20Qwen-orange?style=flat-square" alt="LLM Support">
  <img src="https://img.shields.io/badge/Self--Hosted-Ollama-white?style=flat-square&logo=ollama" alt="Ollama">
</p>

<p align="center">
  <a href="#项目亮点">项目亮点</a> •
  <a href="#快速开始">快速开始</a> •
  <a href="#模型配置与兼容性">模型配置</a> •
  <a href="#贡献与反馈">贡献</a>
</p>

---

**Jobflux** 是一款专为求职者设计的模拟面试与技能提升平台。通过集成 AI 认知服务和自动化的面试流程，Jobflux 能够帮助开发者等求职人群在真实面试前进行充分的练习，精准定位技能短板。

## 项目亮点

- **简历智能解析**：支持 PDF 简历一键上传。基于 LLM 提取核心技能、工作经历、项目经历，让面试题目为你“量身定制”。
  ![简历解析](./images/resume_parse_zh_CN.png)
- **极高自由度的面试官**：支持灵活调整 **岗位 JD**、**面试类型**（技术面/HR 面）、**侧重领域**（偏八股/偏项目/平衡）、**压力面**。
  ![面试风格](./images/interview_preference_zh_CN.png)
- **多模态交互**：支持 SST/TTS，支持回答语气分析，还原面对面沟通的紧张感与真实感。
  ![面试间](./images/interview_room_zh_CN.png)
- **多维度面试反馈**：面试结束后，基于当次面试表现自动评分，并给出 **整体评价**、**优势**、**待提升点**，以及 **能力画像快照**。
  ![面试结果](./images/interview_feedback_zh_CN.png)
- **能力可视化**：JobFlux 会记录 **能力画像**，并展示能力雷达图、能力变化的趋势图。
  ![仪表盘](./images/dashboard_zh_CN.png)
- **多模型提供商支持**：支持主流模型提供商（Gemini、OpenAI、Qwen），以及使用 Ollama 私有部署的模型。
  ![模型提供商配置](./images/configuration_zh_CN.png)
- **容器化部署**：全组件容器化，前端、基础服务、认知服务解耦，支持按需横向扩展。

## 快速开始

部署 JobFlux 最简单的方法是通过 [Docker Compose](./docker-compose.yaml)。在使用以下命令运行 JobFlux 之前，请确保你的机器上已安装 [Docker](https://docs.docker.com/get-docker/) 和 [Docker Compose](https://docs.docker.com/compose/install/)：

```zsh
git clone https://github.com/SkyLee424/jobflux.git
cd jobflux
docker compose up -d
```

部署完毕后，你可以访问 http://localhost:3000 访问 JobFlux。

> **提示**：你可以根据需要修改 `docker-compose.yaml` 或 `./conf/config.yaml` 进行个性化配置。

## 模型配置与兼容性

JobFlux 将模型能力分为两类，请根据下表选择合适的模型提供商以获得最佳体验。

1.  **通用模型**：负责简历解析、逻辑推理（**必须支持文件/上下文输入**）。
2.  **音频模型**：负责语音交互（**必须支持音频输入**）。

### 推荐配置矩阵

| 模型提供商        | 通用模型支持 | 音频模型支持 |  推荐指数  | 备注                                                  |
| :---------------- | :----------: | :----------: | :--------: | :---------------------------------------------------- |
| **Google Gemini** |      ✅      |      ✅      | ⭐⭐⭐⭐⭐ | **首选推荐**，原生支持多模态，体验最佳                |
| **OpenAI**        |      ❌      |      ✅      |   ⭐⭐⭐   | 目前仅支持作为音频模型，暂不支持文件解析              |
| **Qwen**          |      ❌      |      ⚠️      |    ⭐⭐    | Qwen3-Omni-Flash 暂不支持非流式输出，无法调用评分工具 |
| **Ollama**        |      ⚠️      |      ⚠️      |    ⭐⭐    | 暂未测试（如有问题，欢迎提交 Issue）                  |

### 配置管理

1. 默认管理员账号：`admin`，密码：`123456`。
2. 登录后点击右上角头像 -> **「配置管理」** -> **「LLM 提供商」**。
3. 填写 API Key 后点击 **「测试连接」**，通过后即可使用。

## 贡献与反馈

欢迎提交 Issue

如果你觉得这个项目对你有帮助，请点个 ⭐️ **Star**，这是对我最大的鼓励。
