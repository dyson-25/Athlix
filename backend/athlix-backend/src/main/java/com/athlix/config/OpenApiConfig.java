package com.athlix.config;

import io.swagger.v3.oas.models.ExternalDocumentation;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.License;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI athlixOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("Athlix API")
                        .description("REST API for Athlix - Fitness Social Media Platform")
                        .version("v1.0.0")
                        .contact(new Contact()
                                .name("Athlix Development Team")
                                .email("support@athlix.com"))
                        .license(new License()
                                .name("Private Project")))
                .externalDocs(new ExternalDocumentation()
                        .description("Athlix Documentation"));
    }
}