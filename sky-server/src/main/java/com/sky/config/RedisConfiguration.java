// RedisConfiguration.java
package com.sky.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.redis.connection.RedisConnectionFactory;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.serializer.StringRedisSerializer;

@Configuration // 告诉Spring这是一个配置类，用来替代XML配置文件
@Slf4j
public class RedisConfiguration
{
    @Bean // 告诉Spring将方法的返回值放入容器，供其他地方使用
    public RedisTemplate redisTemplate(RedisConnectionFactory redisConnectionFactory)
    {
        //log.info("开始创建redis模板对象...");
        // 创建RedisTemplate对象，用于操作Redis
        RedisTemplate redisTemplate = new RedisTemplate();
        //设置redis的连接工厂对象（从哪里连接Redis服务器）
        redisTemplate.setConnectionFactory(redisConnectionFactory);
        // 设置key的序列化方式（数据在网络上怎么传输）
        // 使用字符串序列化，让key在Redis中显示为可读的字符串
        redisTemplate.setKeySerializer(new StringRedisSerializer());
        return redisTemplate;
    }
}