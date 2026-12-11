package com.mystudy.storage;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;

/**
 * 自定义 Starter 属性绑定类（演示 @ConfigurationProperties 批量注入）
 */
@Data
@ConfigurationProperties(prefix = "mystudy.storage")
public class StorageProperties {
    /** 存储模式：local（默认零成本本地磁盘）或 oss（预留阿里云 OSS 扩展） */
    private String mode = "local";
    /** 本地上传存储目录 */
    private String localDir = "./uploads";
    /** 返回给前端的图片访问 URL 前缀 */
    private String urlPrefix = "/uploads";
    /** 预留阿里云 OSS 配置项 */
    private String ossEndpoint;
    private String ossBucketName;
    private String ossRegion;
}
