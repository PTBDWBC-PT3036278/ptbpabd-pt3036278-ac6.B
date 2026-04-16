-- Aluno: Diego Francischette Blanco - PT3036278


-- Questão 01 - User_B pode usar SELECT em INSTRUCTOR e TAKES (exceto salary e grade)
GRANT SELECT (ID, name, dept_name) ON dbo.instructor TO User_B;
GRANT SELECT (ID, course_id, sec_id, semester, year) ON dbo.takes TO User_B;


-- Questão 02 - User_C pode usar SELECT e UPDATE apenas em course_id, sec_id, semester e year em SECTION
GRANT SELECT, UPDATE (course_id, sec_id, semester, year) ON dbo.section TO User_C;


-- Questão 03 - User_D pode usar SELECT em INSTRUCTOR, STUDENT e na VIEW grade_points
GRANT SELECT ON dbo.instructor TO User_D;
GRANT SELECT ON dbo.student TO User_D;
GRANT SELECT ON dbo.grade_points TO User_D;


-- Questão 04 - User_E pode usar SELECT em STUDENT apenas para o departamento 'Civil Eng.'
CREATE VIEW dbo.vw_student_civil_eng AS
SELECT * FROM dbo.student
WHERE dept_name = 'Civil Eng.';

GRANT SELECT ON dbo.vw_student_civil_eng TO User_E;


-- Questão 05 - Revogar privilégios do User_E
REVOKE SELECT ON dbo.vw_student_civil_eng FROM User_E;


-- Questão 06 - Listar permissões de todos os usuários (A até E)
SELECT 
    princ.name AS [Usuário],
    perm.permission_name AS [Permissão],
    perm.state_desc AS [Estado],
    perm.class_desc AS [Tipo de Objeto],
    OBJECT_NAME(perm.major_id) AS [Nome do Objeto],
    col.name AS [Coluna Específica]
FROM sys.database_principals princ
JOIN sys.database_permissions perm 
    ON perm.grantee_principal_id = princ.principal_id
LEFT JOIN sys.columns col 
    ON col.object_id = perm.major_id 
    AND col.column_id = perm.minor_id
WHERE princ.name IN ('User_A', 'User_B', 'User_C', 'User_D', 'User_E')
ORDER BY [Usuário], [Nome do Objeto];