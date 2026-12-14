package dev.sunny.towerman.core;

import java.time.Instant;
import java.util.UUID;

public record Job(
        UUID id,
        String name,
        String payload,
        long intervalMs,
        JobState state,
        Instant nextRunAt,
        int attempt
) {
    public Job {
        if(intervalMs <= 0) throw new IllegalArgumentException("intervalMs ");
    }
}
