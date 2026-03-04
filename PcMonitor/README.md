# PC Monitor

A modern JavaFX application for monitoring PC system resources in real-time.

## Features

- Real-time CPU usage monitoring
- Memory usage display
- System information overview
- Clean and modern UI

## Requirements

- Java 21 or higher
- Maven 3.6+

## Building

```bash
mvn clean compile
```

## Running

Using Maven:
```bash
mvn javafx:run
```

Or build and run JAR:
```bash
mvn clean package
java -jar target/pc-monitor-1.0.0.jar
```

## Project Structure

```
src/
├── main/
│   ├── java/
│   │   └── com/pcmonitor/
│   │       ├── PCMonitorApp.java      # Main application entry point
│   │       ├── ui/                    # UI components
│   │       └── model/                 # Data models
│   └── resources/                     # FXML, CSS, images
└── test/
    └── java/
```

## Development

This project uses:
- **JavaFX 21** for the graphical user interface
- **Maven** for dependency management and building
- **Java 21 modules** for code organization

