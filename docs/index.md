# はじめに(ハンズオン)

「生成AI時代のドキュメント基盤」ハンズオンの資料である。

## 箇条書き

### 番号なし

- Item A
- Item B

### 番号あり

1. Item 1
2. Item 2
    1. Item 2.1

## 強調表示など

- *イタリック*
- **太字**
- ***太字イタリック***
- ~~取り消し線~~   ← GFM拡張

## テーブル

|品名|単価|数量|小計|
|--|--|--|--|
|りんご|200円|3|600円|
|みかん|150円|5|750円|
|ぶどう|400円|2|800円|
|**合計**|||**2,150円**|

## リンクと画像

[ref]: https://github.com/genai-docs/genai-mkdocs-hands-on

- [表示テキスト](https://github.com/genai-docs/genai-mkdocs-hands-on)
- [ツールチップ付き](https://github.com/genai-docs/genai-mkdocs-hands-on "生成AI時代のドキュメント基盤")
- [参照形式][ref]

![Altテキスト](https://picsum.photos/300/200)


## コードブロック

`inline code`

```csharp
public void Hello() => Console.WriteLine("Hi");
```

## 引用

> 引用文です
>> ネストした引用

## Mermaid

```mermaid
graph TD
    A[ブランチ作成] --> B[コード変更・コミット]
    B --> C[Pull Request作成]
    C --> D[レビュー依頼]
    D --> E{レビュー結果}
    E -->|修正依頼| F[コード修正・追加コミット]
    F --> D
    E -->|承認| G[マージ]
    G --> H[ブランチ削除]
    H --> I[完了]
```

## Admonition

!!! note

    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla et euismod
    nulla. Curabitur feugiat, tortor non consequat finibus, justo purus auctor
    massa, nec semper lorem quam in massa.

!!! danger

    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla et euismod nulla.
    Curabitur feugiat, tortor non consequat finibus, justo purus auctor massa, 
    nec semper lorem quam in massa.
