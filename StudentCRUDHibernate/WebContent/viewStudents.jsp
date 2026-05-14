<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="card">
    <div class="page-header">
        <h2><i class="fa-solid fa-list"></i> Student Dashboard</h2>
        <a href="${pageContext.request.contextPath}/new" class="btn btn-primary">
            <i class="fa-solid fa-plus"></i> Add New Student
        </a>
    </div>

    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th>Roll No</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Course</th>
                    <th>Year</th>
                    <th style="text-align: right;">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="student" items="${listStudent}">
                    <tr>
                        <td><strong><c:out value="${student.rollNumber}" /></strong></td>
                        <td><c:out value="${student.firstName}" /></td>
                        <td><c:out value="${student.lastName}" /></td>
                        <td><c:out value="${student.email}" /></td>
                        <td><span class="badge"><c:out value="${student.course}" /></span></td>
                        <td><c:out value="${student.yearOfStudy}" /></td>
                        <td style="text-align: right;">
                            <div class="action-buttons" style="justify-content: flex-end;">
                                <a href="${pageContext.request.contextPath}/edit?id=<c:out value='${student.id}' />" class="btn btn-sm btn-outline">
                                    <i class="fa-solid fa-pen-to-square"></i> Edit
                                </a>
                                <a href="${pageContext.request.contextPath}/delete?id=<c:out value='${student.id}' />" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this student?');">
                                    <i class="fa-solid fa-trash"></i> Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listStudent}">
                    <tr>
                        <td colspan="6" style="text-align: center; padding: 3rem; color: var(--text-muted);">
                            <i class="fa-solid fa-folder-open fa-3x" style="margin-bottom: 1rem; opacity: 0.5;"></i>
                            <p>No students found. Add a new student to get started!</p>
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="footer.jsp" />
