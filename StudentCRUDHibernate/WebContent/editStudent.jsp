<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="header.jsp" />

<div class="card" style="max-width: 800px; margin: 0 auto;">
    <div class="page-header">
        <h2><i class="fa-solid fa-user-pen"></i> Edit Student Profile</h2>
        <a href="${pageContext.request.contextPath}/list" class="btn btn-outline">
            <i class="fa-solid fa-arrow-left"></i> Back to List
        </a>
    </div>

    <form action="update" method="post" id="studentForm">
        <c:if test="${student != null}">
            <input type="hidden" name="id" value="<c:out value='${student.id}' />" />
        </c:if>
        
        <div class="form-grid">
            <div class="form-group">
                <label for="rollNumber">Roll Number <span style="color: var(--danger);">*</span></label>
                <input type="text" id="rollNumber" name="rollNumber" class="form-control" value="<c:out value='${student.rollNumber}' />" required placeholder="e.g. 23071A0514">
            </div>

            <div class="form-group">
                <label for="firstName">First Name <span style="color: var(--danger);">*</span></label>
                <input type="text" id="firstName" name="firstName" class="form-control" value="<c:out value='${student.firstName}' />" required placeholder="First Name">
            </div>

            <div class="form-group">
                <label for="lastName">Last Name <span style="color: var(--danger);">*</span></label>
                <input type="text" id="lastName" name="lastName" class="form-control" value="<c:out value='${student.lastName}' />" required placeholder="Last Name">
            </div>
            
            <div class="form-group">
                <label for="email">Email Address <span style="color: var(--danger);">*</span></label>
                <input type="email" id="email" name="email" class="form-control" value="<c:out value='${student.email}' />" required placeholder="student@vnrvjiet.in">
                <small id="emailError" style="color: var(--danger); display: none; margin-top: 5px;">Please enter a valid email address.</small>
            </div>
            
            <div class="form-group">
                <label for="course">Course/Department <span style="color: var(--danger);">*</span></label>
                <select id="course" name="course" class="form-control" required>
                    <option value="" disabled>Select a department</option>
                    <option value="CSE" <c:if test="${student.course == 'CSE'}">selected</c:if>>Computer Science and Engineering (CSE)</option>
                    <option value="ECE" <c:if test="${student.course == 'ECE'}">selected</c:if>>Electronics and Communication (ECE)</option>
                    <option value="EEE" <c:if test="${student.course == 'EEE'}">selected</c:if>>Electrical and Electronics (EEE)</option>
                    <option value="IT" <c:if test="${student.course == 'IT'}">selected</c:if>>Information Technology (IT)</option>
                    <option value="MECH" <c:if test="${student.course == 'MECH'}">selected</c:if>>Mechanical Engineering (MECH)</option>
                    <option value="CIVIL" <c:if test="${student.course == 'CIVIL'}">selected</c:if>>Civil Engineering (CIVIL)</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="yearOfStudy">Year of Study <span style="color: var(--danger);">*</span></label>
                <input type="number" id="yearOfStudy" name="yearOfStudy" class="form-control" value="<c:out value='${student.yearOfStudy}' />" required min="1" max="4" placeholder="1 to 4">
                <small id="yearError" style="color: var(--danger); display: none; margin-top: 5px;">Year must be between 1 and 4.</small>
            </div>
        </div>

        <div class="form-actions">
            <button type="reset" class="btn btn-outline"><i class="fa-solid fa-rotate-left"></i> Undo Changes</button>
            <button type="submit" class="btn btn-primary"><i class="fa-solid fa-save"></i> Update Profile</button>
        </div>
    </form>
</div>

<script>
document.getElementById('studentForm').addEventListener('submit', function(event) {
    let isValid = true;
    
    const email = document.getElementById('email').value;
    const emailPattern = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
    const emailError = document.getElementById('emailError');
    if (!emailPattern.test(email)) {
        emailError.style.display = 'block';
        isValid = false;
    } else {
        emailError.style.display = 'none';
    }

    const year = parseInt(document.getElementById('yearOfStudy').value, 10);
    const yearError = document.getElementById('yearError');
    if (isNaN(year) || year < 1 || year > 4) {
        yearError.style.display = 'block';
        isValid = false;
    } else {
        yearError.style.display = 'none';
    }

    if (!isValid) {
        event.preventDefault();
    }
});
</script>

<jsp:include page="footer.jsp" />
