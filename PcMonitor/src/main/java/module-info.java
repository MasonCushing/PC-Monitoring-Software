module com.pcmonitor {
    requires javafx.controls;
    requires javafx.fxml;
    requires javafx.graphics;
    requires java.management;
    requires java.base;

    exports com.pcmonitor;
    exports com.pcmonitor.ui;
    exports com.pcmonitor.model;
}
