package com.movie.feedback.service;

import com.movie.feedback.FeedbackType;
import com.movie.feedback.model.Feedback;
import com.movie.feedback.repository.FeedbackRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class FeedbackServiceImpl implements FeedbackService {

    @Autowired
    private FeedbackRepository feedbackRepository;

    @Override
    public List<Feedback> getAllFeedback() {
        return feedbackRepository.findAll();
    }

    @Override
    public Optional<Feedback> getFeedbackById(Long id) {
        return feedbackRepository.findById(id);
    }

    @Override
    public List<Feedback> getFeedbackByCustomerId(Long customerId) {
        return feedbackRepository.findByCustomerId(customerId);
    }

    @Override
    public List<Feedback> getFeedbackByMovieId(Long movieId) {
        return feedbackRepository.findByMovieId(movieId);
    }

    @Override
    public List<Feedback> getFeedbackByType(FeedbackType feedbackType) {
        return feedbackRepository.findByFeedbackType(feedbackType);
    }

    @Override
    public Feedback createFeedback(Feedback feedback) {
        // Validate that customer hasn't already reviewed this specific movie
        if (feedback.getMovieId() != null &&
                existsByCustomerAndMovie(feedback.getCustomerId(), feedback.getMovieId())) {
            throw new IllegalArgumentException("Customer has already provided feedback for this movie");
        }

        return feedbackRepository.save(feedback);
    }

    @Override
    public Feedback updateFeedback(Long id, Feedback feedbackDetails) {
        Optional<Feedback> optionalFeedback = feedbackRepository.findById(id);

        if (optionalFeedback.isPresent()) {
            Feedback existingFeedback = optionalFeedback.get();

            // Update fields if provided
            if (feedbackDetails.getComment() != null) {
                existingFeedback.setComment(feedbackDetails.getComment());
            }
            if (feedbackDetails.getRating() != null) {
                existingFeedback.setRating(feedbackDetails.getRating());
            }
            if (feedbackDetails.getFeedbackType() != null) {
                existingFeedback.setFeedbackType(feedbackDetails.getFeedbackType());
            }

            return feedbackRepository.save(existingFeedback);
        } else {
            throw new RuntimeException("Feedback not found with id: " + id);
        }
    }

    @Override
    public void deleteFeedback(Long id) {
        if (feedbackRepository.existsById(id)) {
            feedbackRepository.deleteById(id);
        } else {
            throw new RuntimeException("Feedback not found with id: " + id);
        }
    }

    @Override
    public Double getAverageRatingForMovie(Long movieId) {
        return feedbackRepository.findAverageRatingByMovieId(movieId);
    }

    @Override
    public Double getAverageRatingForFeedbackType(FeedbackType feedbackType) {
        return feedbackRepository.findAverageRatingByFeedbackType(feedbackType);
    }

    @Override
    public boolean existsByCustomerAndMovie(Long customerId, Long movieId) {
        return feedbackRepository.findByCustomerIdAndMovieId(customerId, movieId).isPresent();
    }
}