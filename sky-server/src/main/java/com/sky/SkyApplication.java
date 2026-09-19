package com.sky;

import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.transaction.annotation.EnableTransactionManagement;

@SpringBootApplication
@EnableTransactionManagement // 开启注解方式的事务管理
@Slf4j
@EnableCaching      // 开发缓存注解功能 [Spring Cache]
@EnableScheduling   // 开启任务调度 [Spring Task]
public class SkyApplication
{
    public static void main(String[] args)
    {
        String url="http://localhost:80";
        System.out.println("启动成功，请打开浏览器访问："+url);
        SpringApplication.run(SkyApplication.class, args);
        log.info("server started");
    }
}