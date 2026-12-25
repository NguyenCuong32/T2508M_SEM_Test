package com.example.demo.exception;

/**
 * Thrown when a client submits invalid input parameters or payload data.
 */
public class BadRequestException extends RuntimeException {
    public BadRequestException(String message) {
        super(message);
    }
}
