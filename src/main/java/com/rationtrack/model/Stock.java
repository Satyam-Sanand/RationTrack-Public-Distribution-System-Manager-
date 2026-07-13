package com.rationtrack.model;

import java.sql.Timestamp;

public class Stock {

    private int id;
    private String commodityName;
    private String unit;
    private double quantityKg;
    private double thresholdKg;
    private Timestamp lastUpdated;

    public Stock() {}

    public Stock(String commodityName, String unit, double quantityKg, double thresholdKg) {
        this.commodityName = commodityName;
        this.unit          = unit;
        this.quantityKg    = quantityKg;
        this.thresholdKg   = thresholdKg;
    }

    public boolean isLowStock() {
        return quantityKg <= thresholdKg;
    }

    // ---- Getters & Setters ----

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCommodityName() { return commodityName; }
    public void setCommodityName(String commodityName) { this.commodityName = commodityName; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public double getQuantityKg() { return quantityKg; }
    public void setQuantityKg(double quantityKg) { this.quantityKg = quantityKg; }

    public double getThresholdKg() { return thresholdKg; }
    public void setThresholdKg(double thresholdKg) { this.thresholdKg = thresholdKg; }

    public Timestamp getLastUpdated() { return lastUpdated; }
    public void setLastUpdated(Timestamp lastUpdated) { this.lastUpdated = lastUpdated; }
}
