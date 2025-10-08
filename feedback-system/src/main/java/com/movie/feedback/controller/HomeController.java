package com.movie.feedback.controller;

import com.movie.feedback.model.Feedback;
import com.movie.feedback.model.Movie;
import com.movie.feedback.service.FeedbackService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;

@Controller
public class HomeController {

    @Autowired
    private FeedbackService feedbackService;

    @GetMapping("/")
    public String home(@RequestParam(required = false) String success, Model model) {
        model.addAttribute("movies", getDummyMovies());
        if (success != null) {
            model.addAttribute("success", success);
        }
        return "home";
    }

    @GetMapping("/movie/{movieId}/comments")
    public String viewMovieComments(@PathVariable Long movieId, Model model) {
        Movie movie = getDummyMovies().stream()
                .filter(m -> m.getId().equals(movieId))
                .findFirst()
                .orElse(null);

        if (movie == null) {
            return "redirect:/?error=Movie not found";
        }

        List<Feedback> feedbacks = feedbackService.getFeedbackByMovieId(movieId);

        model.addAttribute("movie", movie);
        model.addAttribute("feedbacks", feedbacks);

        return "movieComments";
    }

    private List<Movie> getDummyMovies() {
        List<Movie> movies = new ArrayList<>();

        movies.add(new Movie(1L, "The Shawshank Redemption",
                "Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.",
                "Drama", 142, 4.9, 12.99,
                "https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500"));

        movies.add(new Movie(2L, "The Dark Knight",
                "When the menace known as the Joker wreaks havoc on Gotham, Batman must accept one of the greatest tests to fight injustice.",
                "Action, Crime, Drama", 152, 4.8, 14.99,
                "https://images.unsplash.com/photo-1509347528160-9a9e33742cdb?w=500"));

        movies.add(new Movie(3L, "Inception",
                "A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea.",
                "Action, Sci-Fi, Thriller", 148, 4.7, 13.99,
                "https://images.unsplash.com/photo-1440404653325-ab127d49abc1?w=500"));

        movies.add(new Movie(4L, "Pulp Fiction",
                "The lives of two mob hitmen, a boxer, a gangster and his wife intertwine in four tales of violence and redemption.",
                "Crime, Drama", 154, 4.6, 11.99,
                "https://images.unsplash.com/photo-1478720568477-152d9b164e26?w=500"));

        movies.add(new Movie(5L, "Forrest Gump",
                "The presidencies of Kennedy and Johnson unfold through the perspective of an Alabama man with an IQ of 75.",
                "Drama, Romance", 142, 4.8, 10.99,
                "https://images.unsplash.com/photo-1485846234645-a62644f84728?w=500"));

        movies.add(new Movie(6L, "The Matrix",
                "A computer hacker learns about the true nature of reality and his role in the war against its controllers.",
                "Action, Sci-Fi", 136, 4.7, 12.99,
                "https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=500"));

        movies.add(new Movie(7L, "Interstellar",
                "A team of explorers travel through a wormhole in space to ensure humanity's survival.",
                "Adventure, Drama, Sci-Fi", 169, 4.6, 15.99,
                "https://images.unsplash.com/photo-1419242902214-272b3f66ee7a?w=500"));

        movies.add(new Movie(8L, "The Godfather",
                "The aging patriarch of an organized crime dynasty transfers control to his reluctant son.",
                "Crime, Drama", 175, 4.9, 11.99,
                "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500"));

        return movies;
    }
}