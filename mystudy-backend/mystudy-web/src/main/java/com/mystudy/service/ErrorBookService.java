package com.mystudy.service;

import com.mystudy.pojo.ErrorBook;
import com.mystudy.pojo.ErrorQueryParam;
import com.mystudy.pojo.PageResult;
import java.util.List;

public interface ErrorBookService {
    PageResult<ErrorBook> page(ErrorQueryParam param);
    ErrorBook getById(Integer id);
    void add(ErrorBook errorBook);
    void update(ErrorBook errorBook);
    void deleteByIds(List<Integer> ids);
    void recordReview(Integer id, Integer score);
}
