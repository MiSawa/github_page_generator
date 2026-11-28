# 起動とか

`direnv allow` / `nix develop` で `menu` を見る。
- `generate-dev`: `./build` に dev 版を生成する
- `generate`: `./build` に release 版を生成する
- `generate-watch`: 監視しつつ生成しなおす
- `serve`: localhost:8080 でサーブする
- `dev:start` / `dev:stop`: 監視しつつ生成しなおしつつ serve も.
- `generate-release`: `./MiSawa.github.io` に生成する


# front matter に書くこと

    problem:
        round: SRM650
        level: [Div1Easy, Div1Medium, Div1Hard]
        rd: 16314
        pm: 13669
        name: TaroFillingAStringDiv1
        url: http://community.topcoder.com/stat?c=problem_statement&pm=13669&rd=16314
    date: 2015/03/03
    tags: [TopCoder, 数え上げ, 算数]
    description: meta タグの description に入れたい文
    source_code: ./src/AC_TaroFillingAStringDiv1.cc

とか. ``source_code`` は省略すると見に行かない.
``date`` は解いた日.
``state`` で ``AC`` か ``WA`` かとかも入れるかなぁ.

