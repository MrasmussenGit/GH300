using System.Text.Json;

namespace StudyDesk;

public sealed class StudyStore
{
    private static readonly JsonSerializerOptions JsonOptions = new(JsonSerializerDefaults.Web)
    {
        WriteIndented = true
    };
    private readonly object gate = new();
    private readonly string path;
    private StudyState state;

    public StudyStore(string path)
    {
        this.path = Path.GetFullPath(path);
        state = File.Exists(this.path)
            ? JsonSerializer.Deserialize<StudyState>(File.ReadAllText(this.path), JsonOptions)
                ?? throw new InvalidDataException("The study data file is empty.")
            : new StudyState([], []);
    }

    public StudyState Read()
    {
        lock (gate)
            return state;
    }

    public void Update(Func<StudyState, StudyState> update)
    {
        lock (gate)
        {
            var next = update(state);
            if (ReferenceEquals(next, state))
                return;
            Directory.CreateDirectory(Path.GetDirectoryName(path)!);
            var temporaryPath = path + ".tmp";
            File.WriteAllText(temporaryPath, JsonSerializer.Serialize(next, JsonOptions));
            File.Move(temporaryPath, path, overwrite: true);
            state = next;
        }
    }
}
