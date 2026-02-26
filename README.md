# \# ATM Management System - Shell Scripting Project

# 

# \## Project Title

# Debit \& Credit Transaction Process on ATM Management System

# 

# \## Author

# Mir, Rooman

# 

# \## Description

# A real-time ATM Management System built using Shell Scripting that simulates 

# account creation, ATM card processing, and debit/credit transactions with 

# complete input validation and error handling.

# 

# \## Software Used

# \- \*\*Language:\*\* Bash Shell Scripting

# \- \*\*Editor:\*\* Notepad / VS Code

# \- \*\*Terminal:\*\* Git Bash (MINGW64) on Windows

# \- \*\*Version Control:\*\* Git \& GitHub

# 

# \## Skills \& Techniques Used

# \- Command Substitution

# \- String Manipulation \& Substitution

# \- Pattern Matching (Regex)

# \- Functions (5 Functions)

# \- Control Structures (while, if-else, case)

# \- Arithmetic Operations \& Expansion

# \- Error Handling

# \- User Input with Prompt Messages

# 

# \## Functions Included

# | Function | Purpose |

# |---|---|

# | Customer\_Details | Account Creation with validation |

# | Customer\_Choice | ATM Card Processing |

# | ATM\_Process | PIN Verification \& Transaction Selection |

# | Debit\_Process | Cash Withdrawal with denomination check |

# | Credit\_Process | Cash Deposit with denomination check |

# 

# \## How to Run

# ```bash

# chmod +x Transaction.sh

# ./Transaction.sh 

# 

# \## Files Included

# Transaction.sh - Main script file

# screenshots/ - Output screenshots and demo video

# README.md - Project description

# 

# \## Denomination Rule

# All withdraw and deposit amounts must be multiples of 100

# Invalid denominations (20, 50, 70, 120, etc.) are rejected

# 

# \## Validation Rules

# Name: Cannot be empty

# ID Type: Only Aadhar, Pan, or License accepted

# Aadhar Number: Only numbers allowed

# PAN Details: Only letters and numbers (no special characters)

# Account Type: Only Savings or Current

# Deposit Amount: Only numbers allowed

# ATM PIN: Must match default PIN (12345)

