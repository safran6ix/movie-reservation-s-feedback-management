<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Booking - Home</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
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
            background-clip: text;
        }

        .hero-section {
            padding: 4rem 0 3rem;
            text-align: center;
        }

        .hero-title {
            color: white;
            font-weight: 800;
            font-size: 3rem;
            margin-bottom: 1rem;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }

        .hero-subtitle {
            color: rgba(255, 255, 255, 0.9);
            font-size: 1.2rem;
            margin-bottom: 2rem;
        }

        .movies-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 1rem;
        }

        .movie-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .movie-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
        }

        .movie-image {
            width: 100%;
            height: 300px;
            object-fit: cover;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .movie-body {
            padding: 1.5rem;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .movie-title {
            font-weight: 700;
            font-size: 1.3rem;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .movie-genre {
            color: #6c757d;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
        }

        .movie-rating {
            display: inline-flex;
            align-items: center;
            gap: 0.3rem;
            background: linear-gradient(135deg, #ffd700 0%, #ffed4e 100%);
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
            font-weight: 600;
            color: #333;
            margin-bottom: 1rem;
        }

        .movie-rating i {
            color: #ff8c00;
        }

        .movie-description {
            color: #666;
            font-size: 0.95rem;
            margin-bottom: 1rem;
            flex-grow: 1;
            line-height: 1.6;
        }

        .movie-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 1rem;
            border-top: 1px solid #e9ecef;
            margin-top: auto;
        }

        .movie-price {
            font-size: 1.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .movie-duration {
            color: #6c757d;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }

        .btn-action {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 0.5rem 1.2rem;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            font-size: 0.9rem;
        }

        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
            color: white;
        }

        .btn-secondary-action {
            background: white;
            border: 2px solid #667eea;
            color: #667eea;
            padding: 0.5rem 1.2rem;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            font-size: 0.9rem;
        }

        .btn-secondary-action:hover {
            background: #667eea;
            color: white;
            transform: translateY(-2px);
        }

        .movie-info-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 1rem;
        }

        .movie-actions {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
        }

        .alert {
            border-radius: 10px;
            border: none;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 2rem;
            }

            .hero-subtitle {
                font-size: 1rem;
            }

            .movie-actions {
                flex-direction: column;
            }

            .btn-action, .btn-secondary-action {
                width: 100%;
                text-align: center;
            }
        }

        .section-title {
            color: white;
            font-weight: 700;
            font-size: 2rem;
            margin-bottom: 2rem;
            text-align: center;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light sticky-top">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/">
                <i class="bi bi-film"></i> CineBook
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/feedback/add">Feedback</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <div class="hero-section">
        <div class="container">
            <h1 class="hero-title">
                <i class="bi bi-camera-reels"></i> Welcome to CineBook
            </h1>
            <p class="hero-subtitle">
                Book your favorite movies and share your experience
            </p>
        </div>
    </div>

    <!-- Success Message -->
    <c:if test="${not empty success}">
        <div class="container mb-4">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>${success}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    </c:if>

    <!-- Movies Section -->
    <div class="movies-container">
        <h2 class="section-title">Now Showing</h2>

        <div class="row g-4">
            <c:forEach items="${movies}" var="movie">
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="movie-card">
                        <img src="${movie.imageUrl}" alt="${movie.title}" class="movie-image"
                             onerror="this.src='https://via.placeholder.com/400x300/667eea/ffffff?text=${movie.title}'">

                        <div class="movie-body">
                            <h3 class="movie-title">${movie.title}</h3>

                            <div class="movie-info-badge">
                                <span class="movie-rating">
                                    <i class="bi bi-star-fill"></i>
                                    <fmt:formatNumber value="${movie.rating}" maxFractionDigits="1"/>
                                </span>
                                <span class="movie-duration">
                                    <i class="bi bi-clock"></i> ${movie.duration}
                                </span>
                            </div>

                            <p class="movie-genre">
                                <i class="bi bi-bookmark"></i> ${movie.genre}
                            </p>

                            <p class="movie-description">
                                ${movie.description}
                            </p>

                            <div class="movie-footer">
                                <div>
                                    <div class="movie-price">
                                        Rs. ${movie.ticketPrice}
                                    </div>
                                    <small class="text-muted">per ticket</small>
                                </div>
                            </div>

                            <div class="movie-actions mt-3">
                                <a href="${pageContext.request.contextPath}/feedback/add?movieId=${movie.id}"
                                   class="btn-action flex-fill">
                                    <i class="bi bi-chat-square-text"></i> Add Feedback
                                </a>
                                <a href="${pageContext.request.contextPath}/movie/${movie.id}/comments"
                                   class="btn-secondary-action flex-fill">
                                    <i class="bi bi-eye"></i> View Comments
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Auto-dismiss success alert after 5 seconds
        setTimeout(function() {
            var alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                var bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            });
        }, 5000);
    </script>
</body>
</html>