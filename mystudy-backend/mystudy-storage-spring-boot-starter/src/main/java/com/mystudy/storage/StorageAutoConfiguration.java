package com.mystudy.storage;

import org.springframework.boot.autoconfigure.AutoConfiguration;
import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;

/**
 * SpringBoot 3 自动配置类：
 * 当业务工程未自定义 StorageOperator Bean 时（@ConditionalOnMissingBean），自动装配默认本地存储实现
 */
@AutoConfiguration
@EnableConfigurationProperties(StorageProperties.class)
public class StorageAutoConfiguration {

    @Bean
    @ConditionalOnMissingBean(StorageOperator.class)
    public StorageOperator storageOperator(StorageProperties properties) {
        return new LocalStorageOperator(properties);
    }
}
