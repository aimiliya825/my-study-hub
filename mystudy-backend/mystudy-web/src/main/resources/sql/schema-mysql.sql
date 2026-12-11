-- MyStudyHub 个人全栈学习网站 MySQL 8 完整建表脚本（遵循逻辑外键与规范注释）
CREATE DATABASE IF NOT EXISTS mystudy DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mystudy;

-- 1. 个人站长账号表
CREATE TABLE IF NOT EXISTS user_account (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
  username varchar(30) NOT NULL UNIQUE COMMENT '登录用户名',
  password varchar(64) NOT NULL COMMENT '登录密码',
  nickname varchar(30) NOT NULL COMMENT '站长昵称',
  avatar varchar(255) DEFAULT NULL COMMENT '头像URL',
  motto varchar(120) DEFAULT NULL COMMENT '个人学习座右铭',
  create_time datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='个人站长账号表';

-- 2. 学科专栏表（对应 Tlias dept 范式）
CREATE TABLE IF NOT EXISTS subject (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
  name varchar(50) NOT NULL UNIQUE COMMENT '学科专栏名称',
  description varchar(500) DEFAULT NULL COMMENT '专栏简介',
  create_time datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学科专栏表';

-- 3. 学习笔记主表（对应 Tlias emp 范式：subject_id 允许为 NULL 代表未分类草稿，联查必用 LEFT JOIN）
CREATE TABLE IF NOT EXISTS study_note (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
  note_code varchar(30) NOT NULL UNIQUE COMMENT '唯一笔记编号',
  title varchar(200) NOT NULL COMMENT '笔记标题',
  difficulty tinyint unsigned NOT NULL DEFAULT 1 COMMENT '难度: 1入门 2进阶 3核心 4面试高频',
  status tinyint unsigned NOT NULL DEFAULT 1 COMMENT '掌握状态: 1未开始 2学习中 3已掌握 4待复习',
  study_minutes int unsigned DEFAULT 0 COMMENT '累计学习时长(分钟)',
  cover_image varchar(255) DEFAULT NULL COMMENT '知识脑图/封面URL',
  study_date date DEFAULT NULL COMMENT '学习日期',
  subject_id int unsigned DEFAULT NULL COMMENT '所属学科ID(逻辑外键->subject.id，允许NULL)',
  summary varchar(1000) DEFAULT NULL COMMENT '说人话一句话心智模型',
  content mediumtext COMMENT '笔记详细内容',
  create_time datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  INDEX idx_note_title_date (title, study_date),
  INDEX idx_note_subject (subject_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学习笔记主表';

-- 4. 笔记知识要点子表（对应 Tlias emp_expr 1对多子表范式）
CREATE TABLE IF NOT EXISTS note_checkpoint (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
  note_id int unsigned NOT NULL COMMENT '归属笔记ID(逻辑外键->study_note.id)',
  start_date date DEFAULT NULL COMMENT '首次学习日期',
  review_date date DEFAULT NULL COMMENT '计划复习日期',
  topic varchar(120) DEFAULT NULL COMMENT '核心考点标题',
  takeaway varchar(500) DEFAULT NULL COMMENT '白话要点/避坑总结',
  INDEX idx_cp_note_id (note_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='笔记知识要点子表';

-- 5. 阶段学习计划表（对应 Tlias clazz 范式：begin_date/end_date 配合 CASE WHEN 动态算状态）
CREATE TABLE IF NOT EXISTS study_plan (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
  name varchar(120) NOT NULL UNIQUE COMMENT '计划名称',
  goal varchar(500) DEFAULT NULL COMMENT '通关目标',
  begin_date date NOT NULL COMMENT '开始日期',
  end_date date NOT NULL COMMENT '结束日期',
  subject_id int unsigned DEFAULT NULL COMMENT '主攻学科ID(逻辑外键->subject.id)',
  create_time datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='阶段学习计划表';

-- 6. 错题与 Bug 复盘本（对应 Tlias student 范式：支持复习次数与熟练度原子累加）
CREATE TABLE IF NOT EXISTS error_book (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
  error_code varchar(30) NOT NULL UNIQUE COMMENT '唯一错题编号',
  title varchar(255) NOT NULL COMMENT '错题/报错标题',
  category tinyint unsigned NOT NULL DEFAULT 1 COMMENT '分类: 1HTTP/406/401 2MyBatis/SQL 3Spring事务/IoC 4Vue3/跨域 5Nginx/Docker 6其他',
  symptom varchar(500) DEFAULT NULL COMMENT '报错现象/堆栈关键词',
  root_cause varchar(500) DEFAULT NULL COMMENT '白话根因剖析',
  solution varchar(1000) DEFAULT NULL COMMENT '标准修复方案',
  plan_id int unsigned NOT NULL COMMENT '关联学习计划ID(逻辑外键->study_plan.id)',
  review_count int unsigned NOT NULL DEFAULT 0 COMMENT '复习打卡次数',
  mastery_score int unsigned NOT NULL DEFAULT 0 COMMENT '熟练度累计积分',
  create_time datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  update_time datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  INDEX idx_error_plan_cat (plan_id, category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='错题与Bug复盘本';

-- 7. 笔记保存事务独立日志表（对应 Tlias emp_log：演示 Propagation.REQUIRES_NEW）
CREATE TABLE IF NOT EXISTS study_txn_log (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '日志ID',
  operate_time datetime DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  info varchar(2000) DEFAULT NULL COMMENT '事务追踪详情'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='笔记事务独立追踪日志表';

-- 8. 全系统 AOP 学习足迹与操作审计表（对应 Tlias operate_log）
CREATE TABLE IF NOT EXISTS operate_log (
  id int unsigned PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
  operate_user_id int unsigned DEFAULT NULL COMMENT '操作人ID(来自ThreadLocal)',
  operate_time datetime DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  class_name varchar(120) DEFAULT NULL COMMENT '目标Controller类名',
  method_name varchar(100) DEFAULT NULL COMMENT '目标方法名',
  method_params varchar(2000) DEFAULT NULL COMMENT '方法入参',
  return_value varchar(2000) DEFAULT NULL COMMENT '方法返回值',
  cost_time bigint unsigned DEFAULT NULL COMMENT '耗时(ms)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='全系统AOP学习足迹审计表';
