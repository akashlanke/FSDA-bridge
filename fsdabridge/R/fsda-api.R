#' Start the FSDA engine
#'
#' Starts the shared Python/MATLAB engine used to call FSDA routines.
#'
#' @param ... Arguments forwarded to the underlying engine's start_engine().
#' @return An engine handle object.
#' @export
fsda_start <- function(...) {
  start_engine(...)
}

#' Call an FSDA routine
#'
#' @param handle Engine handle, as returned by fsda_start().
#' @param name Name of the FSDA function to call, e.g. "mahalFS".
#' @param ... Arguments passed to the routine.
#' @return The routine's result, marshalled into R types.
#' @export
fsda <- function(handle, name, ...) {
  fsda_call(handle, name, ...)
}

#' Stop the FSDA engine
#'
#' @param handle Engine handle, as returned by fsda_start().
#' @export
fsda_stop <- function(handle) {
  stop_engine(handle)
}
