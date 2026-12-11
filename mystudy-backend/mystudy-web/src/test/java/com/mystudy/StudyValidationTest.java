package com.mystudy;

import com.mystudy.pojo.Result;
import com.mystudy.storage.LocalStorageOperator;
import com.mystudy.storage.StorageProperties;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.nio.charset.StandardCharsets;
import java.nio.file.Path;

class StudyValidationTest {

    @Test
    @DisplayName("统一响应 Result 应具备完整 Getter 避免 406 序列化异常")
    void shouldExposeGettersOnResult() {
        Result ok = Result.success("hello");
        Assertions.assertEquals(1, ok.getCode());
        Assertions.assertEquals("success", ok.getMsg());
        Assertions.assertEquals("hello", ok.getData());

        Result err = Result.error("重复录入");
        Assertions.assertEquals(0, err.getCode());
        Assertions.assertEquals("重复录入", err.getMsg());
    }

    @Test
    @DisplayName("自定义 LocalStorageOperator 应按日期与 UUID 保存文件并返回 URL")
    void shouldUploadFileToLocalStorage(@TempDir Path tempDir) throws Exception {
        StorageProperties props = new StorageProperties();
        props.setLocalDir(tempDir.toString());
        props.setUrlPrefix("/uploads");

        LocalStorageOperator operator = new LocalStorageOperator(props);
        String url = operator.upload("demo-image".getBytes(StandardCharsets.UTF_8), "mindmap.png");

        Assertions.assertTrue(url.startsWith("/uploads/"));
        Assertions.assertTrue(url.endsWith(".png"));
    }
}
