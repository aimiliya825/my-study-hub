package com.mystudy.service;

import com.mystudy.pojo.Subject;
import java.util.List;

public interface SubjectService {
    List<Subject> findAll();
    Subject findById(Integer id);
    void add(Subject subject);
    void update(Subject subject);
    void deleteById(Integer id);
}
