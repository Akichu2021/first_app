class PostsController < ApplicationController

 def index  # indexアクションを定義した
  # @post = "これはコントローラーで定義したインスタンス変数を確認するための文字列です"
  # @post = Post.find(1)  # 1番目のレコードを@postに代入
  # @post = Post.find(2)  # 2番目のレコードを@postに代入
  @posts = Post.all  # すべてのレコードを@postsに代入
 end

  # アクションを定義
  # newアクションではアクションを定義するのみで、
  # 特に処理を記述する必要はありません。
  # なぜなら、新規投稿ページで入力フォームを表示させるだけであり、
  # データの表示は行わないためです
  def new
  end

  def create
    Post.create(content: params[:content])
    redirect_to "/posts"
  end

end
