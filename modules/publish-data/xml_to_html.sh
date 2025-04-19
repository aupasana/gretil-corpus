contents_dir=$CI_PROJECT_DIR/contents
text_dir=$contents_dir/text
modules_dir=$CI_PROJECT_DIR/modules
public_dir=$CI_PROJECT_DIR/public
public_text_dir=$public_dir/text

echo "convert the files from XML format to HTMl format"
for file_path in $text_dir/1_sanskr/*.xml; do
    file_name=$(basename "$file_path")
    file_base_name=`echo "$file_name" | cut -d'.' -f1`
    echo "$file_path ================"

    # convert the XML file to HTML and save it to public/text
    time java -jar $modules_dir/saxon/saxon-he.jar -s:"$file_path" -xsl:$modules_dir/tei2html5/tei2html5.xsl -o:$public_text_dir/$file_base_name.html
    cp $file_path $public_text_dir/
    exit 0;
done