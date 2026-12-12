package com.portafolio.evidencias.config;

import com.portafolio.evidencias.service.EvidenciasStorageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.web.server.MimeMappings;
import org.springframework.boot.web.server.WebServerFactoryCustomizer;
import org.springframework.boot.web.servlet.server.ConfigurableServletWebServerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.nio.file.Path;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    private final EvidenciasStorageService evidenciasStorageService;

    @Autowired
    public WebMvcConfig(EvidenciasStorageService evidenciasStorageService) {
        this.evidenciasStorageService = evidenciasStorageService;
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Prioriza el almacenamiento persistente en disco (p. ej. /home/site/evidencias en Azure)
        // y mantiene fallback a los archivos históricos empaquetados en el WAR.
        Path uploadDir = evidenciasStorageService.obtenerDirectorioAlmacenamiento();
        String uploadLocation = uploadDir.toUri().toString();
        if (!uploadLocation.endsWith("/")) {
            uploadLocation += "/";
        }

        registry.addResourceHandler("/evidencias/**")
                .addResourceLocations(
                        uploadLocation,
                        "classpath:/static/evidencias/"
                );
    }

    @Bean
    public WebServerFactoryCustomizer<ConfigurableServletWebServerFactory> evidenciasMimeTypeCustomizer() {
        return factory -> {
            MimeMappings mappings = new MimeMappings(MimeMappings.DEFAULT);
            mappings.add("apk", "application/vnd.android.package-archive");
            mappings.add("zip", "application/zip");
            mappings.add("rar", "application/vnd.rar");
            factory.setMimeMappings(mappings);
        };
    }
}
