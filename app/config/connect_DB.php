<?php
// Set these in your server environment (or Apache SetEnv). Never commit real keys.
define('GOOGLE_API_KEY', getenv('GOOGLE_API_KEY') ?: '');
define('GEMINI_MODEL', getenv('GEMINI_MODEL') ?: 'gemini-2.5-flash');

if (!class_exists('Database'))
{
    class Database {
        private static $instance = null;
        private $conn;
        private function __construct() {
            $host = getenv('DB_HOST') ?: 'localhost';
            $user = getenv('DB_USER') ?: 'root';
            $password = getenv('DB_PASS') ?: '';
            $dbname = getenv('DB_NAME') ?: 'project';
            $this->conn = new mysqli($host, $user, $password, $dbname);
            if ($this->conn->connect_error) {
                throw new Exception("Connection failed: " . $this->conn->connect_error);
            }
        }
        public static function getInstance() {
            if (self::$instance === null) {
                self::$instance = new self();
            }
            return self::$instance;
        }
        public function getConnection() {
            return $this->conn;
        }
        private function __clone() {}
        public function __wakeup() {
            throw new Exception("Cannot unserialize a singleton.");
        }
    }
}

?>
