using FPLibrary;

namespace UFE3D
{
    public static class UFEExtensions
    {
        public static bool ValidateCondition(Fix64 currentValue, Fix64 valueRequired, RequirementCondition requirementCondition)
        {
            if (requirementCondition == RequirementCondition.GreaterThan && currentValue <= valueRequired) return false;
            if (requirementCondition == RequirementCondition.LessThan && currentValue >= valueRequired) return false;
            if (requirementCondition == RequirementCondition.EqualTo && currentValue != valueRequired) return false;
            if (requirementCondition == RequirementCondition.NotEqualTo && currentValue == valueRequired) return false;
            if (requirementCondition == RequirementCondition.GreaterOrEqualTo && currentValue < valueRequired) return false;
            if (requirementCondition == RequirementCondition.LessOrEqualTo && currentValue > valueRequired) return false;

            return true;
        }
    }
}
