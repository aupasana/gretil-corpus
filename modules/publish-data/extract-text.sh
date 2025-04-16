if [ -z ${CI_PAGES_URL+x} ]; then CI_PAGES_URL="https://claudius-teodorescu.gitlab.io/gretil-corpus-data/text/"; else echo "CI_PAGES_URL is set to '$CI_PAGES_URL'"; fi
if [ -z ${CI_PROJECT_DIR+x} ]; then CI_PROJECT_DIR=$(pwd); else echo "CI_PROJECT_DIR is set to '$CI_PROJECT_DIR'"; fi

index_name="words-fulltext"

contents_dir=$CI_PROJECT_DIR/contents
text_dir=$contents_dir/text
peritext_dir=$contents_dir/peritext
words_fulltext_index_dir=$peritext_dir/indexes/$index_name

modules_dir=$CI_PROJECT_DIR/modules

public_dir=$CI_PROJECT_DIR/public
public_text_dir=$public_dir/text
public_peritext_dir=$public_dir/peritext
public_indexes_dir=$public_peritext_dir/indexes
public_indexes_temp_dir=$public_peritext_dir/tmp
public_words_fulltext_index_dir=$public_indexes_dir/$index_name

# delete and recreate the dirs
rm -rf $public_dir
mkdir $public_dir
mkdir $public_text_dir
mkdir $public_peritext_dir
mkdir $public_indexes_dir
mkdir $public_indexes_temp_dir
mkdir $public_words_fulltext_index_dir
mkdir -p {$public_text_dir,$public_indexes_temp_dir,$public_words_fulltext_index_dir}

echo "extract text from the XML files"
for file_path in $text_dir/1_sanskr/*.xml; do
    file_name=$(basename "$file_path")
    # Keep the same name for the file, in order to have a proper
    # locator in the index.
    text_file_path=$public_indexes_temp_dir/$file_name

    # extract the text
    /xsltproc -o $text_file_path $modules_dir/text-to-index-as-triples/extract-text-data.xsl $file_path

    # remove the empty lines from text
    sed -i '/^[[:space:]]*$/d' $text_file_path

    # convert the XML file to HTML and save it to public/text
    # time java -jar saxon-he.jar -s:/home/claudius/workspace/repositories/git/gitlab.com/claudius.teodorescu/indology/gretil-corpus-data/contents/text/1_sanskr/ -xsl:/home/claudius/workspace/repositories/git/github.com/jhellingman/tei2html/tei2html5.xsl -o:test/
    cp $file_path $public_text_dir/

    # transliterate the contents to SLP1 format
    # $modules_dir/transliterate-to-slp1/transliterate-to-slp1 -i $text_file_path -o $text_file_path
done
