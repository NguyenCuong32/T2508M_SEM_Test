package com.tasc.travel.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Override
    public void addCorsMappings(CorsRegistry registry) {
        // Public read-only routes used by the Flutter web client.
        registry.addMapping("/api/places/getAllPlace").allowedMethods("GET");
        registry.addMapping("/images/**").allowedMethods("GET");
    }
}
