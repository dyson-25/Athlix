package com.athlix.common.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;

import java.time.LocalDateTime;
import java.util.List;

@Getter
@Builder
@AllArgsConstructor
public class ErrorResponse {

    private boolean success;
    private String message;
    private List<ValidationError> errors;
    private LocalDateTime timestamp;

}