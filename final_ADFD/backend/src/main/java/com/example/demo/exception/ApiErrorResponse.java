package com.example.demo.exception;

import java.time.Instant;

/**
 * Standardized error response payload for REST endpoints.
 */
public record ApiErrorResponse(
        int status,
        String message,
        Instant timestamp
) {
}
