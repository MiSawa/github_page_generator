use anyhow::{Result, anyhow};
use camino::Utf8Path as Path;

fn options() -> grass::Options<'static> {
    grass::Options::default().style(grass::OutputStyle::Compressed)
}

pub fn compile(file: impl AsRef<Path>) -> Result<Vec<u8>> {
    let css = grass::from_path(file.as_ref(), &options())
        .map_err(|e| anyhow!("Failed to compile sass: {e}"))?;
    Ok(css.into())
}
pub fn compile2(root: &Path, file: &Path) -> Result<Vec<u8>> {
    compile(root.join(file))
}
