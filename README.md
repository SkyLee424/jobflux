<p align="center">
  <img src="./images/icon.svg" alt="Jobflux Logo">
</p>

<p align="center">
  <strong>🚀 Your AI Interview Expert: A Full-Process, Multi-Dimensional, Immersive Mock Interview Platform</strong>
</p>

<p align="center">
  <!-- <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg?style=flat-square" alt="License"></a> -->
  <img src="https://img.shields.io/badge/Docker-Supported-2496ED.svg?style=flat-square&logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/LLM-Gemini%20|%20OpenAI%20|%20Qwen-orange?style=flat-square" alt="LLM Support">
  <img src="https://img.shields.io/badge/Self--Hosted-Ollama-white?style=flat-square&logo=ollama" alt="Ollama">
</p>

<p align="center">
  <a href="#features">Features</a> •
  <a href="#quick-start">Quick Start</a> •
  <a href="#model-configuration">Model Configuration</a> •
  <a href="#contribution">Contribution</a>
</p>

---

English | [简体中文](./README_zh_CN.md)

**JobFlux** is a mock interview and skill enhancement platform designed specifically for job seekers. By integrating AI cognitive services with automated interview workflows, JobFlux enables developers and other job seekers to practice extensively before real interviews, accurately identifying and addressing skill gaps.

## Features

- **Smart Resume Parsing**: Supports one-click PDF resume uploads. Uses LLM to extract core skills, work experience, and projects to "tailor-make" interview questions for you.
  ![Resume Parsing](./images/resume_parse_en_US.png)
- **Highly Customizable Interviewer**: Supports flexible adjustments to **Job Descriptions (JD)**, **Interview Types** (Technical/HR), **Focus Areas** (Theory/Project/Balanced), and **Stress Levels**.
  ![Interview Style](./images/interview_preference_en_US.png)
- **Multimodal Interaction**: Supports SST/TTS and response tone analysis to recreate the tension and realism of face-to-face communication.
  ![Interview Room](./images/interview_room_zh_CN.png)
- **Multi-Dimensional Feedback**: Automatically scores performance after the interview, providing an **Overall Evaluation**, **Strengths**, **Areas for Improvement**, and a **Capability Snapshot**.
  ![Interview Feedback](./images/interview_feedback_zh_CN.png)
- **Capability Visualization**: JobFlux records your **Capability Profile** and displays radar charts and trend charts tracking capability changes over time.
  ![Dashboard](./images/dashboard_en_US.png)
- **Multi-Model Provider Support**: Supports mainstream model providers (Gemini, OpenAI, Qwen) as well as private deployments using Ollama.
  ![Provider Configuration](./images/configuration_en_US.png)
- **Containerized Deployment**: Full component containerization. Frontend, basic services, and cognitive services are decoupled, supporting on-demand horizontal scaling.

## Quick Start

The simplest way to deploy JobFlux is via [Docker Compose](./docker-compose.yaml). Before running the command below, ensure you have [Docker](https://docs.docker.com/get-docker/) and [Docker Compose](https://docs.docker.com/compose/install/) installed on your machine:

```zsh
git clone https://github.com/SkyLee424/jobflux.git
cd jobflux
docker compose up -d
```

Once deployed, you can access JobFlux at http://localhost:3000.

> **Tip**: You can modify `docker-compose.yaml` or `./conf/config.yaml` for personalized configuration.

## Model Configuration & Compatibility

JobFlux categorizes model capabilities into two types. Please refer to the table below to choose the right model provider for the best experience.

1.  **General Model**: Handles resume parsing and logical reasoning (**Must support file/context input**).
2.  **Audio Model**: Handles voice interaction (**Must support audio input**).

### Recommended Configuration Matrix

| Model Provider    | General Model Support | Audio Model Support | Recommendation | Remarks                                                                                                        |
| :---------------- | :-------------------: | :-----------------: | :------------: | :------------------------------------------------------------------------------------------------------------- |
| **Google Gemini** |          ✅           |         ✅          |   ⭐⭐⭐⭐⭐   | **Top Pick**, native multimodal support, best experience                                                       |
| **OpenAI**        |          ❌           |         ✅          |     ⭐⭐⭐     | Currently supported as Audio Model only; file parsing not yet supported                                        |
| **Qwen**          |          ❌           |         ⚠️          |      ⭐⭐      | Qwen3-Omni-Flash does not currently support non-streaming output, therefore the scoring tool cannot be invoked |
| **Ollama**        |          ⚠️           |         ⚠️          |      ⭐⭐      | Untested (Feel free to submit an Issue if you encounter problems)                                              |

### Configuration Management

1.  Default Admin Account: `admin`, Password: `123456`.
2.  After login, click the avatar in the top right -> **"Config Management"** -> **"LLM Providers"**.
3.  Enter the API Key and click **"Test Connection"**. Once passed, it is ready to use.

## Contribution & Feedback

Issues are welcome.

If you find this project helpful, please give it a ⭐️ **Star**. It is the greatest encouragement for me.
