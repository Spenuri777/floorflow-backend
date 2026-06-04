package org.example.server.dto.project;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ProjectFullDTO {

    private Long id;
    private Long userId;
    private String name;
    private String data;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
