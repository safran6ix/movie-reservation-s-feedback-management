package com.movie.feedback.controller;

import com.movie.feedback.FeedbackType;
import com.movie.feedback.model.Feedback;
import com.movie.feedback.service.FeedbackService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/feedback")
@CrossOrigin(origins = "*")
public class FeedbackController {

    @Autowired
    private FeedbackService feedbackService;

    // GET all feedback
    @GetMapping
    public ResponseEntity<List<Feedback>> getAllFeedback() {
        List<Feedback> feedbackList = feedbackService.getAllFeedback();
        return ResponseEntity.ok(feedbackList);
    }

    // GET feedback by ID
    @GetMapping("/{id}")
    public ResponseEntity<Feedback> getFeedbackById(@PathVariable Long id) {
        Optional<Feedback> feedback = feedbackService.getFeedbackById(id);
        return feedback.map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    // GET feedback by customer ID
    @GetMapping("/customer/{customerId}")
    public ResponseEntity<List<Feedback>> getFeedbackByCustomerId(@PathVariable Long customerId) {
        List<Feedback> feedbackList = feedbackService.getFeedbackByCustomerId(customerId);
        return ResponseEntity.ok(feedbackList);
    }

    // GET feedback by movie ID
    @GetMapping("/movie/{movieId}")
    public ResponseEntity<List<Feedback>> getFeedbackByMovieId(@PathVariable Long movieId) {
        List<Feedback> feedbackList = feedbackService.getFeedbackByMovieId(movieId);
        return ResponseEntity.ok(feedbackList);
    }

    // GET feedback by type
    @GetMapping("/type/{feedbackType}")
    public ResponseEntity<List<Feedback>> getFeedbackByType(@PathVariable("feedbackType") FeedbackType type) {
        List<Feedback> feedbackList = feedbackService.getFeedbackByType(type);
        return ResponseEntity.ok(feedbackList);
    }

    // POST create new feedback
    @PostMapping
    public ResponseEntity<?> createFeedback(@Valid @RequestBody Feedback feedback) {
        try {
            Feedback createdFeedback = feedbackService.createFeedback(feedback);
            return ResponseEntity.status(HttpStatus.CREATED).body(createdFeedback);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Error creating feedback: " + e.getMessage());
        }
    }

    // PUT update feedback
    @PutMapping("/{id}")
    public ResponseEntity<?> updateFeedback(@PathVariable Long id, @Valid @RequestBody Feedback feedbackDetails) {
        try {
            Feedback updatedFeedback = feedbackService.updateFeedback(id, feedbackDetails);
            return ResponseEntity.ok(updatedFeedback);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Error updating feedback: " + e.getMessage());
        }
    }

    // DELETE feedback
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteFeedback(@PathVariable Long id) {
        try {
            feedbackService.deleteFeedback(id);
            return ResponseEntity.ok().body("Feedback deleted successfully");
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Error deleting feedback: " + e.getMessage());
        }
    }

    // GET average rating for movie
    @GetMapping("/movie/{movieId}/average-rating")
    public ResponseEntity<Double> getAverageRatingForMovie(@PathVariable Long movieId) {
        Double averageRating = feedbackService.getAverageRatingForMovie(movieId);
        return ResponseEntity.ok(averageRating != null ? averageRating : 0.0);
    }

    // GET average rating by feedback type
    @GetMapping("/type/{feedbackType}/average-rating")
    public ResponseEntity<Double> getAverageRatingForType(@PathVariable FeedbackType feedbackType) {
        Double averageRating = feedbackService.getAverageRatingForFeedbackType(feedbackType);
        return ResponseEntity.ok(averageRating != null ? averageRating : 0.0);
    }
}