    # ==========================
    # File: hangman_functions.R
    # ==========================
    #
    # This file contains the functions needed to run the
    # Hangman game. Your task is to fill in the missing
    # code sections marked with "TODO".
    #
    # =====================================================
    
    # Draws the hangman figure based on the number of
    # incorrect guesses.
    #
    # input wrong_count:  integer representing the number of
    #                     wrong guesses
    #
    draw_hangman <- function(wrong_count) {
      # Always draw the gallows first
      #
      # HINT: use the lines() function for horizontal and
      # vertical lines. To test you can first open an empty plot
      # before running draw_hangman(...):
      #       plot.new()
      #       plot.window(xlim = c(0, 10), ylim = c(0, 10))
      

      # TODO:
      # - Draw the main vertical pole
      # - the top horizontal beam
      # - the small support beam
      # - and the rope.
      lines(c(2,2), c(1,10))   # main vertical pole
      lines(c(2,7), c(10,10))   # top horizontal beam
      lines(c(2,3), c(9.5,10))   # small support beam
      lines(c(7,7), c(10,9.5))   # rope
      
      
      # Next, conditionally draw parts of the hangman based on
      # the value of `wrong_count`
      
      # TODO: Draw the Head if one or more incorrect guesses
      # symbols() helps drawing a circle
      if (wrong_count >= 1) {
        symbols(7,9, circles = 0.5, inches = FALSE, add = TRUE)
      }

        # TODO: Draw the Body if two or more incorrect guesses
        if (wrong_count >= 2) {
          lines(c(7,7), c(8.5,7),lwd=2)
        }
        
        
        # TODO: Draw the Left Arm
        if (wrong_count >= 3) {
          lines(c(7,6), c(8,7.5), lwd=2)
        }

        
        # TODO: Draw the Right Arm
        if (wrong_count >= 4) {
          lines(c(7,8), c(8,7.5), lwd=2)
        }

        # TODO: Draw the Left Leg
        if (wrong_count >= 5) {
          lines(c(7,6.5), c(7,6), lwd=2)
        }
        
        # TODO: Draw the Right Leg
        if (wrong_count >= 6) {
          lines(c(7,7.5), c(7,6), lwd=2)
        }
      }

    # =====================================================
    
# Main function to run the Hangman game.
#
play_hangman <- function(){
  # --- 1. SETUP ---
  # TODO: Create a vector of words. Make them all uppercase.
  # HINT: toupper()
  words <- toupper(c("ELEPHANT","RACCOON","RHINOCEROS","GIRAFFE","TIGER","KANGAROO"))
  # ...
  
  # TODO: Randomly sample one word from the list.
  secret_word <- sample(words, 1)
  # ...
  
  # TODO: Split the word into a vector of individual letters.
  # HINT: use strsplit()
  letters_in_word <- strsplit(secret_word,"")[[1]]
  # ....
  
  # TODO: Define a vector to show the player's progress
  # (e.g., c("_", "_", "A", "_")). Initially it only consists
  # of dashes.
  # guessed <- ....
  guessed <- rep("_", length(letters_in_word))
  
  # TODO: Define a vector to store the letters
  # the user has guessed incorrectly. Initially it is empty
  # wrong_guesses <- ...
  wrong_guesses <- c()
  
  # The maximum number of allowed wrong guesses
  max_wrong <- 6
  # Initialize the game state
  game_over <- FALSE
  
  
  # --- 2. GAME LOOP ---
  # This loop continues as long as the game is not over
  # (win or loss).
  while (!game_over){
    # --- 2a. DISPLAY ---
    # Setup a new plot for drawing
    plot(0,0, type="n", xlim=c(0,12), ylim=c(0,12), xlab="", ylab="", axes=FALSE)
    
    # TODO: Call your draw_hangman function with the
    # current number of wrong guesses
    # draw_hangman(...)
    draw_hangman(length(wrong_guesses))
    # TODO: Display the word-in-progress to the player
    # HINT: Use
    # text(5, 9, paste(guessed, collapse = "  "), cex = 2)
    # where guessed is the player's current progress
    # (e.g., c("_", "_", "A", "_"))
    text(6,5, paste(guessed, collapse = "  "), cex = 2)
    text(6,4, paste("Wrong guesses:", paste(wrong_guesses, collapse = " ")), cex = 1)
    
    
    # --- 2b. CHECK FOR WIN/LOSS ---
    # TODO: Check for a win. If the player won,
    # print a success and set `game_over` to TRUE.
  if(all(guessed != "_")){
        cat("\nCongratulations! You guessed the word:", secret_word,"\n")
        text(6,11, "YOU WIN!", cex=3, col="green")
        game_over <- TRUE
        next
    }
    
    # TODO: Check for a loss. If the player lost,
    # print a failure message, reveal the word, and
    # set `game_over` to TRUE.
      if(length(wrong_guesses) >= max_wrong){
        cat("\nGame over! The word was:", secret_word,"\n")
        text(6,11, "GAME OVER", cex=3, col="red")
        game_over <- TRUE
        next
    }
    
    # --- 2c. USER INPUT ---
    # Only ask for input if the game is still ongoing.
    if (!game_over) {
      # TODO: Ask the user to enter a letter and
      # HINT: use readline() and toupper()
      # guess <- ....
      guess <- toupper(readline(prompt = "Enter a letter or the full word: "))
      # Catch invalid input
      # a) not a single letter
      if(nchar(guess) > 1){
        if(guess == secret_word){
          guessed <- letters_in_word  # reveal the word
          cat("Correct! You guessed the whole word!\n")
        } else {
          wrong_guesses <- c(wrong_guesses, "WORD")
          cat("Wrong! That's not the word.\n")
        }
        next
      }
  
      # b) not a letter
      if (!grepl("[A-Z]", guess)) {
        cat("Please enter a letter not a number!\n")
        next
      } 
    
      # c) exclude already guessed letter
      if (guess %in% c(guessed, wrong_guesses)) {
        cat("Already guessed!\n")
        next
      }
      
      # --- 2d. PROCESS USER INPUT ---
      # TODO: Check if the guessed letter is in the secret 
      # word.
      # - If the letter is correct:  Find all positions of
      # the letter in the word and update `guessed`.
      # - If the letter is incorrect: Add the letter to
      # `wrong_guesses`
      if (guess %in% letters_in_word) {
        for (i in seq_along(letters_in_word)) {
          if (letters_in_word[i] == guess) {
            guessed[i] <- guess
          }
        }
        cat("Correct!\n")
      } else {
        wrong_guesses <- c(wrong_guesses, guess)
        cat("Wrong!\n")
      }

      
    }# End of if(!game_over)
    
  }# End of while-loop
  
}# End of function




