package com.movie.feedback.repository;

import com.movie.feedback.FeedbackType;
import com.movie.feedback.model.Feedback;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FeedbackRepository extends JpaRepository<Feedback, Long> {

    List<Feedback> findByCustomerId(Long customerId);
    List<Feedback> findByMovieId(Long movieId);
    List<Feedback> findByFeedbackType(FeedbackType feedbackType);
    Optional<Feedback> findByCustomerIdAndMovieId(Long customerId, Long movieId);
    List<Feedback> findByRatingBetween(Integer minRating, Integer maxRating);

    @Query("SELECT AVG(f.rating) FROM Feedback f WHERE f.movieId = :movieId")
    Double findAverageRatingByMovieId(@Param("movieId") Long movieId);

    @Query("SELECT AVG(f.rating) FROM Feedback f WHERE f.feedbackType = :feedbackType")
    Double findAverageRatingByFeedbackType(@Param("feedbackType") FeedbackType feedbackType);
}