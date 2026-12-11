package com.mystudy.utils;

/**
 * 线程级用户上下文（ThreadLocal 随身托盘）
 * 注意：Tomcat 线程复用，必须在拦截器 afterCompletion 中调用 remove() 防止内存泄漏与串号！
 */
public class CurrentHolder {
    private static final ThreadLocal<Integer> CURRENT_LOCAL = new ThreadLocal<>();

    public static void setCurrentId(Integer userId) {
        CURRENT_LOCAL.set(userId);
    }

    public static Integer getCurrentId() {
        return CURRENT_LOCAL.get();
    }

    public static void remove() {
        CURRENT_LOCAL.remove();
    }
}
