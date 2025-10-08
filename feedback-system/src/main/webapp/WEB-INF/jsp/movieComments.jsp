<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Comments - ${movie.title}</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <style>
        body {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #7e22ce 100%);
            min-height: 100vh;
            padding-bottom: 3rem;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .comments-container {
            max-width: 900px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        .movie-header {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .movie-header h1 {
            color: #333;
            font-weight: 700;
            margin-bottom: 1rem;
        }

        .movie-meta {
            display: flex;
            gap: 1.5rem;
            flex-wrap: wrap;
            color: #666;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .rating-badge {
            background: linear-gradient(135deg, #ffd700 0%, #ffed4e 100%);
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            color: #333;
        }

        .comments-section {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .section-title {
            color: #333;
            font-weight: 700;
            font-size: 1.8rem;
            margin-bottom: 1.5rem;
        }

        .comment-card {
            border: 2px solid #e9ecef;
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            transition: all 0.3s ease;
        }

        .comment-card:hover {
            border-color: #667eea;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.1);
        }

        .comment-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .comment-rating {
            display: flex;
            gap: 0.25rem;
        }

        .star {
            color: #ffd700;
            font-size: 1.2rem;
        }

        .star.empty {
            color: #ddd;
        }

        .comment-text {
            color: #555;
            line-height: 1.6;
            margin-bottom: 1rem;
        }

        .comment-meta {
            display: flex;
            gap: 1.5rem;
            font-size: 0.9rem;
            color: #6c757d;
            flex-wrap: wrap;
        }

        .meta-badge {
            background: #f8f9fa;
            padding: 0.25rem 0.75rem;
            border-radius: 15px;
        }

        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: #6c757d;
        }

        .empty-state i {
            font-size: 4rem;
            color: #dee2e6;
            margin-bottom: 1rem;
        }

        .btn-back {
            background: white;
            border: 2px solid #667eea;
            color: #667eea;
            padding: 0.75rem 1.5rem;
            font-weight: 600;
            border-radius: 8px;
            text-decoration: none;
        }

        .btn-back:hover {
            background: #667eea;
            color: white;
        }

        .btn-add-feedback {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 0.75rem 1.5rem;
            font-weight: 600;
            border-radius: 8px;
            text-decoration: none;
        }

        .btn-add-feedback:hover {
            transform: translateY(-2px);
            color: white;
        }

        .action-buttons {
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }

        .stats-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 1rem 1.5rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
        }

        .stats-content h3 {
            margin: 0;
            font-size: 1rem;
            opacity: 0.9;
        }

        .stats-content p {
            margin: 0;
            font-size: 1.8rem;
            font-weight: 700;
        }

        .comment-actions {
            display: flex;
            gap: 0.5rem;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid #e9ecef;
        }

        .btn-edit, .btn-delete {
            padding: 0.5rem 1rem;
            border-radius: 6px;
            font-size: 0.875rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 0.25rem;
        }

        .btn-edit {
            background: #667eea;
            color: white;
        }

        .btn-edit:hover {
            background: #5568d3;
            color: white;
            transform: translateY(-1px);
        }

        .btn-delete {
            background: #dc3545;
            color: white;
        }

        .btn-delete:hover {
            background: #bb2d3b;
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">
                <i class="bi bi-film"></i> CineBook
            </a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/feedback/add">Feedback</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="comments-container">
        <c:if test="${not empty movie}">
            <div class="movie-header">
                <h1>${movie.title}</h1>
                <div class="movie-meta">
                    <span class="rating-badge">
                        <i class="bi bi-star-fill"></i>
                        <fmt:formatNumber value="${movie.rating}" maxFractionDigits="1"/>
                    </span>
                    <div class="meta-item">
                        <i class="bi bi-bookmark"></i> ${movie.genre}
                    </div>
                    <div class="meta-item">
                        <i class="bi bi-clock"></i> ${movie.duration} min
                    </div>
                    <div class="meta-item">
                        <i class="bi bi-tag"></i> Rs. ${movie.ticketPrice}
                    </div>
                </div>
            </div>
        </c:if>

        <div class="action-buttons">
            <a href="${pageContext.request.contextPath}/" class="btn-back">
                <i class="bi bi-arrow-left"></i> Back to Movies
            </a>
            <a href="${pageContext.request.contextPath}/feedback/add?movieId=${movie.id}" class="btn-add-feedback">
                <i class="bi bi-plus-circle"></i> Add Your Feedback
            </a>
        </div>

        <div class="comments-section">
            <div class="section-title">
                <i class="bi bi-chat-dots"></i>
                Customer Feedback
                <span class="badge bg-primary ms-2">${fn:length(feedbacks)}</span>
            </div>

            <c:if test="${not empty feedbacks}">
                <c:set var="totalRating" value="0"/>
                <c:forEach items="${feedbacks}" var="fb">
                    <c:set var="totalRating" value="${totalRating + fb.rating}"/>
                </c:forEach>
                <c:set var="avgRating" value="${totalRating / fn:length(feedbacks)}"/>

                <div class="stats-card">
                    <div class="stats-content">
                        <h3>Average Rating</h3>
                        <p><fmt:formatNumber value="${avgRating}" maxFractionDigits="1"/> / 5.0</p>
                    </div>
                </div>
            </c:if>

            <c:choose>
                <c:when test="${not empty feedbacks}">
                    <c:forEach items="${feedbacks}" var="feedback">
                        <div class="comment-card">
                            <div class="comment-header">
                                <div class="comment-rating">
                                    <c:forEach begin="1" end="5" var="i">
                                        <c:choose>
                                            <c:when test="${i <= feedback.rating}">
                                                <i class="bi bi-star-fill star"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <i class="bi bi-star star empty"></i>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:forEach>
                                </div>
                                <span class="meta-badge">
                                    <i class="bi bi-tag-fill"></i> ${feedback.feedbackType}
                                </span>
                            </div>

                            <c:if test="${not empty feedback.comment}">
                                <p class="comment-text">${feedback.comment}</p>
                            </c:if>

                            <div class="comment-meta">
                                <span class="meta-badge">
                                    <i class="bi bi-person-circle"></i> Customer #${feedback.customerId}
                                </span>
                                <c:if test="${not empty feedback.createdAt}">
                                    <span class="meta-badge">
                                        <i class="bi bi-calendar3"></i>
                                        ${feedback.createdAt.toLocalDate()}
                                    </span>
                                    <span class="meta-badge">
                                        <i class="bi bi-clock"></i>
                                        ${feedback.createdAt.toLocalTime().toString().substring(0, 5)}
                                    </span>
                                </c:if>
                            </div>

                            <div class="comment-actions">
                                <a href="${pageContext.request.contextPath}/feedback/edit/${feedback.id}" class="btn-edit">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </a>
                                <form action="${pageContext.request.contextPath}/feedback/delete/${feedback.id}"
                                      method="post"
                                      style="display: inline; margin: 0;"
                                      onsubmit="return confirm('Are you sure you want to delete this feedback?');">
                                    <button type="submit" class="btn-delete">
                                        <i class="bi bi-trash"></i> Delete
                                    </button>
                                </form>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <i class="bi bi-chat-square-text"></i>
                        <h3>No feedback yet</h3>
                        <p>Be the first to share your thoughts about this movie!</p>
                        <a href="${pageContext.request.contextPath}/feedback/add?movieId=${movie.id}"
                           class="btn-add-feedback mt-3">
                            <i class="bi bi-plus-circle"></i> Add Your Feedback
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>