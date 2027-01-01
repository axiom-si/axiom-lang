Namespace Diagnostics

    Public Module DiagnosticCodes
        ' Lexer diagnostics
        Public Const InvalidCharacter As String = "L0001"
        Public Const UnterminatedBlockComment As String = "L0002"
        Public Const UnterminatedString As String = "L0003"
        Public Const InvalidEscapeSequence As String = "L0004"
        Public Const InvalidCharacterLiteral As String = "L0005"
        Public Const InvalidNumberLiteral As String = "L0006"
        Public Const InvalidNumericSuffix As String = "L0007"
        Public Const InvalidQualifiedName As String = "L0008"
        Public Const InvalidNumberRange As String = "L0009"
        Public Const InvalidAnnotationName As String = "L0010"

        ' Reader / parser diagnostics
        Public Const UnclosedDelimiter As String = "P0101"
        Public Const UnexpectedClosingDelimiter As String = "P0102"
        Public Const MismatchedDelimiter As String = "P0103"
        Public Const MalformedForm As String = "P0104"
        Public Const InvalidPattern As String = "P0105"
        Public Const InvalidType As String = "P0106"
        Public Const InvalidExpression As String = "P0107"
        Public Const InvalidDefinition As String = "P0108"
        Public Const InvalidAnnotationPlacement As String = "P0109"
        Public Const InvalidAnnotationTarget As String = "P0110"
        Public Const InvalidCliAnnotation As String = "P0111"

        ' LLVM IR backend diagnostics
        Public Const IRUnsupported As String = "G0001"
        Public Const IRUndefinedName As String = "G0002"
        Public Const IRTypeMismatch As String = "G0003"
        Public Const IRCompileFailure As String = "G0004"
        Public Const LLVMCompileFailure As String = "G0005"

        ' Project (.axproj) diagnostics
        Public Const ProjectJsonInvalid As String = "J0001"
        Public Const ProjectMetadataInvalid As String = "J0002"
        Public Const ProjectNoSources As String = "J0003"
        Public Const ProjectIoFailure As String = "J0004"

        ' CLI / tooling diagnostics
        Public Const InputReadFailure As String = "A0001"
        Public Const OutputWriteFailure As String = "A0002"
        Public Const BclSourcesNotFound As String = "A0003"
        Public Const InvalidCommandLine As String = "C0001"
        Public Const ProgramExecutionFailure As String = "R0001"

        ' --safe / trap-elimination diagnostics
        Public Const SafeNotImplemented As String = "S0001"
        Public Const SafeUnprovenTrap As String = "S0002"
        Public Const SafePartialCall As String = "S0003"
        Public Const SafeAliasedMutation As String = "S0004"

        ' Data / runtime trap codes (numeric, index, conversion, library boundary)
        Public Const TypeMismatch As String = "E1002"
        Public Const DivisionByZeroTrap As String = "E1003"
        Public Const OverflowTrap As String = "E1004"
        Public Const IndexOutOfBoundsTrap As String = "E1005"
        Public Const ConversionDomainTrap As String = "E1006"
        Public Const LibraryBoundaryTrap As String = "E1007"
        Public Const TrapCodeUnregistered As String = "E1008"
        Public Const TrapShapeMismatch As String = "E2013"
        Public Const TrapInvariantViolation As String = "E2014"
        Public Const TrapPropertyViolation As String = "E2015"
        Public Const TrapGradcheckFailure As String = "E2016"
        Public Const TrapPreconditionViolation As String = "E2017"
        Public Const TrapNotFound As String = "E2018"
        Public Const TrapParseFailure As String = "E2019"

        ' Frontend static checks (name resolution, shadowing, type checks, exhaustiveness)
        Public Const DuplicateBinding As String = "T2001"
        Public Const ShadowedBinding As String = "T2002"
        Public Const NonExhaustiveMatch As String = "T2003"
        Public Const NameCollision As String = "T2004"
        Public Const AnnotationExpressionInvalid As String = "T2005"
        Public Const InvalidRebind As String = "T2006"

        ' Non-fatal structural diagnostics
        Public Const TupleLiteralIndexWarning As String = "W2001"
        Public Const DeepNestingWarning As String = "W2003"
        Public Const DeepLetChainWarning As String = "W2004"
        Public Const PanicDeprecatedWarning As String = "W2005"
        Public Const ExternalRecordMutationWarning As String = "W2006"
    End Module
End Namespace