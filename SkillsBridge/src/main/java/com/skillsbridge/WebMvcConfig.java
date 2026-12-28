package com.skillsbridge;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    private final CacheInterceptor cacheInterceptor;

    public WebMvcConfig(CacheInterceptor cacheInterceptor) {
        this.cacheInterceptor = cacheInterceptor;
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // In saare paths par ab koi bhi browser page cache nahi kar payega
        registry.addInterceptor(cacheInterceptor)
                .addPathPatterns("/student/**", "/company/**", "/profile", "/applications", "/certificates", "/explore-programs");
    }
}