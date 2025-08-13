# Create folder structure
New-Item -ItemType Directory -Force -Name "Exceptions" | Out-Null

# Student.cs
@"
namespace GradingSystem

public class Student
{
    public int Id { get; }
    public string FullName { get; }
    public int Score { get; }

    public Student(int id, string fullName, int score)
    {
        Id = id;
        FullName = fullName;
        Score = score;
    }

    public string GetGrade()
    {
        return Score switch
        {
            >= 80 and <= 100 => ""A"",
            >= 70 and <= 79 => ""B"",
            >= 60 and <= 69 => ""C"",
            >= 50 and <= 59 => ""D"",
            < 50 => ""F"",
            _ => ""Invalid""
        };
    }

    public override string ToString() =>
        $""{FullName} (ID: {Id}): Score = {Score}, Grade = {GetGrade()}"";
}
"@ | Set-Content .\Student.cs

# Exceptions/InvalidScoreFormatException.cs
@"
using System;

namespace GradingSystem

public class InvalidScoreFormatException : Exception
{
    public InvalidScoreFormatException(string message) : base(message) { }
}
"@ | Set-Content .\Exceptions\InvalidScoreFormatException.cs

# Exceptions/MissingFieldException.cs
@"
using System;

namespace GradingSystem

public class MissingFieldException : Exception
{
    public MissingFieldException(string message) : base(message) { }
}
"@ | Set-Content .\Exceptions\MissingFieldException.cs

# StudentResultProcessor.cs
@"
using System;
using System.Collections.Generic;
using System.IO;

namespace GradingSystem

public class StudentResultProcessor
{
    public List<Student> ReadStudentsFromFile(string inputFilePath)
    {
        var students = new List<Student>();

        using var reader = new StreamReader(inputFilePath);
        string? line;
        int lineNumber = 0;

        while ((line = reader.ReadLine()) != null)
        {
            lineNumber++;
            var parts = line.Split(',');

            if (parts.Length < 3)
                throw new MissingFieldException($""Line {lineNumber}: Missing fields."");

            if (!int.TryParse(parts[0].Trim(), out int id))
                throw new InvalidScoreFormatException($""Line {lineNumber}: Invalid ID."");

            string fullName = parts[1].Trim();

            if (!int.TryParse(parts[2].Trim(), out int score))
                throw new InvalidScoreFormatException($""Line {lineNumber}: Invalid Score."");

            students.Add(new Student(id, fullName, score));
        }

        return students;
    }

    public void WriteReportToFile(List<Student> students, string outputFilePath)
    {
        using var writer = new StreamWriter(outputFilePath);

        foreach (var student in students)
        {
            writer.WriteLine(student.ToString());
        }
    }
}
"@ | Set-Content .\StudentResultProcessor.cs

# Program.cs
@"
using System;
using System.IO;
using System.Collections.Generic;

namespace GradingSystem

class Program
{
    static void Main()
    {
        string inputFilePath = ""students.txt"";
        string outputFilePath = ""report.txt"";

        var processor = new StudentResultProcessor();

        try
        {
            List<Student> students = processor.ReadStudentsFromFile(inputFilePath);
            processor.WriteReportToFile(students, outputFilePath);
            Console.WriteLine($""Report successfully written to {outputFilePath}"");
        }
        catch (FileNotFoundException ex)
        {
            Console.WriteLine($""Error: Input file not found. {ex.Message}"");
        }
        catch (InvalidScoreFormatException ex)
        {
            Console.WriteLine($""Error: {ex.Message}"");
        }
        catch (MissingFieldException ex)
        {
            Console.WriteLine($""Error: {ex.Message}"");
        }
        catch (Exception ex)
        {
            Console.WriteLine($""Unexpected error: {ex.Message}"");
        }
    }
}
"@ | Set-Content .\Program.cs

Write-Host "Grading system files created successfully!"
