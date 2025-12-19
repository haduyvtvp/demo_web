package com.example.demo;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import org.springframework.stereotype.Service;

@Service
public class TodoService {
    private List<Todo> todos = new ArrayList<>();

    public TodoService() {
        todos.add(new Todo(UUID.randomUUID().toString(), "Học Spring Boot", false));
        todos.add(new Todo(UUID.randomUUID().toString(), "Làm bài tập", true));
    }

    public List<Todo> getAllTodos() {
        return todos;
    }

    public void addTodo(String task) {
        todos.add(new Todo(UUID.randomUUID().toString(), task, false));
    }

    public void deleteTodo(String id) {
        todos.removeIf(todo -> todo.getId().equals(id));
    }
}