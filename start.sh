#!/bin/bash

# start=`date +%s`

rsync -arv /node/cache/node_modules/ /node/app/node_modules/

# end=`date +%s`
# runtime=$(echo "$end - $start" | bc -l)
# echo "#### Runtime: $runtime seconds ####"

cd ../app
npm run dev