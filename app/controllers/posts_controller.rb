class PostsController < ApplicationController

def index  #インデックスアクションを定義した。
  @posts = Post.all
end

def new
end

def create
  Post.create(content: params[:content])
  redirect_to '/posts'
end

end


#【解説】
#このコードは、RailsアプリケーションのPostsControllerクラスを定義しています。
#このクラスはApplicationControllerを継承しており、Webリクエストを処理するためのコントローラーです。
#indexメソッドは、PostsController内で定義されたアクションであり、HTTP GETリクエストに対応します。
#このアクション内では、Postモデルを使用してデータベースからすべての投稿を取得し、その結果をインスタンス変数@postsに格納しています。
#インスタンス変数@postsは、対応するビュー（通常はapp/views/posts/index.html.erb）で使用され、取得した投稿データを表示するために利用されます。
#要するに、このコードは/postsパスへのリクエストに対して、すべての投稿を取得して表示するための準備を行っています。


#newメソッドは、新しい投稿を作成するためのフォームを表示するアクションです。
#このアクションは、HTTP GETリクエストに対応し、
#対応するビュー（通常はapp/views/posts/new.html.erb）をレンダリングします。
#このビューには、新しい投稿を作成するためのフォームが含まれていることが一般的です。


#createメソッドは、新しい投稿をデータベースに保存するためのアクションです。
#このアクションは、HTTP POSTリクエストに対応します。
#メソッド内では、Postモデルのcreateメソッドを使用して、新しい投稿を作成しています。
#「Post.create(content: params[:content])」の「create」は、
#Postモデルの新しいレコードをデータベースに保存するためのメソッドです。
#厳密には、Postモデルに用意されているクラスメソッドであり、ActiveRecord「create」の機能を利用しています。
#このメソッドは、引数として渡された属性（この場合はcontent）を持つ新しいPostオブジェクトを作成し、
#それをデータベースのPostsテーブルに保存します。
#「params[:content]」は、HTTPリクエストから送信されたパラメータの一つであり、
#フォームから送信された投稿内容を指しています。
#つまり、この行は、ユーザーがフォームに入力した内容を新しい投稿としてデータベースに保存する役割を果たしています。
#
#
#

