Rails.application.routes.draw do
  get 'posts', to: 'posts#index'
  get 'posts/new', to: 'posts#new'
  post 'posts', to: 'posts#create'
end


#【流れ】
#HTTPメソッド「get」でパス「/posts」をブラウザからリクエスト。
#ルーティングはこれを受け取り、コントローラーの「controller posts」に対し、
#indexのレスポンスで処理してクライアントに返すよう伝達。
#controller postsのファイル内にindexメソッドを立てる。
#indexメソッドは、PostsController内で定義されたアクションであり、HTTP GETリクエストに対応します。
#indexメソッド内にインスタンス変数「@post」を定義し、
#コントローラーは、モデル(Postモデル)にデータベースからデータを取得するよう指示を出す。
#このアクション内では、Postモデルを使用してデータベースからすべての投稿を取得し、その結果をインスタンス変数@postsに格納しています。
#インスタンス変数@postsは、対応するビュー（通常はapp/views/posts/index.html.erb）で使用され、
#取得した投稿データを表示するために利用されます。
#その後、コントローラーはヴューにindexのレスポンスのための見た目処理を返すよう伝達。
#ヴューはコントローラーにその処理を返し、コントローラーはクライアント（ブラウザ画面）にレスポンスする。
#また、
#ヴューはコントローラーから受け取ったインスタンス変数「@post」を表示している。
#このように、ルーティング、コントローラー、ヴュー、モデルが連携して動作することで、Webアプリケーションが機能する。
