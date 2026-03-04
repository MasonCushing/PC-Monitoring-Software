package com.pcmonitor;

import javafx.application.Application;
import javafx.scene.Scene;
import javafx.scene.control.Label;
import javafx.scene.layout.BorderPane;
import javafx.stage.Stage;

public class PCMonitorApp extends Application {

    @Override
    public void start(Stage primaryStage) {
        try {
            // Create root layout
            BorderPane root = new BorderPane();
            
            // Add placeholder label
            Label welcomeLabel = new Label("PC Monitor - System Resources");
            welcomeLabel.setStyle("-fx-font-size: 18px; -fx-padding: 20px;");
            root.setCenter(welcomeLabel);
            
            // Create scene
            Scene scene = new Scene(root, 800, 600);
            
            // Set up stage
            primaryStage.setTitle("PC Monitor");
            primaryStage.setScene(scene);
            primaryStage.show();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void main(String[] args) {
        launch(args);
    }
}
