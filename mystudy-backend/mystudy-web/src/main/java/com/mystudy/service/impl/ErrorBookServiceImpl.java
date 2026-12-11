package com.mystudy.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.mystudy.mapper.ErrorBookMapper;
import com.mystudy.pojo.ErrorBook;
import com.mystudy.pojo.ErrorQueryParam;
import com.mystudy.pojo.PageResult;
import com.mystudy.service.ErrorBookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class ErrorBookServiceImpl implements ErrorBookService {

    @Autowired
    private ErrorBookMapper errorBookMapper;

    @Override
    public PageResult<ErrorBook> page(ErrorQueryParam param) {
        PageHelper.startPage(param.getPage(), param.getPageSize());
        List<ErrorBook> list = errorBookMapper.list(param);
        Page<ErrorBook> p = (Page<ErrorBook>) list;
        return new PageResult<>(p.getTotal(), p.getResult());
    }

    @Override
    public ErrorBook getById(Integer id) {
        return errorBookMapper.getById(id);
    }

    @Override
    public void add(ErrorBook errorBook) {
        LocalDateTime now = LocalDateTime.now();
        errorBook.setCreateTime(now);
        errorBook.setUpdateTime(now);
        if (errorBook.getReviewCount() == null) errorBook.setReviewCount(0);
        if (errorBook.getMasteryScore() == null) errorBook.setMasteryScore(0);
        errorBookMapper.insert(errorBook);
    }

    @Override
    public void update(ErrorBook errorBook) {
        errorBook.setUpdateTime(LocalDateTime.now());
        errorBookMapper.updateById(errorBook);
    }

    @Override
    public void deleteByIds(List<Integer> ids) {
        if (!CollectionUtils.isEmpty(ids)) {
            errorBookMapper.deleteByIds(ids);
        }
    }

    @Override
    public void recordReview(Integer id, Integer score) {
        errorBookMapper.recordReview(id, score, LocalDateTime.now());
    }
}
