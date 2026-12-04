namespace StudyDesk;

public sealed record Curriculum(string VerifiedOn, string ObjectivesEffective, string GuideUrl,
    string[] Notices, Domain[] Domains, Lab[] Labs);
public sealed record Domain(string Id, string Title, string Weight);
public sealed record Lab(string Id, string Title, string Duration, string Kind, string Access,
    string[] Domains, string[] Modes, string[] Objectives, string[] Concepts, string[] Steps,
    string Prompt, string Challenge, string[] Acceptance, string Alternative, Resource[] Resources,
    Question[] Questions, LabHelp? Troubleshooting = null);
public sealed record LabHelp(string Title, string[] Steps);
public sealed record Resource(string Title, string Url);
public sealed record Question(string Prompt, string[] Choices, int Answer, string Explanation);
public sealed record Ticket(Guid Id, string Title, bool Closed);
public sealed record TicketRequest(string? Title);
public sealed record TicketUpdate(bool? Closed);
public sealed record ProgressRequest(string? Status, string? Mode, string? Evidence, int[]? Answers);
public sealed record LabProgress(string Status, string Mode, string Evidence, int[] Answers,
    int Correct, DateTimeOffset UpdatedAt);
public sealed record StudyState(Ticket[] Tickets, Dictionary<string, LabProgress> Progress);
