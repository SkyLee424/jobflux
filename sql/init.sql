use jobflux_service;

create table tb_llm_configs
(
    type       smallint     default 1                 not null comment '模型类型 (1:通用, 2:音频)',
    provider   smallint                               not null comment '提供商类型 (1: gemini, 2: openai, 3: qwen, 4: ollama)',
    model      varchar(128) default ''                not null comment '模型名称 (如: gpt-4-turbo, qwen-max)',
    base_url   varchar(255) default ''                not null comment 'API 基础 URL',
    api_key    varchar(255) default ''                not null comment 'API 密钥',
    created_at datetime     default CURRENT_TIMESTAMP not null comment '创建时间',
    updated_at datetime     default CURRENT_TIMESTAMP not null on update CURRENT_TIMESTAMP comment '更新时间',
    constraint uk_type
        unique (type) comment '每种类型的模型配置全局唯一'
)
    comment 'LLM 提供商配置表';

create table tb_skill_dimensions
(
    id          int auto_increment
        primary key,
    name        varchar(50) not null comment '英文维度名称：专业技术、逻辑思维等',
    cn_name     varchar(50) not null comment '中文维度名称',
    description text        null
)
    comment '能力大类维度';

create table tb_skill_tags
(
    id           int auto_increment
        primary key,
    dimension_id int         not null comment '纬度 ID，关联 tb_skill_dimensions 的 id',
    name         varchar(50) not null comment '英文标签名称：基础理论、结构化表达等',
    cn_name      varchar(50) not null comment '中文标签名称',
    description  text        null,
    constraint tb_skill_tags_ibfk_1
        foreign key (dimension_id) references tb_skill_dimensions (id)
)
    comment '细分能力标签';

create index dimension_id
    on tb_skill_tags (dimension_id);

create table tb_users
(
    id            bigint unsigned auto_increment
        primary key,
    username      varchar(50)                            not null,
    password_hash varchar(255)                           not null,
    email         varchar(100) default ''                not null,
    created_at    timestamp    default CURRENT_TIMESTAMP null,
    updated_at    timestamp    default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP,
    is_admin      tinyint(1)   default 0                 not null,
    constraint email
        unique (email),
    constraint username
        unique (username)
)
    comment '用户基础表';

create table tb_file_records
(
    id           bigint unsigned auto_increment
        primary key,
    name         varchar(1024)   default ''                not null comment '文件名',
    content_type varchar(128)    default ''                not null comment '文件类型',
    size         bigint          default 0                 not null comment '文件大小',
    owner_id     bigint unsigned default '0'               not null comment '所有者 ID',
    is_valid     tinyint(1)      default 0                 not null comment '是否可用',
    bucket       varchar(64)     default ''                not null comment '文件类型',
    object_key   varchar(255)    default ''                not null comment '文件类型',
    created_at   timestamp       default CURRENT_TIMESTAMP null,
    updated_at   timestamp       default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP,
    constraint tb_file_records_ibfk_1
        foreign key (owner_id) references tb_users (id)
)
    comment '文件记录';

create index owner_id
    on tb_file_records (owner_id);

create table tb_interview_sessions
(
    id                   bigint unsigned auto_increment
        primary key,
    user_id              bigint unsigned                         not null,
    interview_jd         varchar(8192) default ''                not null comment '面试岗位 JD',
    interview_type       smallint      default 1                 null comment '面试类型，1: 技术面, 2: HR 面',
    interview_preference smallint      default 1                 null comment '面试偏好，1: 中性, 2: 偏八股, 3: 偏技术',
    is_stress_test       tinyint(1)    default 0                 null comment '是否为压力面',
    status               smallint      default 1                 null comment '面试状态，进行中/已完成/中断',
    created_at           timestamp     default CURRENT_TIMESTAMP null,
    finished_at          timestamp                               null,
    constraint tb_interview_sessions_ibfk_1
        foreign key (user_id) references tb_users (id)
)
    comment '面试会话记录';

