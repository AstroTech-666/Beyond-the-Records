suppressPackageStartupMessages(library(shiny))
suppressPackageStartupMessages(library(data.table))
suppressPackageStartupMessages(library(rhandsontable))
suppressPackageStartupMessages(library(shinyjs))
suppressPackageStartupMessages(library(shinyBS))
suppressPackageStartupMessages(library(shinythemes))
suppressPackageStartupMessages(library(png))
suppressPackageStartupMessages(library(httr))
suppressPackageStartupMessages(library(purrr))




shinyServer(function(input, output, session) {
  
  library(tabulizer)
  
  
  runjs('//$("#text-row > div:nth-child(4) > div > div.input-group > input").remove();
        $("#nwediv > div:nth-child(3) > div > div > input").remove()
        //$("#text-row > div:nth-child(4) > div.form-group.shiny-input-container").remove()
        $("#text-row > div:nth-child(4) > div > label").remove()'
  )
  current <- reactiveValues(current=data.frame(V1="", V2="", V3="", V4="", V5=""))#NA)#current=
  
  
  source('drawScrape.R', local=TRUE)
  source('functions.R', local=TRUE)
  
  hide("done"); hide("cancel"); hide("plot"); hide("scrapeRow"); hide("fileDownload")# hide("hot")
  
  pdf <- reactiveValues(pdf_folder = NA,
                        pdfPath = NA,
                        i = "NA",
                        i2 = NA,
                        counter = 0)
  
  tables <- reactiveValues(df=NA)
  safe_GET <- safely(GET)
  assign_extension <- function(response){
    if(is.null(response$result)){
      print("no response")
      # response$result$status_code
      "no response"
    } else{
      if(response$result$status_code==200){
        con_type <- response$result$headers$`content-type`
        if(grepl("pdf", con_type)){
          ext <- "pdf"
        } else if(grepl("zip", con_type)){
          ext <- "zip"
        } else if(grepl("html", con_type)){
          ext <- "html"
        } else {
          ext <- "other"
        }
        ext
      } else {
        print("bad response")
        response$result$status_code
        # stop()
      }
    }
  }
  ################################################################################################
  
  

