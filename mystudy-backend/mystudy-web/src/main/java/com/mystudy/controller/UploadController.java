package com.mystudy.controller;

import com.mystudy.exception.BusinessException;
import com.mystudy.pojo.Result;
import com.mystudy.storage.StorageOperator;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

/**
 * 知识脑图与封面上传接口（底层由自定义 mystudy-storage-spring-boot-starter 自动装配提供）
 */
@Slf4j
@RestController
public class UploadController {

    @Autowired
    private StorageOperator storageOperator;

    @PostMapping("/upload")
    public Result upload(MultipartFile file) throws IOException {
        if (file == null || file.isEmpty()) {
            throw new BusinessException("上传文件不能为空！");
        }
        String url = storageOperator.upload(file.getBytes(), file.getOriginalFilename());
        log.info("文件上传成功: {} -> {}", file.getOriginalFilename(), url);
        return Result.success(url);
    }
}
