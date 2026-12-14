package dev.sunny.towerman.core;

import java.time.Instant;
import java.util.UUID;

public record JobRun (
        long id,
        UUID jobId,
        int attempt,
        String workerId,
        Instant startedAt,
        Instant finishedAt,
        Outcome outcome,
        String error
) {
    public enum Outcome { SUCCESS, FAILURE}
}
