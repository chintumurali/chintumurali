"""
Simple performance profiler for Spark/pipeline runs.
Usage: python scripts/performance_profiler.py
Or import and call profile_session(spark) after creating SparkSession.
"""
import os
import sys
import time

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def profile_session(spark=None):
    """Optionally take a SparkSession and log Spark UI / config."""
    if spark is None:
        try:
            from pyspark.sql import SparkSession
            spark = SparkSession.builder.getOrCreate()
        except Exception:
            return
    print("Spark UI (if enabled):", spark.sparkContext.uiWebUrl)
    print("Driver memory:", spark.sparkContext.getConf().get("spark.driver.memory", "N/A"))
    print("App name:", spark.sparkContext.appName)

if __name__ == "__main__":
    print("Performance profiler – run notebooks and check Spark UI at http://localhost:4040")
    profile_session()
