# Create the folder structure
New-Item -ItemType Directory -Force -Name "Models" | Out-Null

# ------------------ Program.cs ------------------
@"
using System;

namespace HealthcareSystem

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
"@ | Set-Content .\Program.cs

# ------------------ Repository.cs ------------------
@"
using System;
using System.Collections.Generic;
using System.Linq;

namespace HealthcareSystem

public class Repository<T>
{
    private readonly List<T> items = new();

    public void Add(T item) => items.Add(item);

    public List<T> GetAll() => new(items);

    public T? GetById(Func<T, bool> predicate) =>
        items.FirstOrDefault(predicate);

    public bool Remove(Func<T, bool> predicate)
    {
        var item = items.FirstOrDefault(predicate);
        if (item != null)
        {
            items.Remove(item);
            return true;
        }
        return false;
    }
}
"@ | Set-Content .\Repository.cs

# ------------------ Models/Patient.cs ------------------
@"
namespace HealthcareSystem

public class Patient
{
    public int Id { get; }
    public string Name { get; }
    public int Age { get; }
    public string Gender { get; }

    public Patient(int id, string name, int age, string gender)
    {
        Id = id;
        Name = name;
        Age = age;
        Gender = gender;
    }

    public override string ToString() =>
        $""ID: {Id}, Name: {Name}, Age: {Age}, Gender: {Gender}"";
}
"@ | Set-Content .\Models\Patient.cs

# ------------------ Models/Prescription.cs ------------------
@"
using System;

namespace HealthcareSystem

public class Prescription
{
    public int Id { get; }
    public int PatientId { get; }
    public string MedicationName { get; }
    public DateTime DateIssued { get; }

    public Prescription(int id, int patientId, string medicationName, DateTime dateIssued)
    {
        Id = id;
        PatientId = patientId;
        MedicationName = medicationName;
        DateIssued = dateIssued;
    }

    public override string ToString() =>
        $""Prescription ID: {Id}, Medication: {MedicationName}, Date: {DateIssued:d}"";
}
"@ | Set-Content .\Models\Prescription.cs

# ------------------ HealthSystemApp.cs ------------------
@"
using System;
using System.Collections.Generic;
using System.Linq;

namespace HealthcareSystem

public class HealthSystemApp
{
    private readonly Repository<Patient> _patientRepo = new();
    private readonly Repository<Prescription> _prescriptionRepo = new();
    private readonly Dictionary<int, List<Prescription>> _prescriptionMap = new();

    public void SeedData()
    {
        _patientRepo.Add(new Patient(1, ""Alice Johnson"", 30, ""Female""));
        _patientRepo.Add(new Patient(2, ""Bob Smith"", 45, ""Male""));
        _patientRepo.Add(new Patient(3, ""Charlie Davis"", 55, ""Male""));

        _prescriptionRepo.Add(new Prescription(1, 1, ""Amoxicillin"", DateTime.Now.AddDays(-10)));
        _prescriptionRepo.Add(new Prescription(2, 1, ""Ibuprofen"", DateTime.Now.AddDays(-5)));
        _prescriptionRepo.Add(new Prescription(3, 2, ""Metformin"", DateTime.Now.AddDays(-20)));
        _prescriptionRepo.Add(new Prescription(4, 3, ""Lisinopril"", DateTime.Now.AddDays(-15)));
        _prescriptionRepo.Add(new Prescription(5, 3, ""Atorvastatin"", DateTime.Now.AddDays(-7)));
    }

    public void BuildPrescriptionMap()
    {
        _prescriptionMap.Clear();

        foreach (var prescription in _prescriptionRepo.GetAll())
        {
            if (!_prescriptionMap.ContainsKey(prescription.PatientId))
                _prescriptionMap[prescription.PatientId] = new List<Prescription>();

            _prescriptionMap[prescription.PatientId].Add(prescription);
        }
    }

    public void PrintAllPatients()
    {
        foreach (var patient in _patientRepo.GetAll())
            Console.WriteLine(patient);
    }

    public void PrintPrescriptionsForPatient(int id)
    {
        if (_prescriptionMap.ContainsKey(id))
        {
            foreach (var prescription in _prescriptionMap[id])
                Console.WriteLine(prescription);
        }
        else
        {
            Console.WriteLine(""No prescriptions found for this patient."");
        }
    }
}
"@ | Set-Content .\HealthSystemApp.cs

Write-Host "Healthcare system files created successfully!"
