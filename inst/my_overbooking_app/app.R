library(shiny)
library(tidyverse)

ui <- fluidPage(
  titlePanel("Overbooking Problem: Project 1"),

  sidebarLayout(
    sidebarPanel(
      sliderInput("n", "Possible values of maximum n:", value = 246, min = 1, max = 400),
      sliderInput("N", "Possible values of N:", value = 166, min = 1, max = 400),
      sliderInput("g", "Possible values of gamma:", value = 0.92, min = 0, max = 1),
      sliderInput("p", "Possible values of p:", value = 0.85, min = 0, max = 1)
    ),

    mainPanel(
      h4(textOutput("nd_text")),
      plotOutput("objective_plot")
    )
  )
)

server <- function(input, output, session) {
  nd_value <- reactive({
    npos <- input$N:input$n # possible `n` values
    req(length(npos) > 0) # ensure that n > N
    pvals <- pbinom(input$N, npos, input$p) - 1 + input$g # possible `v` values
    yabs <- abs(pvals) # absolute values of pvals
    npos[which.min(yabs)] # determine optimal `n` value
  })

  output$nd_text <- renderText({
    paste("Optimal Tickets to Sell (nd):", nd_value())
  })

  output$objective_plot <- renderPlot({
    npos2 <- input$N:input$n # possible `n` values
    req(length(npos2))
    pvals2 <- pbinom(input$N, npos2, input$p) - 1 + input$g # possible `v` values
    df <- data.frame(nvals = npos2, probs = pvals2)
    ggplot(df, aes(x = nvals, y = probs)) +
      geom_line(linetype = "dotdash") +
      geom_vline(xintercept = nd_value(), color = "red") +
      geom_hline(yintercept = 0, color = "red") +
      labs(
        title = paste("Objective Vs n to find optimal tickets sold"),
        y = "Objective",
        x = "n"
      )
  })
}

shinyApp(ui, server)
