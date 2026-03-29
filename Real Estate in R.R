library(shiny)
library(ggplot2)

data <- data.frame(
  Month = as.Date(c('2023-01-01', '2023-02-01', '2023-03-01', '2023-04-01', 
                    '2023-05-01')),
  MedianPrice = c(300000, 310000, 320000, 315000, 330000),
  Inventory = c(1500, 1450, 1600, 1580, 1700),
  DOM = c(30, 28, 35, 32, 31),
  PricePerSqFt = c(200, 210, 220, 215, 230),
  SalesVolume = c(100, 120, 110, 115, 130)
)
# UI
ui <- fluidPage(
  titlePanel("Real Estate Market Trends Dashboard"),
  sidebarLayout(
    sidebarPanel(
      selectInput("metric", "Choose a metric:", 
                  choices = c("MedianPrice", "Inventory", "DOM", "PricePerSqFt", 
                              "SalesVolume"))
    ),
    mainPanel(
      plotOutput("trendPlot")
    )
  )
)
# Server
server <- function(input, output) {
  output$trendPlot <- renderPlot({
    ggplot(data, aes_string(x = "Month", y = input$metric)) +
      geom_line(color = 'blue') +
      geom_point(color = 'red') +
      labs(title = paste(input$metric, "Over Time"), x = "Month", y = input$metric) +
      theme_minimal()
  })
}

shinyApp(ui = ui, server = server)