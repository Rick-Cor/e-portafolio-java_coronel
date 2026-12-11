package com.portafolio.evidencias.config;

import org.springframework.boot.web.server.MimeMappings;
import org.springframework.boot.web.server.WebServerFactoryCustomizer;
import org.springframework.boot.web.servlet.server.ConfigurableServletWebServerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Permite servir dinámicamente los archivos subidos al disco sin reiniciar el servidor
        Path uploadDir = Paths.get("src/main/resources/static/evidencias").toAbsolutePath().normalize();
        try {
            Files.createDirectories(uploadDir);
        } catch (IOException ignored) {
        }

        String uploadLocation = uploadDir.toUri().toString();
        if (!uploadLocation.endsWith("/")) {
            uploadLocation += "/";
        }

        registry.addResourceHandler("/evidencias/**")
                .addResourceLocations(
                        "classpath:/static/evidencias/",
                        uploadLocation
                );
    }

    @Bean
    public WebServerFactoryCustomizer<ConfigurableServletWebServerFactory> apkMimeTypeCustomizer() {
        return factory -> {
            MimeMappings mappings = new MimeMappings(MimeMappings.DEFAULT);
            mappings.add("apk", "application/vnd.android.package-archive");
            factory.setMimeMappings(mappings);
        };
    }
}
