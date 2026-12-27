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
    End Module
End Namespace