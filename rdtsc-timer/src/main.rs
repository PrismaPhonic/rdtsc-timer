use std::mem::MaybeUninit;

fn main() {
    let now = gettime();
    println!("{:?}", now);
}

pub fn gettime() -> u64 {
    let mut t = MaybeUninit::uninit();
    unsafe {
        libc::clock_gettime(libc::CLOCK_MONOTONIC, t.as_mut_ptr());
    }
    let t = unsafe { t.assume_init() };
    t.tv_nsec as u64
}
