package com.mystudy.storage;

import java.io.IOException;

/**
 * 统一文件存储操作接口（屏蔽本地磁盘 / MinIO / 阿里云 OSS 底层实现）
 */
public interface StorageOperator {
    String upload(byte[] content, String originalFilename) throws IOException;
}
