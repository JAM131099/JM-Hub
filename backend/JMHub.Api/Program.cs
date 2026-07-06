using Microsoft.AspNetCore.Builder;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();
builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
    {
        policy.AllowAnyOrigin().AllowAnyHeader().AllowAnyMethod();
    });
});

var app = builder.Build();

app.UseCors();
app.UseSwagger();
app.UseSwaggerUI();

app.MapGet("/", () => "J&M Hub API is running");

app.MapGet("/api/dashboard", () => new
{
    quotesAwaitingAcceptance = 0,
    jobsInProgress = 0,
    outstandingInvoices = 0,
    monthlyTurnover = 0
});

app.MapGet("/api/company", () => new
{
    name = "J&M Multi Trades Ltd",
    address = "23 Broomhouse Drive, Uddingston, Glasgow, G71 7SW",
    companyRegistration = "SC770250",
    vat = "441842990",
    gasSafe = "977183",
    sepa = "WCR/R/3022705",
    michael = "07950 213357",
    janine = "07949 511232",
    bankAccountName = "J&M Multi Trades Limited",
    sortCode = "80-22-60",
    accountNumber = "27359262"
});

app.Run();
