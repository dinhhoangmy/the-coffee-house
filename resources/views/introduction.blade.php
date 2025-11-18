@extends('layouts.master_home')

@section('title')
    Giới thiệu - The Coffee House
@endsection

@section('css')
    <!-- Blog Style CSS -->
    <link rel="stylesheet" type="text/css" href="{{ asset('/home/css/blog-styles.css') }}" media="all" />
@endsection

@section('home')

<div class="em-wrapper-main">
    <div class="container container-main">
        <div class="em-inner-main">
            <div class="em-wrapper-area02"></div>
            <div class="em-main-container em-col2-left-layout">
                <div class="row"> 
                    <div class="col-sm-24 em-col-main">
                        <div class="em_post-item">                           
                            <div class="" style="text-align: justify; padding: 10px 10px; line-height: 30px;">
                                <p><strong>VỀ THE COFFEE HOUSE</strong></p>

                                <p>The Coffee House là chuỗi cửa hàng cà phê được thành lập với sứ mệnh mang đến không gian gần gũi, hiện đại, nơi mọi người có thể gặp gỡ, kết nối và sẻ chia.</p>

                                <p>Chúng tôi tin rằng một ly cà phê chất lượng không chỉ nằm ở hương vị, mà còn là trải nghiệm. Từ nguồn nguyên liệu chọn lọc, quy trình pha chế chuẩn mực, đến không gian thiết kế ấm cúng – tất cả đều vì một mục tiêu: tạo nên “Ngôi nhà cà phê” cho mọi người.</p>

                                <p>Với đội ngũ nhân viên thân thiện và tận tâm, The Coffee House luôn không ngừng đổi mới để mang đến dịch vụ tốt nhất cho khách hàng.</p>

                                <p>Nếu bạn có bất kỳ thắc mắc hay góp ý, vui lòng liên hệ tổng đài: <strong>1800 6936</strong> hoặc gửi email đến: <strong>hi@thecoffeehouse.vn</strong></p>
                            </div>
                        </div>
                    </div><!-- /.em-col-main -->
                </div>
            </div><!-- /.em-main-container -->
        </div>
    </div>
</div>

@endsection
