/**
 * Escapes a string for MS SQL Server and optionally wraps it in N'...'
 * @param {string} str - The string to escape
 * @param {boolean} [wrap=true] - Whether to wrap in N'...'
 * @returns {string} The escaped string
 */
function escapeSql(str, wrap = true) {
  if (str === null || str === undefined) {
    return 'NULL';
  }
  const escaped = String(str).replace(/'/g, "''");
  return wrap ? `N'${escaped}'` : escaped;
}

module.exports = {
  escapeSql
};
