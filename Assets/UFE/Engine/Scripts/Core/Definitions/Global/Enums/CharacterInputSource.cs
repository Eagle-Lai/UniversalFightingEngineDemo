namespace UFE3D
{
    public enum CharacterInputSource
    {
        Player,
        Dummy,
        SimpleAI,
#if UFE_LITE
        RandomAI
#else
        RandomAI,
        FuzzyAI
#endif
    }
}