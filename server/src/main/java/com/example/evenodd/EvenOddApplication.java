package com.example.evenodd;

import org.springframework.boot.*;
import org.springframework.boot.autoconfigure.*;
import org.springframework.web.bind.annotation.*;

@SpringBootApplication
@RestController
@CrossOrigin(origins = "*")
public class EvenOddApplication {

    public static void main(String[] args) {
        SpringApplication.run(EvenOddApplication.class, args);
    }

    @GetMapping("/check/{num}")
    public String checkEvenOdd(@PathVariable int num) {
        if (num % 2 == 0)
            return num + " is Even";
        else
            return num + " is Odd";
    }
}
