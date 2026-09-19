package com.sky.controller.admin;

import com.sky.result.Result;
import com.sky.utils.AliOssUtil;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;
import java.io.IOException;
import java.util.UUID;

/**
 * 通用接口
 */
@RestController
@RequestMapping("/admin/common")
@Api(tags = "通用接口")
@Slf4j
public class CommonController
{
    @Autowired
    private AliOssUtil aliOssUtil;

    /**
     * 文件上传
     *
     * @param file
     * @return
     */
    @PostMapping("/upload")
    @ApiOperation("文件上传")
    public Result<String> upload(MultipartFile file)
    {
        if (file.isEmpty())
        {
            return Result.error("请选择要上传的文件");
        }

        try
        {
            String originalFilename = file.getOriginalFilename();    // 获取文件原始名称
            // 生成新的文件名 随机生成的uuid + 文件原始名称的 . 后面的后缀（.jpg .png）
            String fileName=UUID.randomUUID().toString()+originalFilename.substring(originalFilename.lastIndexOf("."));
            
            byte[] bytes = file.getBytes();
            String fileUrl = aliOssUtil.upload(bytes, fileName);
            
            return Result.success(fileUrl);
        }
        catch (IOException e)
        {
            e.printStackTrace();
            return Result.error("文件上传失败");
        }
    }
}