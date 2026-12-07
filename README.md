# English Premier League Classification Statistic Visualizer

An interactive Shiny app that classifies English Premier League teams by how long they've been in the league over the last 10 seasons, then shows whether team statistics differ across those groups.


<img width="1470" height="790" alt="screenshot" src="https://github.com/user-attachments/assets/0e64b114-98c4-4853-bbc0-ada34cc66fae" />

## Overview
Over the last 10 seasons (2016/17 to 2025/26), many different teams have played in the Premier League, and some have been there the whole time while others bounced in and out. This app asks: **do team statistics vary depending on how long a team has been in the EPL?**

Teams are classified by the number of seasons they played in the EPL during that window:

**[🔗 Launch the app]((https://naveen-nar10.shinyapps.io/PremierLeagueStatistics/))**

| Classification | Seasons in the EPL |
|---|---|
| EPL Only | 10 |
| EPL Established | 7 to 9 |
| Yo-Yo Team | 4 to 6 |
| Barely EPL | 1 to 3 |

**Data:** https://football-data.co.uk/

## Key Takeaways
- **Time in the EPL is loosely tied to success.** EPL Only teams tended to dominate season statistics, while Barely EPL teams lagged behind in most categories.
- **Yo-Yo and EPL Established teams look very similar.** In almost every category, including both offensive and defensive stats, the gap between these two groups was very small or nonexistent.
- **Fouls committed were nearly even across all classifications.** I expected teams that struggle to stay in the league to foul more when defending, but the data didn't support that, which suggests similar levels of discipline across groups.
- **Yo-Yo teams had a slightly higher median shot conversion rate** than EPL Established teams, which surprised me.
- **Shots on target per shot taken was nearly constant across classifications.** EPL Only teams led in both individual statistics, but the relationship was very linear, meaning the proportion of shots on target stayed about the same for every group.

## Features
- **Choose up to two statistics:** goals scored, goals conceded, shots taken, shots on target, shots allowed, fouls committed, and corners won.
- **One statistic** is shown as a boxplot split by classification. **Two statistics** are shown as scatterplots, one panel per classification.
- **Ungrouped view:** a checkbox shows the overall distribution without splitting by classification.
- **Season filter:** view all 10 years together or focus on a single season.
- **Plot color options** for the graphs.
- **Summary tables** (min, quartiles, median, mean, max) for each selected statistic and season choice.

## Run it locally
1. Download or clone this repo.
2. Open the folder in RStudio.
3. Install the packages (first time only) and run the app in the console:

```r
install.packages(c("shiny", "ggplot2", "dplyr", "stringr"))
shiny::runApp()
```

Make sure `eplbt2.csv` is in the same folder as `app.R` and `EPLimg.png` is inside the `www` folder.

## Tools used
- R, Shiny
- ggplot2, dplyr, stringr
- Data: [football-data.co.uk](https://football-data.co.uk/)

## Author
Naveen Narayanaswami · www.linkedin.com/in/naveen-narayanaswami
