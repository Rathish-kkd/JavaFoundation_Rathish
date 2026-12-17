//Duplicate Transaction

package com.hexaware;

import java.time.LocalDateTime;
import java.time.Duration;
import java.util.ArrayList;
import java.util.HashMap;

class BankTransaction {
    String id;
    String account;
    double amount;
    String merchant;
    LocalDateTime time;

    BankTransaction(String id, String account, double amount,
                    String merchant, String time) {
        this.id = id;
        this.account = account;
        this.amount = amount;
        this.merchant = merchant;
        this.time = LocalDateTime.parse(time);
    }
}

public class DuplicateDetection {

    public static void findDuplicates(BankTransaction arr[]) {

        HashMap<String, ArrayList<BankTransaction>> map = new HashMap<>();

        for (BankTransaction t : arr) {

            String key = t.account + "|" + t.amount + "|" + t.merchant;

            if (map.containsKey(key)) {

                ArrayList<BankTransaction> list = map.get(key);

                for (BankTransaction old : list) {

                    long seconds = Math.abs(
                        Duration.between(old.time, t.time).getSeconds()
                    );

                    if (seconds <= 60) {
                        System.out.println(
                            old.id + " and " + t.id +
                            " are duplicate transactions (" +
                            seconds + " seconds apart)"
                        );
                    }
                }

                list.add(t);

            } else {

                ArrayList<BankTransaction> list = new ArrayList<>();
                list.add(t);
                map.put(key, list);
            }
        }
    }

    public static void main(String[] args) {

        BankTransaction transactions[] = {

            new BankTransaction("TX201", "ACC101", 1500,
                "Amazon", "2026-12-16T10:00:00"),

            new BankTransaction("TX202", "ACC101", 1500,
                "Amazon", "2026-12-16T10:00:45"),

            new BankTransaction("TX203", "ACC102", 2000,
                "Flipkart", "2026-12-16T10:02:00"),

            new BankTransaction("TX204", "ACC101", 1500,
                "Amazon", "2026-12-16T10:05:00"),

            new BankTransaction("TX205", "ACC102", 2000,
                "Flipkart", "2026-12-16T10:02:30"),

            new BankTransaction("TX206", "ACC103", 500,
                "Amazon", "2026-12-16T10:04:00")
        };

        System.out.println("Duplicate Transactions:");

        findDuplicates(transactions);
    }
}




//Output
/*Duplicate Transactions:
TX201 and TX202 are duplicate transactions (45 seconds apart)
TX203 and TX205 are duplicate transactions (30 seconds apart)*/

