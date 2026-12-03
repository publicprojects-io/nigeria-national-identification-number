// The README's code examples, run as tests so that the README cannot drift from the code.
// Generated from the same snippets as the README.
using System.Linq;
using Xunit;

namespace PublicProjects.Tests;

public class NigeriaNationalIdentificationNumberReadmeTests
{
    /// <summary>README: 1. Validate what the user typed</summary>
    [Fact]
    public void Tutorial1()
    {
        var typed = "12345678901";
        if (NigeriaNationalIdentificationNumber.Validate(typed) is null)
        {
            // Accept the value.
        }
        Assert.True(NigeriaNationalIdentificationNumber.IsValid(typed));
    }

    /// <summary>README: 2. Tell the user what is wrong</summary>
    [Fact]
    public void Tutorial2()
    {
        static string Message(NigeriaNationalIdentificationNumberError error) => error switch
        {
                NigeriaNationalIdentificationNumberError.Characters => "This number contains characters that are not allowed.",
                NigeriaNationalIdentificationNumberError.Length => "This number has the wrong number of characters.",
                NigeriaNationalIdentificationNumberError.Checksum => "This number looks mistyped: its check digit does not match.",
                NigeriaNationalIdentificationNumberError.Date => "The date of birth in this number is not a real date.",
                NigeriaNationalIdentificationNumberError.Structure => "This number does not follow the issuing rules.",
            _ => "This number is not valid.",
        };

        var error = NigeriaNationalIdentificationNumber.Validate("\u00a72345678901");
        Assert.Equal("This number contains characters that are not allowed.", error is { } e ? Message(e) : "");
    }

    /// <summary>README: 3. Keep the validated value</summary>
    [Fact]
    public void Tutorial3()
    {
        static string Record(NigeriaNationalIdentificationNumber id) => $"stored {id.Value.Length} characters";

        var id = NigeriaNationalIdentificationNumber.Parse("12345678901");
        Assert.Equal("12345678901", id.Value);
        Assert.Equal("stored 11 characters", Record(id));
    }

    /// <summary>README: 4. Normalize before storing</summary>
    [Fact]
    public void Tutorial4()
    {
        Assert.Equal("12345678901", NigeriaNationalIdentificationNumber.Compact("12345678901"));
    }

    /// <summary>README: 5. Check many values at once</summary>
    [Fact]
    public void Tutorial5()
    {
        string[] inputs = ["12345678901", "\u00a72345678901", ""];
        var accepted = inputs.Where(NigeriaNationalIdentificationNumber.IsValid).ToArray();
        Assert.Equal(new[] { "12345678901" }, accepted);

        var problems = inputs.Select(NigeriaNationalIdentificationNumber.Validate).Where(error => error is not null).ToArray();
        Assert.Equal(2, problems.Length);
    }

    /// <summary>README: 6. Catch an invalid value</summary>
    [Fact]
    public void Tutorial6()
    {
        var thrown = Assert.Throws<NigeriaNationalIdentificationNumberException>(() => NigeriaNationalIdentificationNumber.Parse("\u00a72345678901"));
        Assert.Equal(NigeriaNationalIdentificationNumberError.Characters, thrown.Error);
        Assert.False(NigeriaNationalIdentificationNumber.TryParse("\u00a72345678901", out _));
    }
}
