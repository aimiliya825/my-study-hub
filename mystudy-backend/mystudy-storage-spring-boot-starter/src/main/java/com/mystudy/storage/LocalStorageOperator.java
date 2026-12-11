package com.mystudy.storage;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.UUID;

/**
 * 零成本本地磁盘存储实现：按年/月分目录 + UUID 防重名
 */
public class LocalStorageOperator implements StorageOperator {
    private final StorageProperties properties;

    public LocalStorageOperator(StorageProperties properties) {
        this.properties = properties;
    }

    @Override
    public String upload(byte[] content, String originalFilename) throws IOException {
        String ext = "";
        if (originalFilename != null && originalFilename.contains(".")) {
            ext = originalFilename.substring(originalFilename.lastIndexOf("."));
        }
        String dateDir = LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy/MM"));
        String newFileName = UUID.randomUUID().toString().replace("-", "") + ext;

        Path baseDir = Paths.get(properties.getLocalDir()).toAbsolutePath().normalize();
        Path targetDir = baseDir.resolve(dateDir);
        Files.createDirectories(targetDir);

        Path targetFile = targetDir.resolve(newFileName);
        Files.write(targetFile, content);

        String prefix = properties.getUrlPrefix();
        if (prefix.endsWith("/")) {
            prefix = prefix.substring(0, prefix.length() - 1);
        }
        return prefix + "/" + dateDir + "/" + newFileName;
    }
}
