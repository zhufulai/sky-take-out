package com.sky.controller.user;

import com.sky.result.Result;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.web.bind.annotation.*;
import java.util.HashMap;
import java.util.Map;

@RestController("userShopController")   //自己指定Bean名称，防止和管理端的ShopController冲突
@RequestMapping("/user/shop")
@Api(tags = "店铺相关接口")
@Slf4j
public class ShopController
{
    public static final String KEY = "SHOP_STATUS"; //店铺营业状态，1营业，0打烊

    @Autowired
    private RedisTemplate redisTemplate;

    @Value("${sky.shop.address}")
    private String shopAddress;

    @Value("${sky.shop.shopTelephone:400-8888-9999}")
    private String shopTelephone;

    @Value("${sky.shop.deliveryFee:0}")
    private String deliveryFee;

    /**
     * 获取店铺的营业状态
     * @return
     */
    @GetMapping("/status")
    @ApiOperation("获取店铺的营业状态")
    public Result<Integer> getStatus()
    {
        Integer status = (Integer) redisTemplate.opsForValue().get(KEY);  //强制类型转换，状态必须是数字1或0
        log.info("获取到店铺的营业状态为：{}",status == 1 ? "营业中" : "打烊中");
        return Result.success(status);
    }

    /**
     * 获取店铺信息
     * @return
     */
    @GetMapping("/shopInfo")
    @ApiOperation("获取店铺信息")
    public Result<Map<String, String>> getShopInfo()
    {
        Map<String, String> shopInfo = new HashMap<>();
        shopInfo.put("shopAddress", shopAddress);
        shopInfo.put("shopTelephone", shopTelephone);
        shopInfo.put("deliveryFee", deliveryFee);
        log.info("获取到店铺信息：{}", shopInfo);
        return Result.success(shopInfo);
    }
}