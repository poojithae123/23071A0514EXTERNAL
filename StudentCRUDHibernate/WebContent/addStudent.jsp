<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp" />

<div class="card" style="max-width: 800px; margin: 0 auto;">
    <div class="page-header">
        <h2><i class="fa-solid fa-user-plus"></i> Add New Student</h2>
        <a href="${pageContext.request.contextPath}/list" class="btn btn-outline">
            <i class="fa-solid fa-arrow-left"></i> Back to List
        </a>
    </div>

    <form action="insert" method="post" id="studentForm">
        <div class="form-grid">
            <div class="form-group">
                <label for="rollNumber">Roll Number <span style="color: var(--danger);">*</span></label>
                <input type="text" id="rollNumber" name="rollNumber" class="form-control" required placeholder="e.g. 23071A0514">
            </div>

            <div class="form-group">
                <label for="firstName">First Name <span style="color: var(--danger);">*</span></label>
                <input type="text" id="firstName" name="firstName" class="form-control" required placeholder="First Name">
            </div>

            <div class="form-group">
                <label for="lastName">Last Name <span style="color: var(--danger);">*</span></label>
                <input type="text" id="lastName" name="lastName" class="form-control" required placeholder="Last Name">
            </div>
            
            <div class="form-group">
                <label for="email">Email Address <span style="color: var(--danger);">*</span></label>
                <input type="email" id="email" name="email" class="form-control" required placeholder="student@vnrvjiet.in">
                <small id="emailError" style="color: var(--danger); display: none; margin-top: 5px;">Please enter a valid email address.</small>
            </div>
            
            <div class="form-group">
                <label for="course">Course/Department <span style="color: var(--danger);">*</span></label>
                <select id="course" name="course" class="form-control" required>
                    <option value="" disabled selected>Select a department</option>
                    <option value="CSE">Computer Science and Engineering (CSE)</option>
                    <option value="ECE">Electronics and Communication (ECE)</option>
                    <option value="EEE">Electrical and Electronics (EEE)</option>
                    <option value="IT">Information Technology (IT)</option>
                    <option value="MECH">Mechanical Engineering (MECH)</option>
                    <option value="CIVIL">Civil Engineering (CIVIL)</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="yearOfStudy">Year of Study <span style="color: var(--danger);">*</span></label>
                <input type="number" id="yearOfStudy" name="yearOfStudy" class="form-control" required min="1" max="4" placeholder="1 to 4">
                <small id="yearError" style="color: var(--danger); display: none; margin-top: 5px;">Year must be between 1 and 4.</small>
            </div>
        </div>

        <div class="form-actions">
            <button type="reset" class="btn btn-outline"><i class="fa-solid fa-rotate-left"></i> Reset Form</button>
            <button type="submit" class="btn btn-success"><i class="fa-solid fa-save"></i> Save Student</button>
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
