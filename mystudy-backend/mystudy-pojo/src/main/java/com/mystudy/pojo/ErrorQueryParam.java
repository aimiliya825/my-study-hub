package com.mystudy.pojo;

import lombok.Data;

@Data
public class ErrorQueryParam {
    private Integer page = 1;
    private Integer pageSize = 10;
    private String title;
    private Integer category;
    private Integer planId;
}
