## Jesper Sev V. Murao

## 2024-1003180

## INF241-MWA

---

Laboratory 0: In this activity, I experienced installing and setting up Flutter and creating my first mobile application using Visual Studio Code. At first, I encountered some difficulties when creating the project, choosing the right settings, and running the emulator. I also realized that Flutter requires the proper SDK and system requirements to function correctly. To fix the issues, I used the VS Code terminal and commands such as flutter doctor to check for errors and flutter pub get to download the necessary packages. Once everything was properly set up, I edited the default application to display my name on the screen and successfully ran it. Overall, this activity gave me a better understanding of the basics of Flutter and helped me realize how important proper installation and setup are before starting any coding project.

---

## Lab Activity 1A: File Structuring | Design Pattern

### Discussion

In this activity, I learned how to organize my Flutter project by separating the screens, widgets, and constants into different files. At first, I encountered some problems when running the application because of errors in the widgets, but I was able to fix them by checking the terminal and updating the code. For the enhancements, I added my own profile picture using 1x1.jpg and an image in the second post using owl.jpg. I also learned how to make the post image dynamic by using hasImage and imagePath in newsfeed_card.dart, so the same widget can display posts with or without images. I also used reusable widgets for the Like, Comment, and Share buttons. Overall, this activity helped me understand how file structuring and reusable widgets make my Flutter application more organized and easier to manage.

---

## Lab Activity 2A

### Discussion

I learned how to create a notification screen and navigate between different screens. For my enhancements, I renamed my application to fakenews, changed the color scheme, added different profile pictures and captions, and improved the Like, Comment, and Share buttons. I also learned how to improve the design and functionality of my application while reusing my previous code.

## Lab Activity 3: Discussion

I reused PostCard in the newsfeed and profile screens, and CustomInformation in the notifications and About tab. I used GridView for the photos tab. One challenge was handling local and network images when the image path was empty or invalid. I reused an image-handling widget inside custom_info.dart that checks the source and displays a fallback icon if the image cannot load. I also used Flutter Material widgets consistently to avoid the MaterialLocalizations error.

## Lab Activity 4: Discussion

I learned that named routes use a specific route name defined in MaterialApp, while MaterialPageRoute allows me to directly open another screen. I also learned that a default constructor uses the class name, while a named constructor has an additional name that gives us another way to create an object. For passing values, I used constructor parameters to display the username, caption, image, and number of likes from the newsfeed to the detail screen. I also learned how setState() works by using it to increase the number of likes every time I press the like button without reopening the screen.
