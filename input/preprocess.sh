
#!/bin/bash
cut -d "," -f 1-6 sales_data.csv > sales_preprocess.csv
awk -F "," '$6 !="Failed"' sales_preprocess.csv > ../output/cleaned_sales_data.csv
echo "Preprocess complete. Wrote: ../output/cleaned_sales_data.csv"
echo "$(date '+%F %T') - SUCCESS: Preprocessed sales_data.csv -> ../output/cleaned_sales_data.csv" >> ../logs/preprocess.log

