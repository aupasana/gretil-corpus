use clap::{value_parser, Arg, Command};
use std::fs;
use std::path::PathBuf;
use vidyut_lipi::{detect, Lipika, Scheme};

fn main() {
    // Get the arguments from the command line.
    let cmd = Command::new(env!("CARGO_PKG_NAME"))
        .author(env!("CARGO_PKG_AUTHORS"))
        .version(env!("CARGO_PKG_VERSION"))
        .about(env!("CARGO_PKG_DESCRIPTION"))
        .arg(
            Arg::new("input_file_path")
                .short('i')
                .value_parser(value_parser!(PathBuf)),
        )
        .arg(
            Arg::new("output_file_path")
                .short('o')
                .value_parser(value_parser!(PathBuf)),
        );
    let cli_matches = cmd.clone().get_matches();

    // get the arguments
    let input_file_path: &PathBuf = cli_matches
        .get_one("input_file_path")
        .expect("`input_file_path` is required");
    let output_file_path: &PathBuf = cli_matches
        .get_one("output_file_path")
        .expect("`output_file_path` is required");

    run(input_file_path, output_file_path);
}

fn run(input_file_path: &PathBuf, output_file_path: &PathBuf) {
    let input_string =
        std::fs::read_to_string(input_file_path).expect("cannot read the input file");
    let output_string = transliterate_to_slp1(input_string);

    fs::write(output_file_path, &output_string).expect("cannot write the output file");
}

fn transliterate_to_slp1(input_string: String) -> String {
    let detected = detect(&input_string).unwrap_or(Scheme::Slp1);

    let mut lipika = Lipika::new();
    let output_string = lipika.transliterate(input_string, detected, Scheme::Slp1);

    output_string
}

#[test]
fn test_1() {
    let input_string = "uddāmasthāmavāmakramaviṣamamilanmāramānapramāthī madhyādunmāthimohodgamamamitamahomaulirāyāmabhīmam /".to_string();

    let result = transliterate_to_slp1(input_string);

    println!("{result}");
}
