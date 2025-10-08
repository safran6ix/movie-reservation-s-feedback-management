<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Feedback - Movie Feedback System</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 2rem 0;
        }

        .feedback-container {
            max-width: 600px;
            margin: 0 auto;
        }

        .feedback-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            padding: 2.5rem;
            animation: slideIn 0.5s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .page-title {
            color: #333;
            font-weight: 700;
            margin-bottom: 1.5rem;
            text-align: center;
            position: relative;
            padding-bottom: 15px;
        }

        .page-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: linear-gradient(90deg, #667eea, #764ba2);
            border-radius: 2px;
        }

        .form-label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 0.5rem;
        }

        .form-control, .form-select {
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 0.75rem;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }

        .input-icon {
            position: relative;
        }

        .input-icon i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }

        .input-icon .form-control {
            padding-left: 2.5rem;
        }

        .btn-submit {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 0.75rem 2rem;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s ease;
            width: 100%;
            margin-top: 1rem;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-cancel {
            background: white;
            border: 2px solid #6c757d;
            color: #6c757d;
            padding: 0.75rem 2rem;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s ease;
            width: 100%;
            margin-top: 0.5rem;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }

        .btn-cancel:hover {
            background: #6c757d;
            color: white;
            transform: translateY(-2px);
        }

        .alert {
            border-radius: 8px;
            border: none;
            margin-bottom: 1.5rem;
        }

        .optional-badge {
            font-size: 0.75rem;
            background: #e9ecef;
            color: #6c757d;
            padding: 0.25rem 0.5rem;
            border-radius: 4px;
            margin-left: 0.5rem;
        }

        .readonly-field {
            background-color: #f8f9fa;
            cursor: not-allowed;
        }

        .info-badge {
            background: #e7f3ff;
            color: #0c5460;
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            border-left: 4px solid #667eea;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="feedback-container">
            <div class="feedback-card">
                <h2 class="page-title">
                    <i class="bi bi-pencil-square"></i> Edit Feedback
                </h2>

                <div class="info-badge">
                    <i class="bi bi-info-circle-fill me-2"></i>
                    <strong>Editing Feedback #${feedback.id}</strong>
                </div>

                <!-- Success Message -->
                <c:if test="${not empty success}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i>${success}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Error Message -->
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Feedback Edit Form -->
                <form:form method="POST" modelAttribute="feedback"
                          action="${pageContext.request.contextPath}/feedback/update/${feedback.id}">

                    <!-- Customer ID (Read-only) -->
                    <div class="mb-3">
                        <label for="customerId" class="form-label">
                            <i class="bi bi-person-fill"></i> Customer ID
                            <span class="optional-badge">Read-only</span>
                        </label>
                        <div class="input-icon">
                            <i class="bi bi-hash"></i>
                            <form:input path="customerId" class="form-control readonly-field"
                                       id="customerId" readonly="true"/>
                        </div>
                    </div>

                    <!-- Movie ID (Read-only) -->
                    <div class="mb-3">
                        <label for="movieId" class="form-label">
                            <i class="bi bi-film"></i> Movie ID
                            <span class="optional-badge">Read-only</span>
                        </label>
                        <div class="input-icon">
                            <i class="bi bi-hash"></i>
                            <form:input path="movieId" class="form-control readonly-field"
                                       id="movieId" readonly="true"/>
                        </div>
                    </div>

                    <!-- Feedback Type -->
                    <div class="mb-3">
                        <label for="feedbackType" class="form-label">
                            <i class="bi bi-list-ul"></i> Feedback Type
                        </label>
                        <form:select path="feedbackType" class="form-select" id="feedbackType" required="required">
                            <form:option value="" label="-- Select Type --" disabled="true"/>
                            <form:option value="MOVIE" label="Movie" />
                            <form:option value="SERVICE" label="Service" />
                            <form:option value="WEBSITE" label="Website" />
                            <form:option value="BOOKING" label="Booking" />
                            <form:option value="OTHER" label="Other" />
                        </form:select>
                    </div>

                    <!-- Rating -->
                    <div class="mb-3">
                        <label for="rating" class="form-label">
                            <i class="bi bi-star-fill"></i> Rating
                        </label>
                        <form:input path="rating" type="number" class="form-control" id="rating"
                                    min="1" max="5" placeholder="Enter rating (1-5)" required="required"/>
                        <div class="form-text">Please rate from 1 (poor) to 5 (excellent)</div>
                    </div>

                    <!-- Comment -->
                    <div class="mb-3">
                        <label for="comment" class="form-label">
                            <i class="bi bi-chat-left-text"></i> Your Comments
                        </label>
                        <form:textarea path="comment" class="form-control" id="comment"
                                       rows="5" placeholder="Share your thoughts and feedback here..."
                                       required="required"/>
                        <div class="form-text" id="charCount">Minimum 10 characters</div>
                    </div>

                    <!-- Submit Button -->
                    <button type="submit" class="btn btn-submit">
                        <i class="bi bi-check-circle-fill me-2"></i>Update Feedback
                    </button>

                    <!-- Cancel Button -->
                    <a href="${pageContext.request.contextPath}/movie/${feedback.movieId}/comments"
                       class="btn-cancel">
                        <i class="bi bi-x-circle me-2"></i>Cancel
                    </a>

                </form:form>
            </div>
        </div>
    </div>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Auto-dismiss alerts after 5 seconds
        setTimeout(function() {
            var alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                var bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            });
        }, 5000);

        // Character counter for comment
        const commentField = document.getElementById('comment');
        const charCount = document.getElementById('charCount');

        if (commentField && charCount) {
            // Initial count on page load
            updateCharCount();

            // Update on input
            commentField.addEventListener('input', updateCharCount);

            function updateCharCount() {
                const length = commentField.value.length;
                if (length < 10) {
                    charCount.textContent = `${10 - length} more characters needed`;
                    charCount.classList.remove('text-success');
                    charCount.classList.add('text-danger');
                } else {
                    charCount.textContent = `${length} characters`;
                    charCount.classList.remove('text-danger');
                    charCount.classList.add('text-success');
                }
            }
        }

        // Highlight the current rating value
        const ratingInput = document.getElementById('rating');
        if (ratingInput) {
            ratingInput.addEventListener('input', function() {
                const value = parseInt(this.value);
                if (value < 1) this.value = 1;
                if (value > 5) this.value = 5;
            });
        }
    </script>
</body>
</html>