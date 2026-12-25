
package com.medicart.main;

import com.medicart.dao.*;
import com.medicart.util.DBConnection;
import java.util.*;

public class MainModule {

    private static final Scanner in = new Scanner(System.in);

    private static final Map<Integer, String> names = Map.of(
        1, "Customer",
        2, "Medicine",
        3, "Warehous",
        4, "Stock",
        5, "Prescription",
        6, "Order"
    );

    private static Object svc(int n) {
        return switch (n) {
            case 1 -> new CustomerService();
            case 2 -> new MedicineService();
            case 3 -> new WarehousService();
            case 4 -> new StockService();
            case 5 -> new PrescriptionService();
            case 6 -> new OrderService();
            default -> null;
        };
    }

    public static void main(String[] args) throws Exception {
        try {
            while (true) {
                System.out.println("\n=== MEDICART ONLINE PHARMACY ===");
                System.out.println("1 Customer  2 Medicine  3 Warehous");
                System.out.println("4 Stock  5 Prescription  6 Order");
                System.out.println("7 Reports  0 Exit");

                int n = num("Choose: ");

                if (n == 0) {
                    break;
                }

                if (n == 7) {
                    reports();
                    continue;
                }

                if (!names.containsKey(n)) {
                    System.out.println("Invalid option");
                    continue;
                }

                Object s = svc(n);

                System.out.println(
                    "1 Get by ID  2 Get all  3 Add  4 Update  5 Delete"
                );

                int op = num("Operation: ");

                try {
                    if (op == 1) {
                        Object result = s.getClass()
                            .getMethod("getById", int.class)
                            .invoke(s, num("ID: "));
                        System.out.println(result);

                    } else if (op == 2) {
                        System.out.println(
                            s.getClass().getMethod("getAll").invoke(s)
                        );

                    } else if (op == 5) {
                        System.out.println(
                            "Deleted: " + s.getClass()
                                .getMethod("delete", int.class)
                                .invoke(s, num("ID: "))
                        );

                    } else if (op == 3 || op == 4) {
                        Map<String, Object> d = read(n);

                        if (op == 3) {
                            System.out.println(
                                "New ID: " + s.getClass()
                                    .getMethod("add", Map.class)
                                    .invoke(s, d)
                            );
                        } else {
                            d.put(idKey(n), num("Existing ID: "));
                            System.out.println(
                                "Updated: " + s.getClass()
                                    .getMethod("update", Map.class)
                                    .invoke(s, d)
                            );
                        }

                    } else {
                        System.out.println("Invalid operation");
                    }

                } catch (Exception e) {
                    Throwable cause = e;

                    while (cause.getCause() != null) {
                        cause = cause.getCause();
                    }

                    System.out.println(
                        "Error: " + cause.getClass().getSimpleName()
                        + ": " + cause.getMessage()
                    );

                    cause.printStackTrace(System.out);
                }
            }

        } finally {
            DBConnection.close();
        }
    }

    private static int num(String msg) {
        while (true) {
            try {
                System.out.print(msg);
                return Integer.parseInt(in.nextLine());
            } catch (Exception e) {
                System.out.println("Enter a valid number.");
            }
        }
    }

    private static String idKey(int n) {
        return switch (n) {
            case 1 -> "CustomerID";
            case 2 -> "MedicineID";
            case 3 -> "WarehouseID";
            case 4 -> "StockID";
            case 5 -> "PrescriptionID";
            default -> "OrderID";
        };
    }

    private static Map<String, Object> read(int n) {
        Map<String, Object> d = new LinkedHashMap<>();

        switch (n) {
            case 1 -> {
                d.put("FirstName", str("First name: "));
                d.put("LastName", str("Last name: "));
                d.put("Email", str("Email: "));
                d.put("Address", str("Address: "));
            }

            case 2 -> {
                d.put("Name", str("Medicine name: "));
                d.put("RequiresPrescription",
                    Boolean.parseBoolean(
                        str("Requires prescription true/false: ")
                    ));
                d.put("Price", Double.parseDouble(str("Price: ")));
                d.put("ExpiryDate",
                    java.sql.Date.valueOf(
                        str("Expiry date YYYY-MM-DD: ")
                    ));
                d.put("WarehouseID", num("Warehouse ID: "));
            }

            case 3 -> {
                d.put("WarehouseName", str("Warehouse name: "));
                d.put("City", str("City: "));
            }

            case 4 -> {
                d.put("MedicineID", num("Medicine ID: "));
                d.put("WarehouseID", num("Warehouse ID: "));
                d.put("QuantityAvailable", num("Quantity: "));
            }

            case 5 -> {
                d.put("CustomerID", num("Customer ID: "));
                d.put("DocumentPath", str("Document path: "));
                d.put("VerifiedBy", null);
                d.put("VerifiedOn", null);
                d.put("Status", str("Status Pending/Approved/Rejected: "));
            }

            case 6 -> {
                d.put("CustomerID", num("Customer ID: "));
                d.put("OrderDate",
                    str("Order date YYYY-MM-DD HH:MM:SS: "));
                d.put("PrescriptionID", null);
                d.put("Status", str("Status: "));
                d.put("TotalAmount",
                    Double.parseDouble(str("Total amount: ")));
                d.put("WarehouseID", num("Warehouse ID: "));
            }
        }

        return d;
    }

    private static String str(String m) {
        System.out.print(m);
        return in.nextLine();
    }

    private static void reports() throws Exception {
        ReportGenerator r = new ReportGenerator();

        System.out.println(
            "1 Near expiry 2 Low stock 3 Pending prescriptions "
            + "4 Monthly revenue 5 Frequent customers"
        );

        int x = num("Report: ");

        switch (x) {
            case 1 ->
                System.out.println(
                    r.getMedicinesNearExpiry(num("Days: "))
                );
            case 2 ->
                System.out.println(
                    r.getLowStockMedicines(num("Threshold: "))
                );
            case 3 ->
                System.out.println(r.getPendingPrescriptions());
            case 4 ->
                System.out.println(r.getMonthlyRevenueByWarehouse());
            case 5 ->
                System.out.println(
                    r.getFrequentCustomers(num("Minimum orders: "))
                );
            default ->
                System.out.println("Invalid");
        }
    }
}
