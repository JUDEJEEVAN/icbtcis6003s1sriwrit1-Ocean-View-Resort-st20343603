package com.oceanview.resort.strategy;

import com.oceanview.resort.model.Bill;
import com.oceanview.resort.model.Reservation;

public interface BillingStrategy {
    Bill calculate(Reservation reservation);
}
