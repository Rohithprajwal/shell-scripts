#!/bin/bash
# Q34: Unattached EBS volume audit (report only - nothing is deleted)
REGIONS=${REGIONS:-"us-east-1 ap-south-1"}
OUT="unattached_ebs_$(date +%Y%m%d).csv"
# Approximate $/GB-month rates (edit to match your pricing)
declare -A PRICE=( [gp2]=0.10 [gp3]=0.08 [io1]=0.125 [io2]=0.125 [st1]=0.045 [sc1]=0.015 [standard]=0.05 )

echo "Region,VolumeId,SizeGB,Type,Created,EstMonthlyCostUSD" > "$OUT"
total=0
for r in $REGIONS; do
    while read -r id size type created; do
        [ -z "$id" ] && continue
        rate=${PRICE[$type]:-0.10}
        cost=$(echo "$size * $rate" | bc -l | xargs printf "%.2f")
        echo "$r,$id,$size,$type,$created,$cost" >> "$OUT"
        total=$(echo "$total + $cost" | bc -l)
    done < <(aws ec2 describe-volumes --region "$r" --filters Name=status,Values=available \
             --query 'Volumes[].[VolumeId,Size,VolumeType,CreateTime]' --output text)
done
echo "Total estimated monthly cost: \$$(printf "%.2f" "$total")" | tee -a "$OUT"
echo "Report saved to $OUT. Review before deleting anything."
