using System;

namespace HealthcareSystem;

class Program
{
    static void Main()
    {
        var app = new HealthSystemApp();

        // Step 1: Seed with sample patients and prescriptions
        app.SeedData();

        // Step 2: Build the prescription dictionary map
        app.BuildPrescriptionMap();

        // Step 3: Print all patients
        Console.WriteLine("\n--- All Patients ---");
        app.PrintAllPatients();

        // Step 4: Display prescriptions for a specific patient
        Console.Write("\nEnter a Patient ID to view prescriptions: ");
        if (int.TryParse(Console.ReadLine(), out int patientId))
        {
            Console.WriteLine($"\n--- Prescriptions for Patient ID {patientId} ---");
            app.PrintPrescriptionsForPatient(patientId);
        }
        else
        {
            Console.WriteLine("Invalid Patient ID entered.");
        }
    }
}
