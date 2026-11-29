# Heart Rate and Weather While Doing Archaeology

##Purpose
This project is to analyse my heart rate data while doing archaeology in Southern Italy during July 2025 and June 2026, finding the minimum, median and maximum bpm for the whole month, each week during the workweek, and on every wednesday of each week during the work week.
The project also analyses the temperature at the archaeological sites during the time periods, similarly find the minimum, median and maximum temperatures in the same month, weeks and wednesdays format of the heart rate data.
It then determines the correlation of the heart rate and temperature on the wednesdays of each week. 

### How to run the code
Clone the repository 

Open the BPMAnalysis.R file.
Select everything, and hit run. Conversely, select every grouping of code separately in linear, 
  descending order and hit run for every code block consecutively
You should see multiple graphs (or one graph at a time) appearing. These are graphs of my heart rate during the times I did archaeology.
  They get progressively more specific, from the entire month, to weekly during work hours, to one Wednesday per week during work hours (Wednesdays were chosen as they are the middle of the week)
  In the terminal, minimum, maximum and median bpm will appear for these time periods.
  
Open the WeatherAnalysis.py file.
Select everything, and hit run. Conversely, select every grouping of code separately in linear, 
  descending order and hit run for every code block consecutively
You should see multiple graphs (or one graph at a time) appearing. These are graphs of the temperature at Torre Mordillo, Italy when I did archaeology.
  They get progressively more specific, from the entire month, to weekly during work hours, to one Wednesday per week during work hours (Wednesdays were chosen as they are the middle of the week)
  In the terminal, minimum, maximum and median temperature will appear for these time periods.
  
Open the CombinedDataSetAnalysis.R file.
Select everything, and hit run. Conversely, select every grouping of code separately in linear, 
  descending order and hit run for every code block consecutively
A matrix of the correlation between the min bpm, median bpm, max bpm and median weather will appear. 
A graph showing the correlation between the min bpm, median bpm, max bpm and median weather will appear.

Note: Running the CombinedDataSetAnalysis.R file will not work until you run the entirety of both BPMAnalysis.R and WeatherAnalysis.R files.
### Data Sources

The first data source is my personal health data from the Google Health App, and the other is weather information at Torre Mordillo from Open Meteo.
For more information, consult the DataAudit.Rmd file. 

###Ethics statement
The health data used in this project is my own. There are no ethical considerations as the data is my own.

The weather data comes from Open Meteo, an easily accessed weather API that is free for non-commercial use. I am not using any data for monetary or commercial purposes.
