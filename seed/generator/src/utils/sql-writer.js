const fs = require('node:fs/promises');
const path = require('node:path');

/**
 * Writes an array of values into a valid MS SQL INSERT file
 * @param {string} filePath - Path to the SQL file
 * @param {string} tableName - Target table name
 * @param {string[]} columns - Array of column names
 * @param {string[][]} rows - Array of rows, where each row is an array of formatted SQL string values
 */
async function writeSqlFile(filePath, tableName, columns, rows) {
  const maxRowsPerInsert = 1000;
  
  let content = `USE RestaurantReservationDB;\nGO\n\n`;

  for (let i = 0; i < rows.length; i += maxRowsPerInsert) {
    const batch = rows.slice(i, i + maxRowsPerInsert);
    content += `INSERT INTO ${tableName} (${columns.join(', ')}) VALUES\n`;
    
    const rowStrings = batch.map(row => `(${row.join(', ')})`);
    content += rowStrings.join(',\n');
    content += `;\nGO\n\n`;
  }

  await fs.mkdir(path.dirname(filePath), { recursive: true });
  await fs.writeFile(filePath, content, 'utf8');
}

module.exports = {
  writeSqlFile
};
