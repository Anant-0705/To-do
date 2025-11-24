<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.task.TaskDAO, com.task.TaskDAO.Task, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Task Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>📝 Task Management System</h1>

        <%
            String message = null;
            String messageType = null;

            // Handle form submissions
            String action = request.getParameter("action");
            TaskDAO dao = new TaskDAO();

            if ("add".equals(action)) {
                String title = request.getParameter("title");
                if (title != null && !title.trim().isEmpty()) {
                    if (dao.addTask(title.trim())) {
                        message = "Task added successfully!";
                        messageType = "success";
                    } else {
                        message = "Failed to add task.";
                        messageType = "error";
                    }
                }
            }

            if ("complete".equals(action)) {
                String idParam = request.getParameter("id");
                if (idParam != null) {
                    int id = Integer.parseInt(idParam);
                    if (dao.completeTask(id)) {
                        message = "Task marked as completed!";
                        messageType = "success";
                    }
                }
            }

            if ("delete".equals(action)) {
                String idParam = request.getParameter("id");
                if (idParam != null) {
                    int id = Integer.parseInt(idParam);
                    if (dao.deleteTask(id)) {
                        message = "Task deleted successfully!";
                        messageType = "success";
                    }
                }
            }
        %>

        <!-- Alert Message -->
        <% if (message != null) { %>
            <div class="alert alert-<%= messageType %>">
                <%= message %>
            </div>
        <% } %>

        <!-- Add Task Form -->
        <form method="post" action="index.jsp" class="add-form">
            <input type="hidden" name="action" value="add">
            <input type="text" name="title" placeholder="Enter new task..." required>
            <button type="submit">➕ Add Task</button>
        </form>

        <!-- Task List Table -->
        <table>
            <thead>
                <tr>
                    <th width="10%">ID</th>
                    <th width="45%">Task</th>
                    <th width="15%">Status</th>
                    <th width="30%">Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Task> tasks = dao.getAllTasks();

                    if (tasks.isEmpty()) {
                %>
                    <tr>
                        <td colspan="4" class="no-tasks">
                            No tasks yet. Add your first task above! 🚀
                        </td>
                    </tr>
                <%
                    } else {
                        for (Task task : tasks) {
                %>
                    <tr>
                        <td><%= task.getId() %></td>
                        <td class="task-<%= task.getStatus() %>">
                            <%= task.getTitle() %>
                        </td>
                        <td>
                            <span class="status-<%= task.getStatus() %>">
                                <%= task.getStatus() %>
                            </span>
                        </td>
                        <td>
                            <% if ("pending".equals(task.getStatus())) { %>
                                <a href="index.jsp?action=complete&id=<%= task.getId() %>"
                                   class="btn btn-complete">
                                    ✓ Complete
                                </a>
                            <% } %>
                            <a href="index.jsp?action=delete&id=<%= task.getId() %>"
                               class="btn btn-delete"
                               onclick="return confirm('Are you sure you want to delete this task?')">
                                ✗ Delete
                            </a>
                        </td>
                    </tr>
                <%
                        }
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>