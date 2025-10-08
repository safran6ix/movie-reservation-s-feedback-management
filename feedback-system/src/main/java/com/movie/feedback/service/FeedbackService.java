package com.movie.feedback.service;

import com.movie.feedback.FeedbackType;
import com.movie.feedback.model.Feedback;

import java.util.List;
import java.util.Optional;

public interface FeedbackService {
    List<Feedback> getAllFeedback();
    Optional<Feedback> getFeedbackById(Long id);
    List<Feedback> getFeedbackByCustomerId(Long customerId);
    List<Feedback> getFeedbackByMovieId(Long movieId);
    List<Feedback> getFeedbackByType(FeedbackType feedbackType);
    Feedback createFeedback(Feedback feedback);
    Feedback updateFeedback(Long id, Feedback feedbackDetails);
    void deleteFeedback(Long id);
    Double getAverageRatingForMovie(Long movieId);
    Double getAverageRatingForFeedbackType(FeedbackType feedbackType);
    boolean existsByCustomerAndMovie(Long customerId, Long movieId);
}