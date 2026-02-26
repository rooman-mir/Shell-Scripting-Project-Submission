#!/bin/bash

# ============================================
# ATM Management System - Transaction.sh
# Debit & Credit Transaction Process
# ============================================

# ---- Global Variables ----
balance=0
default_pin="12345"

# ============================================
# Function 1: Customer_Details
# Purpose: Account Creation
# ============================================
Customer_Details() {

    while true
    do
        echo ""
        echo "Account Creation Process Started..."

        read -p "Enter the FullName in Bold Letters:" name

        # Check if name is empty
        if [[ -z "$name" ]]; then
            echo "Name Cannot Be Empty."
            echo "Account Creation Process Failed. Restarting Again....."
            echo "---------------------------------------------------"
            continue
        fi

        read -p "Enter the ID Proof Type [Ex: Aadhar, Pan, License, etc..]:" idtype

        # Command Substitution & String Manipulation
        idtype_upper=$(echo "$idtype" | tr '[:lower:]' '[:upper:]')

        case $idtype_upper in
            AADHAR)
                read -p "Enter Aadhar Number:" idnum
                if [[ ! $idnum =~ ^[0-9]+$ ]]; then
                    echo "Only Numbers are Allowed"
                    echo "Account Creation Process Failed. Restarting Again....."
                    echo "---------------------------------------------------"
                    continue
                fi
                ;;
            PAN)
                read -p "Enter Pan Card Details [Note: Without Special Characters and Spaces:" idnum
                if [[ ! $idnum =~ ^[a-zA-Z0-9]+$ ]]; then
                    echo "Only Letters & Numbers are Allowed"
                    echo "Account Creation Process Failed. Restarting Again....."
                    echo "---------------------------------------------------"
                    continue
                fi
                ;;
            LICENSE)
                read -p "Enter the License Number:" idnum
                if [[ ! $idnum =~ ^[0-9]+$ ]]; then
                    echo "Only Numbers are Allowed"
                    echo "Account Creation Process Failed. Restarting Again....."
                    echo "---------------------------------------------------"
                    continue
                fi
                ;;
            *)
                echo "InValid ID Proof Type."
                echo "Account Creation Process Failed. Restarting Again....."
                echo "---------------------------------------------------"
                continue
                ;;
        esac

        read -p "Enter the Account Type as Savings or Current:" acctype

        # String Substitution for comparison
        acctype_upper=$(echo "$acctype" | tr '[:lower:]' '[:upper:]')

        if [[ "$acctype_upper" != "SAVINGS" && "$acctype_upper" != "CURRENT" ]]; then
            echo "InValid Account Type"
            echo "Account Creation Process Failed. Restarting Again......"
            echo "---------------------------------------------------"
            continue
        fi

        read -p "Enter the Deposit Amount: Rs." amount

        if [[ ! $amount =~ ^[0-9]+$ ]]; then
            echo "InValid Deposit Amount. [Note: Numbers only Allowed."
            echo "Account Creation Process Failed. Restarting Again......"
            echo "---------------------------------------------------"
            continue
        fi

        if (( amount <= 0 )); then
            echo "Deposit Amount Must Be Greater Than Zero."
            echo "Account Creation Process Failed. Restarting Again......"
            echo "---------------------------------------------------"
            continue
        fi

        # Arithmetic Operation - Set Balance
        balance=$(( amount ))

        echo ""
        echo "Account Created Successfuly with Initial Deposit"
        echo "Your Current Available Balance is Rs.$balance"

        # Redirect to next function
        Customer_Choice
        break
    done
}

# ============================================
# Function 2: Customer_Choice
# Purpose: ATM Card Processing
# ============================================
Customer_Choice() {

    while true
    do
        read -p "Do you want to Apply for ATM Card: Type Yes or No " choice

        # String Manipulation - Convert to uppercase
        choice_upper=$(echo "$choice" | tr '[:lower:]' '[:upper:]')

        case $choice_upper in
            YES)
                echo "Your ATM Card is Processed"
                echo "Your Temporary ATM Pin Number is: $default_pin"

                read -p "Do you want Access ATM?: Type Okay or Cancel " access

                # String Manipulation
                access_upper=$(echo "$access" | tr '[:lower:]' '[:upper:]')

                case $access_upper in
                    OKAY)
                        ATM_Process
                        break
                        ;;
                    CANCEL)
                        echo "Thankyou Visit Again !!"
                        exit 0
                        ;;
                    *)
                        echo "Invalid Choice. Please type Okay or Cancel."
                        continue
                        ;;
                esac
                ;;
            NO)
                echo "Thanks for Being a Valuable Customer to Us"
                exit 0
                ;;
            *)
                echo "ATM Card Process Failed. Restarting the Card Process Again......"
                echo "---------------------------------------------------"
                continue
                ;;
        esac
    done
}

# ============================================
# Function 3: ATM_Process
# Purpose: PIN Verification & Transaction Selection
# ============================================
ATM_Process() {

    while true
    do
        read -p "Enter the Pin Number: " pin

        # String Comparison for PIN verification
        if [[ "$pin" != "$default_pin" ]]; then
            echo "Invalid Pin Number"
            continue
        fi

        echo "Welcome User!!"
        read -p "Enter 1 For Cash Withdraw or 2 For Cash Deposit " option

        case $option in
            1)
                Debit_Process
                break
                ;;
            2)
                Credit_Process
                break
                ;;
            *)
                echo "You Have Entered Wrong Choice. Restarting the Process Again......"
                echo "---------------------------------------------------"
                continue
                ;;
        esac
    done
}

# ============================================
# Function 4: Debit_Process
# Purpose: Cash Withdrawal
# ============================================
Debit_Process() {

    while true
    do
        read -p "Enter the Amount to Withdraw: Rs." withdraw

        # Error Handling - Check if number
        if [[ ! $withdraw =~ ^[0-9]+$ ]]; then
            echo "Enter The Valid Amount"
            continue
        fi

        # Denomination Rule: Must be multiple of 100
        if (( withdraw % 100 != 0 )); then
            echo "Enter The Valid Amount"
            continue
        fi

        # Arithmetic Comparison - Check sufficient balance
        if (( withdraw > balance )); then
            echo "Insufficient Balance"
            echo "Your Current Available is Rs.$balance"
            continue
        fi

        # Arithmetic Operation - Deduct amount
        balance=$(( balance - withdraw ))
        echo "Your Current Available Balance After Deduction is Rs.$balance"
        break
    done
}

# ============================================
# Function 5: Credit_Process
# Purpose: Cash Deposit
# ============================================
Credit_Process() {

    while true
    do
        read -p "Enter the Amount to Deposit Rs." deposit

        # Error Handling - Check if number
        if [[ ! $deposit =~ ^[0-9]+$ ]]; then
            echo "Enter The Valid Amount"
            continue
        fi

        # Denomination Rule: Must be multiple of 100
        if (( deposit % 100 != 0 )); then
            echo "Enter The Valid Amount"
            continue
        fi

        # Arithmetic Operation - Add to balance
        balance=$(( balance + deposit ))
        echo "Your Amount Deposited Successfully !!"
        echo "Your Current Available Balance is Rs.$balance"
        break
    done
}

# ============================================
# MAIN - Program Entry Point
# ============================================
Customer_Details