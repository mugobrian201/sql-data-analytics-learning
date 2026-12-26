-- ETL Process (Extract , Transform, Load)
-- Extract - Specify the exact subset of data you want from the source and do not manipulate it
-- Transform - this is where manipulation is done for the original data, the shape of the data is changed
-- Load - the prepared data is moved to its final destination such as the DWH

-- This particular project;
-- Extraction Method - Pull Extraction ; Extract Type - Full Extraction ; Extract Technique - File Parsing
-- Transformation - All Types of Transformation
-- Load Processing Type - Batch Processing ; Load Method - Full Load (Truncate & Insert)
-- Slowly Changing Dimensions (SCD) - SCD1 (Overwrite)

