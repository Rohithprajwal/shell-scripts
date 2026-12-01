#!/bin/bash
# Q33: AWS EC2 inventory to CSV
REGIONS=${REGIONS:-"us-east-1 ap-south-1"}
OUT="ec2_inventory_$(date +%Y%m%d).csv"
echo "Region,InstanceId,Name,Type,State,AZ,Tags" > "$OUT"
for r in $REGIONS; do
    aws ec2 describe-instances --region "$r" --query \
      'Reservations[].Instances[].[InstanceId, Tags[?Key==`Name`]|[0].Value, InstanceType, State.Name, Placement.AvailabilityZone, join(`;`, Tags[].join(`=`, [Key,Value]))]' \
      --output text 2>/dev/null | \
    awk -F'\t' -v r="$r" '{printf "%s,%s,%s,%s,%s,%s,\"%s\"\n", r,$1,$2,$3,$4,$5,$6}' >> "$OUT"
done
echo "Saved to $OUT ($(($(wc -l < "$OUT")-1)) instances)"
