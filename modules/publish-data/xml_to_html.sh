contents_dir=$CI_PROJECT_DIR/contents
text_dir=$contents_dir/text
modules_dir=$CI_PROJECT_DIR/modules
public_dir=$CI_PROJECT_DIR/public
public_text_dir=$public_dir/text

echo "convert the files from XML format to HTMl format"

time java -jar $modules_dir/saxon/saxon-he.jar -s:"$text_dir/1_sanskr" -xsl:"$modules_dir/tei2html5/tei2html5.xsl" -o:"$public_text_dir/"

for file_path in $public_text_dir/*.xml; do
    mv $file_path ${file_path%.xml}.html
done
