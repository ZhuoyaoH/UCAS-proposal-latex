# XeLaTeX + Biber；所有编译文件写入 build。
# GUI 编辑器启动时可能没有读取 shell 的 TeX 路径。
if ($^O eq 'darwin' && -d '/Library/TeX/texbin') {
    $ENV{'PATH'} = '/Library/TeX/texbin:' . ($ENV{'PATH'} // '/usr/bin:/bin');
}
$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S';
$out_dir = 'build';

# MacTeX 的通用 Biber 在部分 Apple Silicon 环境自动解包失败。
# 从已安装的同一程序提取本机架构到项目 build，避免改动系统安装。
if ($^O eq 'darwin' && -x '/Library/TeX/texbin/biber') {
    require Cwd;
    require File::Path;
    my $root = Cwd::getcwd();
    my $runtime = "$root/build/biber-runtime";
    File::Path::make_path($runtime);
    $ENV{'PAR_GLOBAL_TMPDIR'} = $runtime;
    my $arch = `uname -m`;
    chomp($arch);
    my $installed = '/Library/TeX/texbin/biber';
    my $archs = qx{/usr/bin/lipo -archs $installed 2>/dev/null};
    if ($arch eq 'arm64' && $archs =~ /arm64/ && $archs =~ /x86_64/) {
        my $native = "$runtime/biber-arm64";
        if (!-x $native || (stat($native))[9] < (stat('/Library/TeX/texbin/biber'))[9]) {
            system('/usr/bin/lipo', '/Library/TeX/texbin/biber', '-thin', 'arm64', '-output', $native) == 0
                or die "Cannot prepare local Biber runtime\n";
            chmod(0755, $native);
        }
        $biber = '"' . $native . '" %O %S';
    }
}
