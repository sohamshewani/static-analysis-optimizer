#pragma once

#ifndef CONFIG_H_
#define CONFIG_H_

#include <iostream>
#include <string>
#include <vector>

// Configuration settings for the static-analysis-optimizer
struct Config {
    std::string source_file_path; // Path to the source file
    bool verbose;                 // Enable verbose output
    bool generate_report;         // Enable report generation
};

#endif // CONFIG_H_
