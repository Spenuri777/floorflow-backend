package org.example.server.service;

import lombok.RequiredArgsConstructor;
import org.example.server.dto.project.*;
import org.example.server.entity.Project;
import org.example.server.entity.User;
import org.example.server.exception.ResourceNotFoundException;
import org.example.server.repository.ProjectRepository;
import org.example.server.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ProjectService {

    private final ProjectRepository projectRepository;
    private final UserRepository userRepository;

    public List<ProjectSummaryDTO> getProjectsByUser(Long userId) {
        if (!userRepository.existsById(userId)) {
            throw new ResourceNotFoundException("User not found with id: " + userId);
        }

        return projectRepository.findAllByUserIdOrderByUpdatedAtDesc(userId)
                .stream()
                .map(this::toSummaryDTO)
                .collect(Collectors.toList());
    }

    public ProjectFullDTO getProjectById(Long id) {
        Project project = projectRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Project not found with id: " + id));
        return toFullDTO(project);
    }

    @Transactional
    public ProjectFullDTO createProject(Long userId, CreateProjectRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found with id: " + userId));

        Project project = Project.builder()
                .user(user)
                .name(request.getName())
                .data("{}")
                .build();

        Project saved = projectRepository.save(project);
        return toFullDTO(saved);
    }

    @Transactional
    public ProjectFullDTO updateProject(Long id, ProjectUpdateDTO request) {
        Project project = projectRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Project not found with id: " + id));

        project.setName(request.getName());
        project.setData(request.getData());

        Project updated = projectRepository.save(project);
        return toFullDTO(updated);
    }

    @Transactional
    public void deleteProject(Long id) {
        if (!projectRepository.existsById(id)) {
            throw new ResourceNotFoundException("Project not found with id: " + id);
        }
        projectRepository.deleteById(id);
    }

    private ProjectSummaryDTO toSummaryDTO(Project project) {
        return ProjectSummaryDTO.builder()
                .id(project.getId())
                .name(project.getName())
                .createdAt(project.getCreatedAt())
                .updatedAt(project.getUpdatedAt())
                .build();
    }

    private ProjectFullDTO toFullDTO(Project project) {
        return ProjectFullDTO.builder()
                .id(project.getId())
                .userId(project.getUser().getId())
                .name(project.getName())
                .data(project.getData())
                .createdAt(project.getCreatedAt())
                .updatedAt(project.getUpdatedAt())
                .build();
    }
}
