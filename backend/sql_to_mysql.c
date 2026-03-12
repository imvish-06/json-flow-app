#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <mysql.h>

#define DB_HOST "localhost"
#define DB_USER "jsonuser"
#define DB_PASS "jsonpass"
#define DB_NAME "jsondb"

/* Read entire SQL file */
char* read_file(const char* filename) {
    FILE* fp = fopen(filename, "rb");
    if (!fp) return NULL;

    fseek(fp, 0, SEEK_END);
    long len = ftell(fp);
    rewind(fp);

    char* data = (char*)malloc(len + 1);
    if (!data) return NULL;

    fread(data, 1, len, fp);
    data[len] = '\0';
    fclose(fp);

    return data;
}

/* Execute SQL statements one by one */
int execute_sql_file(MYSQL* conn, char* sql) {
    char* stmt = strtok(sql, ";");

    while (stmt) {
        /* Trim leading whitespace */
        while (*stmt == '\n' || *stmt == '\r' || *stmt == ' ' || *stmt == '\t')
            stmt++;

        /* Skip comments */
        if (strncmp(stmt, "--", 2) == 0 || strlen(stmt) == 0) {
            stmt = strtok(NULL, ";");
            continue;
        }

        if (mysql_query(conn, stmt)) {
            printf("❌ SQL ERROR: %s\n", mysql_error(conn));
            printf("❌ STATEMENT:\n%s;\n", stmt);
            return 0;
        }

        stmt = strtok(NULL, ";");
    }
    return 1;
}

int main(int argc, char* argv[]) {

    if (argc < 2) {
        printf("Usage: %s schema.sql\n", argv[0]);
        return 1;
    }

    char* sql_data = read_file(argv[1]);
    if (!sql_data) {
        printf("❌ Failed to read SQL file\n");
        return 1;
    }

    MYSQL* conn = mysql_init(NULL);
    if (!conn) {
        printf("❌ mysql_init failed\n");
        free(sql_data);
        return 1;
    }

    if (!mysql_real_connect(
        conn,
        DB_HOST,
        DB_USER,
        DB_PASS,
        DB_NAME,
        0,
        NULL,
        CLIENT_MULTI_STATEMENTS
    )) {
        printf("❌ MySQL connection failed: %s\n", mysql_error(conn));
        mysql_close(conn);
        free(sql_data);
        return 1;
    }

    printf("✅ Connected to MySQL\n");

    /* Disable foreign key checks */
    mysql_query(conn, "SET FOREIGN_KEY_CHECKS = 0");

    /* Start transaction */
    mysql_autocommit(conn, 0);

    if (!execute_sql_file(conn, sql_data)) {
        mysql_rollback(conn);
        printf("🔁 Transaction rolled back\n");
    } else {
        mysql_commit(conn);
        printf("✅ SQL file executed successfully\n");
    }

    /* Re-enable foreign key checks */
    mysql_query(conn, "SET FOREIGN_KEY_CHECKS = 1");

    mysql_close(conn);
    free(sql_data);

    return 0;
}
