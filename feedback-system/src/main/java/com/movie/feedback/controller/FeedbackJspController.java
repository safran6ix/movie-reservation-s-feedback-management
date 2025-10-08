package com.movie.feedback.controller;

import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.movie.feedback.model.Feedback;
import com.movie.feedback.service.FeedbackService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/feedback")
public class FeedbackJspController {

    @Autowired
    private FeedbackService feedbackService;

    @GetMapping("/add")
    public String showAddForm(@RequestParam(required = false) Long movieId, Model model) {
        Feedback feedback = new Feedback();
        if (movieId != null) {
            feedback.setMovieId(movieId);
        }
        model.addAttribute("feedback", feedback);
        return "feedbackAdd";
    }

    @PostMapping("/save")
    public String saveFeedback(@Valid @ModelAttribute Feedback feedback,
                               BindingResult result,
                               RedirectAttributes redirectAttributes,
                               Model model) {
        if (result.hasErrors()) {
            model.addAttribute("error", "Please fix the validation errors and try again.");
            return "feedbackAdd";
        }

        try {
            feedbackService.createFeedback(feedback);
            redirectAttributes.addAttribute("success", "Thank you! Your feedback has been submitted successfully.");
            return "redirect:/";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("feedback", feedback);
            return "feedbackAdd";
        } catch (Exception e) {
            model.addAttribute("error", "Error saving feedback: " + e.getMessage());
            model.addAttribute("feedback", feedback);
            return "feedbackAdd";
        }
    }
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        try {
            Feedback feedback = feedbackService.getFeedbackById(id)
                    .orElseThrow(() -> new RuntimeException("Feedback not found"));
            model.addAttribute("feedback", feedback);
            return "feedbackEdit";
        } catch (RuntimeException e) {
            redirectAttributes.addAttribute("error", "Feedback not found");
            return "redirect:/";
        }
    }

    @PostMapping("/update/{id}")
    public String updateFeedback(@PathVariable Long id,
                                 @Valid @ModelAttribute Feedback feedback,
                                 BindingResult result,
                                 RedirectAttributes redirectAttributes,
                                 Model model) {
        if (result.hasErrors()) {
            model.addAttribute("error", "Please fix the validation errors and try again.");
            model.addAttribute("feedback", feedback);
            return "feedbackEdit";
        }

        try {
            feedbackService.updateFeedback(id, feedback);
            redirectAttributes.addAttribute("success", "Feedback updated successfully!");
            return "redirect:/movie/" + feedback.getMovieId() + "/comments";
        } catch (Exception e) {
            model.addAttribute("error", "Error updating feedback: " + e.getMessage());
            model.addAttribute("feedback", feedback);
            return "feedbackEdit";
        }
    }

    @PostMapping("/delete/{id}")
    public String deleteFeedback(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            Feedback feedback = feedbackService.getFeedbackById(id)
                    .orElseThrow(() -> new RuntimeException("Feedback not found"));
            Long movieId = feedback.getMovieId();

            feedbackService.deleteFeedback(id);
            redirectAttributes.addAttribute("success", "Feedback deleted successfully!");
            return "redirect:/movie/" + movieId + "/comments";
        } catch (Exception e) {
            redirectAttributes.addAttribute("error", "Error deleting feedback: " + e.getMessage());
            return "redirect:/";
        }
    }
}