create table tb_interview_messages
(
    id         bigint unsigned auto_increment
        primary key,
    session_id bigint unsigned                     not null,
    role       smallint                            not null comment '角色, 1: user, 2: ai',
    content    text                                not null,
    created_at timestamp default CURRENT_TIMESTAMP null,
    constraint tb_interview_messages_ibfk_1
        foreign key (session_id) references tb_interview_sessions (id)
)
    comment '面试对话流水';

create index session_id
    on tb_interview_messages (session_id);

create table tb_interview_reports
(
    id                      bigint unsigned auto_increment
        primary key,
    session_id              bigint unsigned not null,
    overall_feedback        text            null comment '综合评价',
    strengths               text            null comment '优势点列表，多个使用英文逗号分隔',
    weaknesses              text            null comment '不足点列表，多个使用英文逗号分隔',
    improvement_suggestions text            null comment '改进建议，多个使用英文逗号分隔',
    radar_data_snapshot     json            null comment '面试结束后的五维能力快照',
    constraint tb_interview_reports_ibfk_1
        foreign key (session_id) references tb_interview_sessions (id)
)
    comment '面试报告';

create index session_id
    on tb_interview_reports (session_id);

create index user_id
    on tb_interview_sessions (user_id);

create table tb_user_profiles
(
    id             bigint unsigned auto_increment
        primary key,
    user_id        bigint unsigned                     not null,
    resume_content text                                null comment '原始解析后的文本内容',
    resume_json    json                                null comment '结构化简历数据(工作经历、项目等)',
    target_job     varchar(100)                        null comment '目标岗位',
    resume_file_id bigint unsigned                     not null comment '原始简历文件 ID',
    created_at     timestamp default CURRENT_TIMESTAMP null,
    updated_at     timestamp default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP,
    constraint tb_user_profiles_ibfk_1
        foreign key (user_id) references tb_users (id)
)
    comment '职业档案表';

create index user_id
    on tb_user_profiles (user_id);

create table tb_user_resumes
(
    id             bigint unsigned auto_increment
        primary key,
    user_id        bigint unsigned                     null,
    resume_content text                                null comment '原始解析后的文本内容',
    resume_json    json                                null comment '结构化简历数据(工作经历、项目等)',
    target_job     varchar(100)                        null comment '目标岗位',
    resume_file_id bigint unsigned                     not null comment '原始简历文件 ID',
    status         smallint  default 0                 not null comment '简历状态，0: 待解析；1: 解析中；2: 解析成功（可用）；3: 解析失败',
    created_at     timestamp default CURRENT_TIMESTAMP null,
    updated_at     timestamp default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP,
    constraint user_id
        unique (user_id),
    constraint tb_user_resumes_ibfk_1
        foreign key (user_id) references tb_users (id)
)
    comment '用户简历表';

create table tb_user_skill_logs
(
    id           bigint unsigned auto_increment
        primary key,
    user_id      bigint unsigned                     not null,
    tag_id       int                                 not null,
    session_id   bigint unsigned                     null comment '关联哪次面试',
    score_before decimal(5, 2)                       null,
    score_after  decimal(5, 2)                       null,
    change_value decimal(5, 2)                       null comment '分值变动',
    log_date     date                                not null comment '日期粒度，用于按天聚合',
    created_at   timestamp default CURRENT_TIMESTAMP null,
    constraint tb_user_skill_logs_ibfk_1
        foreign key (user_id) references tb_users (id),
    constraint tb_user_skill_logs_ibfk_2
        foreign key (tag_id) references tb_skill_tags (id)
)
    comment '能力分值变动日志(时间序列)';

create index tag_id
    on tb_user_skill_logs (tag_id);

create index user_id
    on tb_user_skill_logs (user_id);

create table tb_user_skill_scores
(
    user_id       bigint unsigned                         not null,
    tag_id        int                                     not null,
    current_score decimal(5, 2) default 0.00              null comment '当前隐藏分',
    last_updated  timestamp     default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP,
    primary key (user_id, tag_id),
    constraint tb_user_skill_scores_ibfk_1
        foreign key (user_id) references tb_users (id),
    constraint tb_user_skill_scores_ibfk_2
        foreign key (tag_id) references tb_skill_tags (id)
)
    comment '用户当前能力画像(隐藏分)';

create index tag_id
    on tb_user_skill_scores (tag_id);

