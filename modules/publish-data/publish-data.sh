#!/bin/bash

project_dir=$(pwd)
modules_dir=$project_dir/modules
public_dir=$project_dir/public
peritext_dir=$public_dir/peritext
indexes_dir=$peritext_dir/indexes

# delete and recreate the dirs
rm -rf $public_dir
mkdir -p $indexes_dir

echo "extract text from the XML files"
for file_path in $project_dir/1_sanskr/*.xml; do
    base_name=$(basename "$file_path" | cut -d. -f1)
    text_file_path=$peritext_dir/$base_name.txt

    # extract the text
    xsltproc -o $text_file_path $modules_dir/text-data-to-triples/extract-text-data.xsl $file_path

    # remove the empty lines from text
    sed -i '/^[[:space:]]*$/d' $text_file_path

    # transliterate the contents to SLP1 format
    $modules_dir/transliterate-to-slp1/transliterate-to-slp1 -i $text_file_path -o $text_file_path
done

# generate the triples
time $modules_dir/text-data-to-triples/text-data-to-triples $peritext_dir/ "*.txt" $peritext_dir/datasets/ "https://wujastyk.github.io/INDOLOGY-forum-data/indexes/words-fulltext/" "https://wujastyk.github.io/INDOLOGY-forum-data/data/"
