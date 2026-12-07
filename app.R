#
# SDS 313 Shiny App Example - Widgets
#

library(shiny)
library(ggplot2)
library(dplyr)
library(stringr)

eplbt = read.csv('eplbt2.csv')
eplbt$status = factor(eplbt$status, levels = c('barely_epl', 'yo_yo_team', 'epl_established', 'epl_only'))
# Define user interface
ui <- fluidPage(

    # App title
    titlePanel('English Premier League Classification Statistic Visualizer'),

    # Sidebar and main panels 
    sidebarLayout(
        sidebarPanel(
            #option to show mean
            img(src = 'EPLimg.png', width = '100%'),
            helpText('English Premier League Trophy'),
            br(),
            selectizeInput("selectvar", label = h3("START HERE: Choose variable(s)"), 
                        choices=list("Goals Scored"= 'Goals_Scored', "Goals Conceded"= 'Goals_Conceded', 'Shots Taken' = 'Shots_Taken', 'Shots Taken on Target' = 'Shots_On_Target_Taken', "Shots Allowed" = 'Shots_Allowed', "Fouls Committed" = 'Fouls_Committed', "Corners Won" = 'Corners_Won'), 
                        multiple = TRUE,
                        options = list(maxItems = 2),
                        selected = 'Goals_Scored'),
            helpText('Choose up to two statistics to see graphed across the last 10 years. If you choose two variables, the first will be graphed on the x-axis and the second on the y axis. Hit delete to remove a selection'),
            checkboxInput('univariate', label = 'Step 2: ungrouped statistic distribution (not split by classification)', value = FALSE),
            helpText('Click this box to see total statistic(s) distribution without being split by classification'),
                        selectInput('year', label = 'Step 3: Choose a specific year to visualize',
                          choices = c('All Years' = 'all', '2016/2017' = 2017, '2017/18' = 2018, '2018/19' = 2019, '2019/20' = 2020, '2020/21' = 2021, '2021/22' = 2022, '2022/23' = 2023, '2023/24' = 2024, '2024/25' = 2025, '2025/26' = 2026),
                          selected = 'all'),
            helpText('Use this input to see a specific year\'s distribution'),
            selectInput('color', label = 'Step 4: Graph Color',
                        choices = c('green', 'purple', 'steelblue', 'orange', 'pink', 'yellow', 'cyan'),
                        selected = 'steelblue'),
            helpText('Choose colors for the plot'),

    hr(),
    
    #Select Box input
    hr()),
    
    #Main panel
        mainPanel(
          p('Welcome to the Premier League Classification Statistic Visualizer. In this app, you can view the distribution of certain statistics across different Premier League Classifications. Over the last 10 years, many different teams have played in the EPL. I have classified teams who have been in the EPL for all 10 years as EPL Only; teams for 7-9 years as EPL Established; 4-6 years as Yo-Yo Teams; and 1-3 years as Barely EPL. In this app, you can see how statistics vary across classification. You can also see the distribution of these statistics ungrouped by classification to see generally what the stat looks like. Finally, you can also focus on specific years and see distributions for that year.'),
          plotOutput('plotchoice1'),
            textOutput('helptext3'),
            tableOutput('descriptivestats1'),
            textOutput('helptext1'),
            tableOutput('descriptivestats2'),
            textOutput('helptext2'),
            br(),
            br(),
            textOutput('workcited'),
            br(),
            textOutput('citation')
  
        )
        
    )
)
# Define server function (blank for now)
server <- function(input, output) {
    
    #Access the values of the widget (as a vector)
    # with input$radio
    
    output$plotchoice1 <- renderPlot({
      if (input$year == 'all') {
        if (length(input$selectvar) == 1){
          if (input$univariate == FALSE){
            ggplot(eplbt) + geom_boxplot(aes(x = status, y = .data[[input$selectvar]]), fill = input$color) + labs(title = paste('Distribution of', input$selectvar, 'across classification'), x = 'Classification', y = input$selectvar)
          }
          else if (input$univariate == TRUE){
            ggplot(eplbt) + geom_boxplot(aes(x = .data[[input$selectvar]]), fill = input$color) + labs(title = paste('Distribution of Total', input$selectvar), x = input$selectvar)
          }
        }
      else if (length(input$selectvar) > 1){
        if (input$univariate == FALSE){
          ggplot(eplbt)+geom_point(aes(x = .data[[input$selectvar[1]]], y = .data[[input$selectvar[2]]]), col = input$color) + facet_wrap(~status) + labs(title = paste('Distribution of', input$selectvar[1], 'vs.', input$selectvar[2], 'across classification'), x = input$selectvar[1], y = input$selectvar[2])
        }
        else if (input$univariate == TRUE){
          ggplot(eplbt) + geom_point(aes(x = .data[[input$selectvar[1]]], y = .data[[input$selectvar[2]]]), col = input$color) + labs(title = paste('Distribution of total', input$selectvar[1], 'vs.', input$selectvar[2]), x = input$selectvar[1], y = input$selectvar[2])
        }
      }
      }
      else{
        sub = filter(eplbt, season == input$year)
        if (length(input$selectvar) == 1){
          if (input$univariate == FALSE){
            ggplot(sub) + geom_boxplot(aes(x = status, y = .data[[input$selectvar]]), fill = input$color) + labs(title = paste('Distribution of', input$selectvar, 'across classification for season ending in', input$year), x = 'Classification', y = input$selectvar)
          }
          else if (input$univariate == TRUE){
            ggplot(sub) + geom_boxplot(aes(x = .data[[input$selectvar]]), fill = input$color) + labs(title = paste('Distribution of Total', input$selectvar, ' for season ending in', input$year), x = input$selectvar)
          }
        }
        else if (length(input$selectvar) > 1){
          if (input$univariate == FALSE){
            ggplot(sub)+geom_point(aes(x = .data[[input$selectvar[1]]], y = .data[[input$selectvar[2]]]), col = input$color) + facet_wrap(~status) + labs(title = str_wrap(paste('Distribution of', input$selectvar[1], 'vs.', input$selectvar[2], 'across classification for season ending in', input$year)), x = input$selectvar[1], y = input$selectvar[2])
          }
          else if (input$univariate == TRUE){
            ggplot(sub) + geom_point(aes(x = .data[[input$selectvar[1]]], y = .data[[input$selectvar[2]]]), col = input$color) + labs(title = str_wrap(paste('Distribution of total', input$selectvar[1], 'vs.', input$selectvar[2], 'for season ending in', input$year)), x = input$selectvar[1], y = input$selectvar[2])
          } 
        }
        }
    })
    output$helptext3 = renderText({
      if (length(input$selectvar) == 1){
        paste('The boxplot(s) highlights the distribution of the chosen variable for the chosen years. A boxplot highlights outliers with dots, and uses a box to show the IQR.')
      }
      else if (length(input$selectvar) == 2){
        paste('The scatterplot(s) highlights the relationship between the two chosen variables for the chosen years. A scatterplot highlights each individual data point through one dot.')
      }
    })
    output$descriptivestats1 = renderTable({
      req(input$selectvar)
      if (input$year == 'all'){
        data.frame(as.list(summary(eplbt[[input$selectvar[1]]])), check.names = FALSE)
      }
      else{
        sub1 = filter(eplbt, season == input$year)
        data.frame(as.list(summary(sub1[[input$selectvar[1]]])), check.names = FALSE)
      }
    })
    output$helptext1 = renderText({
      if (length(input$selectvar) >= 1){
        paste0('Descriptive statistical table for ', input$selectvar[1],'. The table highlights the minimum value, first quartile value, median, mean, third quartile value, and the maximum value for the selected year(s).')
      }
    })
    output$descriptivestats2 = renderTable({
      if (length(input$selectvar) > 1){
        if (input$year == 'all'){
          data.frame(as.list(summary(eplbt[[input$selectvar[2]]])), check.names = FALSE)
        }
        else{
          sub1 = filter(eplbt, season == input$year)
          data.frame(as.list(summary(sub1[[input$selectvar[2]]])), check.names = FALSE)
        }
      }
    })
    output$helptext2 = renderText({
      if (length(input$selectvar) > 1){
      paste0('Descriptive statistical table for ', input$selectvar[2], '. The table highlights the minimum value, first quartile value, median, mean, third quartile value, and the maximum value for the selected year(s).')
      }
    })
    output$workcited = renderText({
      paste('Works Cited')
    })
    output$citation = renderText({
      paste('Onefootball. "The Premier League trophy is in red ribbons for the first time in five years [red circle emoji] [medal emoji]." Facebook, 25 May 2025, https://www.facebook.com/OneFootball/posts/the-premier-league-trophy-is-in-red-ribbons-for-the-first-time-in-five-years/1265929694897367/.')
    })
}

# Run the app
shinyApp(ui = ui, server = server)

