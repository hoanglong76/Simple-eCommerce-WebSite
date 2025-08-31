<?php
/*
** Utility functions for Simple-eCommerce-WebSite
** - Đã sửa cho tương thích PHP 8 (không còn "Optional parameter ... before required parameter")
*/

/*
** Get All Function (PHP 8-safe)
** Lấy mọi bản ghi theo tham số truyền vào.
** Ví dụ gọi:
**   getAllFrom('*', 'categories', 'WHERE parent = 0', '', 'ID', 'ASC');
*/
function getAllFrom(
    $field = '*',
    $table = '',
    $where = '',
    $and = '',
    $orderfield = 'ID',
    $ordering = 'DESC'
) {
    global $con;

    // Ghép câu SQL theo tham số (giữ nguyên kiểu build query của dự án)
    $sql = "SELECT $field FROM $table";
    if ($where !== '' && $where !== null) { $sql .= " $where"; }
    if ($and   !== '' && $and   !== null) { $sql .= " $and"; }
    $sql .= " ORDER BY $orderfield $ordering";

    $stmt = $con->prepare($sql);
    $stmt->execute();
    return $stmt->fetchAll();
}

/*
** Check If User Is Not Activated
** Kiểm tra RegStatus của user = 0 (chưa kích hoạt)
*/
function checkUserStatus($user) {
    global $con;

    $stmtx = $con->prepare(
        "SELECT Username, RegStatus
           FROM users
          WHERE Username = ?
            AND RegStatus = 0"
    );

    $stmtx->execute([$user]);
    return $stmtx->rowCount();
}

/*
** Check Items Function
** Kiểm tra một giá trị có tồn tại trong bảng hay không.
** $select: cột cần kiểm tra (vd: Username)
** $from:   bảng (vd: users)
** $value:  giá trị (vd: Admin)
*/
function checkItem($select, $from, $value) {
    global $con;

    $statement = $con->prepare("SELECT $select FROM $from WHERE $select = ?");
    $statement->execute([$value]);

    return $statement->rowCount();
}

/*
** Title Function
** Echo tiêu đề trang nếu $pageTitle tồn tại, ngược lại echo 'Default'
*/
function getTitle() {
    global $pageTitle;

    if (isset($pageTitle)) {
        echo $pageTitle;
    } else {
        echo 'Default';
    }
}

/*
** Home Redirect Function
** $theMsg  : nội dung thông báo (HTML)
** $url     : đích chuyển (mặc định index.php hoặc HTTP_REFERER nếu có)
** $seconds : số giây trước khi chuyển
*/
function redirectHome($theMsg, $url = null, $seconds = 3) {
    if ($url === null) {
        $url  = 'index.php';
        $link = 'Homepage';
    } else {
        if (!empty($_SERVER['HTTP_REFERER'])) {
            $url  = $_SERVER['HTTP_REFERER'];
            $link = 'Previous Page';
        } else {
            $url  = 'index.php';
            $link = 'Homepage';
        }
    }

    echo $theMsg;
    echo "<div class='alert alert-info'>You Will Be Redirected to $link After $seconds Seconds.</div>";

    header("refresh:$seconds;url=$url");
    exit();
}

/*
** Count Number Of Items Function
** Đếm số dòng của một cột trong bảng
*/
function countItems($item, $table) {
    global $con;

    $stmt2 = $con->prepare("SELECT COUNT($item) FROM $table");
    $stmt2->execute();

    return $stmt2->fetchColumn();
}

/*
** Get Latest Records Function
** Lấy các bản ghi mới nhất theo cột sắp xếp
*/
function getLatest($select, $table, $order, $limit = 5) {
    global $con;

    // Lưu ý: LIMIT không bind tên cột, dự án gốc build chuỗi trực tiếp
    $getStmt = $con->prepare("SELECT $select FROM $table ORDER BY $order DESC LIMIT $limit");
    $getStmt->execute();

    return $getStmt->fetchAll();
}
