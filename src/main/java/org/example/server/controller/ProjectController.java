package org.example.server.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.example.server.dto.project.*;
import org.example.server.service.ProjectService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/projects")
@RequiredArgsConstructor
public class ProjectController {

    private final ProjectService projectService;

    @GetMapping("/user/{userId}")
    public ResponseEntity<List<ProjectSummaryDTO>> getProjectsByUser(@PathVariable Long userId) {
        List<ProjectSummaryDTO> projects = projectService.getProjectsByUser(userId);
        return ResponseEntity.ok(projects);
    }

    @GetMapping("/{id}")
    public ResponseEntity<ProjectFullDTO> getProject(@PathVariable Long id) {
        ProjectFullDTO project = projectService.getProjectById(id);
        return ResponseEntity.ok(project);
    }

    @PostMapping("/user/{userId}")
    public ResponseEntity<ProjectFullDTO> createProject(
            @PathVariable Long userId,
            @Valid @RequestBody CreateProjectRequest request) {
        ProjectFullDTO project = projectService.createProject(userId, request);
        return ResponseEntity.status(HttpStatus.CREATED).body(project);
    }

    @PutMapping("/{id}")
    public ResponseEntity<ProjectFullDTO> updateProject(
            @PathVariable Long id,
            @Valid @RequestBody ProjectUpdateDTO request) {
        ProjectFullDTO project = projectService.updateProject(id, request);
        return ResponseEntity.ok(project);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteProject(@PathVariable Long id) {
        projectService.deleteProject(id);
        return ResponseEntity.noContent().build();
    }
}
