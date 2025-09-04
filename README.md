# UpIdea 🚀

## App Description
UpIdea is a Flutter mobile app that lets users submit, track, and interact with startup ideas. Users can submit new ideas with a title, tagline, and description, view all ideas, upvote them, share them, and check the top ideas on a leaderboard. All data is stored locally using **SharedPreferences**, and **Provider** is used for state management.

---

## Tech Stack Used
- **Flutter** – Cross-platform mobile development  
- **Dart** – Programming language  
- **Provider** – State management  
- **SharedPreferences** – Local storage for ideas  

---

## Features Implemented
- Add a new startup idea with **title, tagline, and description**.  
- Prevent duplicate ideas (same title, case-insensitive).  
- View all submitted ideas in a scrollable list.  
- Tap on an idea to see full details.  
- Upvote ideas and track vote counts.  
- Share ideas and track share counts.  
- Sort ideas by **Votes, Rating, or Shares**.  
- Leaderboard showing **top ideas by votes**.  
- Persistent local storage with **SharedPreferences**.  

---

## Screenshots

### Main Screens
| Splash Screen | Home Screen | LeaderBoard |
|---------------|------------|-------------|
| ![Splash](assets/outputs/SplashScreen.png) | ![Home](assets/outputs/HomeScreen.png) | ![Leaderboard](assets/outputs/leaderBoard.png) |

### Other Screens
| Information Screen | Submission Screen | Share Screen |
|-------------------|-----------------|-------------|
| ![Info](assets/outputs/Info.png) | ![Submission](assets/outputs/SubmissionPage.png) | ![Share](assets/outputs/share.png) |


---

## How to Run Locally
1. Clone the repository:  
```bash
git clone https://github.com/amollokhande1234/startup-idea-evaluator.git
