
#' my_overbooking_app
#'
#' @returns A shiny App with the overbooking function and its graph
#' @export
#'
#' @examples
#' \dontrun{ my_overbooking_app()}
my_overbooking_app <- function() {
  shiny::runApp(
    system.file("my_overbooking_app",
                package = "myOverbookingApp"),
    launch.browser = TRUE
  )
}
