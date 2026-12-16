variable "synapse_linked_services" {
  description = <<EOT
Map of synapse_linked_services, attributes below
Required:
    - name
    - synapse_workspace_id
    - type
    - type_properties_json
Optional:
    - additional_properties
    - annotations
    - description
    - parameters
    - integration_runtime (block):
        - name (required)
        - parameters (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                  = string
    synapse_workspace_id  = string
    type                  = string
    type_properties_json  = string
    additional_properties = optional(map(string))
    annotations           = optional(list(string))
    description           = optional(string)
    parameters            = optional(map(string))
    integration_runtime = optional(object({
      name       = string
      parameters = optional(map(string))
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.synapse_linked_services : (
        contains(["AmazonMWS", "AmazonRdsForOracle", "AmazonRdsForSqlServer", "AmazonRedshift", "AmazonS3", "AzureBatch", "AzureBlobFS", "AzureBlobStorage", "AzureDataExplorer", "AzureDataLakeAnalytics", "AzureDataLakeStore", "AzureDatabricks", "AzureDatabricksDeltaLake", "AzureFileStorage", "AzureFunction", "AzureKeyVault", "AzureML", "AzureMLService", "AzureMariaDB", "AzureMySql", "AzurePostgreSql", "AzureSqlDW", "AzureSqlDatabase", "AzureSqlMI", "AzureSearch", "AzureStorage", "AzureTableStorage", "Cassandra", "CommonDataServiceForApps", "Concur", "CosmosDb", "CosmosDbMongoDbApi", "Couchbase", "CustomDataSource", "Db2", "Drill", "Dynamics", "DynamicsAX", "DynamicsCrm", "Eloqua", "FileServer", "FtpServer", "GoogleAdWords", "GoogleBigQuery", "GoogleCloudStorage", "Greenplum", "HBase", "HDInsight", "HDInsightOnDemand", "HttpServer", "Hdfs", "Hive", "Hubspot", "Impala", "Informix", "Jira", "LinkedService", "Magento", "MariaDB", "Marketo", "MicrosoftAccess", "MongoDb", "MongoDbAtlas", "MongoDbV2", "MySql", "Netezza", "OData", "Odbc", "Office365", "Oracle", "OracleServiceCloud", "Paypal", "Phoenix", "PostgreSql", "Presto", "QuickBooks", "Responsys", "RestService", "SqlServer", "Salesforce", "SalesforceMarketingCloud", "SalesforceServiceCloud", "SapBW", "SapCloudForCustomer", "SapEcc", "SapHana", "SapOpenHub", "SapTable", "ServiceNow", "Sftp", "SharePointOnlineList", "Shopify", "Snowflake", "Spark", "Square", "Sybase", "Teradata", "Vertica", "Web", "Xero", "Zoho"], v.type)
      )
    ])
    error_message = "must be one of: \"AmazonMWS\", \"AmazonRdsForOracle\", \"AmazonRdsForSqlServer\", \"AmazonRedshift\", \"AmazonS3\", \"AzureBatch\", \"AzureBlobFS\", \"AzureBlobStorage\", \"AzureDataExplorer\", \"AzureDataLakeAnalytics\", \"AzureDataLakeStore\", \"AzureDatabricks\", \"AzureDatabricksDeltaLake\", \"AzureFileStorage\", \"AzureFunction\", \"AzureKeyVault\", \"AzureML\", \"AzureMLService\", \"AzureMariaDB\", \"AzureMySql\", \"AzurePostgreSql\", \"AzureSqlDW\", \"AzureSqlDatabase\", \"AzureSqlMI\", \"AzureSearch\", \"AzureStorage\", \"AzureTableStorage\", \"Cassandra\", \"CommonDataServiceForApps\", \"Concur\", \"CosmosDb\", \"CosmosDbMongoDbApi\", \"Couchbase\", \"CustomDataSource\", \"Db2\", \"Drill\", \"Dynamics\", \"DynamicsAX\", \"DynamicsCrm\", \"Eloqua\", \"FileServer\", \"FtpServer\", \"GoogleAdWords\", \"GoogleBigQuery\", \"GoogleCloudStorage\", \"Greenplum\", \"HBase\", \"HDInsight\", \"HDInsightOnDemand\", \"HttpServer\", \"Hdfs\", \"Hive\", \"Hubspot\", \"Impala\", \"Informix\", \"Jira\", \"LinkedService\", \"Magento\", \"MariaDB\", \"Marketo\", \"MicrosoftAccess\", \"MongoDb\", \"MongoDbAtlas\", \"MongoDbV2\", \"MySql\", \"Netezza\", \"OData\", \"Odbc\", \"Office365\", \"Oracle\", \"OracleServiceCloud\", \"Paypal\", \"Phoenix\", \"PostgreSql\", \"Presto\", \"QuickBooks\", \"Responsys\", \"RestService\", \"SqlServer\", \"Salesforce\", \"SalesforceMarketingCloud\", \"SalesforceServiceCloud\", \"SapBW\", \"SapCloudForCustomer\", \"SapEcc\", \"SapHana\", \"SapOpenHub\", \"SapTable\", \"ServiceNow\", \"Sftp\", \"SharePointOnlineList\", \"Shopify\", \"Snowflake\", \"Spark\", \"Square\", \"Sybase\", \"Teradata\", \"Vertica\", \"Web\", \"Xero\", \"Zoho\""
  }
  validation {
    condition = alltrue([
      for k, v in var.synapse_linked_services : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.synapse_linked_services : (
        v.integration_runtime == null || (length(v.integration_runtime.name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

