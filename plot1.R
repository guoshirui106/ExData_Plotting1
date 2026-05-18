if (!file.exists("household_power_consumption.txt")) {
  url <- "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip"
  download.file(url, destfile = "household_power_consumption.zip")
  unzip("household_power_consumption.zip")
}
data <- read.table("household_power_consumption.txt",header=T,sep=";",na.strings="?",stringsAsFactors=F)
data$Date <- as.Date(data$Date,format="%d/%m/%Y")
df <- subset(data,Date=="2007-02-01"|Date=="2007-02-02")
png("plot1.png",width=480,height=480)
hist(df$Global_active_power,col="red",main="Global Active Power",xlab="Global Active Power (kilowatts)")
dev.off()