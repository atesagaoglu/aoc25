use std::{
    fs::File,
    io::{BufRead, BufReader},
    str::FromStr,
};

fn part1() {
    let file = File::open("input").unwrap();
    let reader = BufReader::new(file);

    let mut idx = 50;
    let mut count = 0;
    for line in reader.lines() {
        let l = line.unwrap();
        let (dir, numstr) = l.split_at(1);
        let num = i32::from_str(numstr).unwrap();

        if dir == "R" {
            idx = idx + num;
            if idx > 99 {
                idx = idx % 100;
            }
        } else {
            idx = idx - num;
            if idx < 0 {
                idx = idx % 100;
            }
        }

        if idx == 0 {
            count += 1;
        }
    }

    println!("part1: {}", count);
}

fn part2() {
    let file = File::open("input").unwrap();
    let reader = BufReader::new(file);

    let mut idx = 50;
    let mut count = 0;
    for line in reader.lines() {
        let l = line.unwrap();
        let (dir, numstr) = l.split_at(1);
        let num = i32::from_str(numstr).unwrap();

        if dir == "R" {
            count += (idx + num) / 100;
            idx = (idx + num) % 100;
        } else {
            let dist_to_zero = idx;
            if idx == 0 {
                count += (num) / 100;
            } else if num >= dist_to_zero {
                count += 1 + (num - dist_to_zero) / 100;
            }

            idx = (idx - num).rem_euclid(100);
        }
    }

    println!("part:2 {}", count);
}

fn main() {
    part1();
    part2();
}
