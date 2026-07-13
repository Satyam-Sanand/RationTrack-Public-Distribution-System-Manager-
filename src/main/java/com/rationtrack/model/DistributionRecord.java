package com.rationtrack.model;

import java.sql.Timestamp;

public class DistributionRecord {

    private int    id;
    private int    beneficiaryId;
    private String beneficiaryName;
    private String rationCardNo;
    private String category;
    private int    commodityId;
    private String commodityName;
    private String monthYear;         // YYYY-MM
    private double quantityGiven;
    private boolean collected;
    private Timestamp collectedOn;
    private Timestamp distributionDate;
    private String remarks;

    public DistributionRecord() {}

    // ---- Getters & Setters ----

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getBeneficiaryId() { return beneficiaryId; }
    public void setBeneficiaryId(int beneficiaryId) { this.beneficiaryId = beneficiaryId; }

    public String getBeneficiaryName() { return beneficiaryName; }
    public void setBeneficiaryName(String beneficiaryName) { this.beneficiaryName = beneficiaryName; }

    public String getRationCardNo() { return rationCardNo; }
    public void setRationCardNo(String rationCardNo) { this.rationCardNo = rationCardNo; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public int getCommodityId() { return commodityId; }
    public void setCommodityId(int commodityId) { this.commodityId = commodityId; }

    public String getCommodityName() { return commodityName; }
    public void setCommodityName(String commodityName) { this.commodityName = commodityName; }

    public String getMonthYear() { return monthYear; }
    public void setMonthYear(String monthYear) { this.monthYear = monthYear; }

    public double getQuantityGiven() { return quantityGiven; }
    public void setQuantityGiven(double quantityGiven) { this.quantityGiven = quantityGiven; }

    public boolean isCollected() { return collected; }
    public void setCollected(boolean collected) { this.collected = collected; }

    public Timestamp getCollectedOn() { return collectedOn; }
    public void setCollectedOn(Timestamp collectedOn) { this.collectedOn = collectedOn; }

    public Timestamp getDistributionDate() { return distributionDate; }
    public void setDistributionDate(Timestamp distributionDate) { this.distributionDate = distributionDate; }

    public String getRemarks() { return remarks; }
    public void setRemarks(String remarks) { this.remarks = remarks; }
}
