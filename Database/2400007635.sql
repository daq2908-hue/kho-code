-- Bật Vị | Dương Anh Quân | 2400007635
-- Kết nối localhost bằng Windows Authentication. Chạy toàn bộ một lần.
USE [master];
GO
SET NOCOUNT ON;
IF DB_ID(N'2400007635') IS NOT NULL
    THROW 50001, N'Đã có database 2400007635. Dừng để bảo toàn dữ liệu.', 1;
EXEC(N'CREATE DATABASE [2400007635]');
EXEC [2400007635].sys.sp_executesql N'
SET XACT_ABORT ON;
BEGIN TRANSACTION;
CREATE TABLE dbo.Tastes(Id int PRIMARY KEY,Name nvarchar(40) NOT NULL UNIQUE);
CREATE TABLE dbo.Drinks(
    Id int PRIMARY KEY, TasteId int NOT NULL REFERENCES dbo.Tastes(Id),
    Name nvarchar(100) NOT NULL UNIQUE, Description nvarchar(600) NOT NULL,
    Price int NOT NULL CHECK(Price>0),Photo varchar(80) NOT NULL UNIQUE,Active bit NOT NULL DEFAULT 1
);
CREATE TABLE dbo.Customers(
    Id int IDENTITY PRIMARY KEY, FullName nvarchar(80) NOT NULL,
    Email nvarchar(254) NOT NULL UNIQUE, PasswordHash varchar(200) NOT NULL
);
CREATE TABLE dbo.Orders(
    Id int IDENTITY PRIMARY KEY, CustomerId int NOT NULL REFERENCES dbo.Customers(Id),
    CreatedUtc datetime2 NOT NULL, RequestId uniqueidentifier NOT NULL,
    Total int NOT NULL CHECK(Total>0), UNIQUE(CustomerId, RequestId)
);
CREATE TABLE dbo.OrderLines(
    Id int IDENTITY PRIMARY KEY, OrderId int NOT NULL REFERENCES dbo.Orders(Id),
    DrinkId int NOT NULL REFERENCES dbo.Drinks(Id), DrinkName nvarchar(100) NOT NULL,
    Quantity int NOT NULL CHECK(Quantity BETWEEN 1 AND 99),
    UnitPrice int NOT NULL CHECK(UnitPrice>0), UNIQUE(OrderId, DrinkId)
);
INSERT dbo.Tastes VALUES (1,N''Trân châu''),(2,N''Sữa trái cây''),(3,N''Kem & trà'');
INSERT dbo.Drinks(Id,TasteId,Name,Description,Price,Photo) VALUES
(1,1,N''Trà sữa Thái đỏ'',N''Trà Thái đỏ ủ đậm, quyện sữa đặc cho sắc cam hổ phách. Hút một ngụm gặp ngay những viên trân châu đen dai mềm.'',34000,''vi-1.jpg''),
(2,1,N''Trà sữa Thái xanh'',N''Vị trà xanh Thái thoảng hương lá dứa, dịu lại với sữa và đá lạnh. Trân châu mềm làm ly trà thêm vui miệng.'',34000,''vi-2.jpg''),
(3,1,N''Trà sữa trân châu đen'',N''Hồng trà pha sữa vừa béo, thêm trân châu đen. Vị trà vẫn rõ sau khi đá tan dần.'',32000,''vi-3.jpg''),
(4,1,N''Trà sữa đường nâu'',N''Đường nâu áo quanh trân châu, để lại vệt caramel bên thành ly. Khuấy đều để vị ngọt hòa vào trà sữa.'',36000,''vi-4.jpg''),
(5,1,N''Trà sữa ô long mật ong'',N''Ô long thơm nhẹ, nhấn chút mật ong và một phần trân châu. Hợp với bạn thích hậu trà kéo dài.'',37000,''vi-5.jpg''),
(6,1,N''Trà sữa cacao'',N''Cacao hơi đắng cân lại vị sữa ngọt. Lớp trân châu dưới đáy ly thấm chút hương trà.'',38000,''vi-6.jpg''),
(7,2,N''Trà sữa xoài'',N''Xoài chín làm trà sữa sánh và thơm hơn. Vị chua nhẹ ở cuối ngụm giúp ly trà bớt ngấy.'',36000,''vi-7.jpg''),
(8,2,N''Trà sữa cam'',N''Hương vỏ cam thoảng qua lớp sữa béo dịu. Khuấy đều trước khi uống để cảm nhận vị trà và cam cùng lúc.'',38000,''vi-8.jpg''),
(9,2,N''Trà sữa dứa'',N''Dứa thơm và chua thanh, kết hợp nền trà sữa nhẹ. Một lựa chọn mát dịu cho buổi trưa.'',37000,''vi-9.jpg''),
(10,2,N''Trà sữa dâu tằm'',N''Dâu tằm tạo màu hồng tím và chút chua đặc trưng. Sữa làm dịu vị quả, để lại hậu trà nhẹ.'',39000,''vi-10.jpg''),
(11,2,N''Trà sữa chuối'',N''Chuối chín và sữa mang đến độ sánh tự nhiên. Hương trà thoảng nhẹ phía sau vị chuối.'',35000,''vi-11.jpg''),
(12,2,N''Trà sữa đào trắng'',N''Đào trắng thanh ngọt trên nền trà sữa dịu. Ướp lạnh để hương đào rõ hơn.'',37000,''vi-12.jpg''),
(13,3,N''Trà sữa kem phô mai'',N''Lớp kem phô mai mịn, béo và hơi mằn mặn phủ lên trà sữa. Nhấp từ miệng ly để thử cả hai lớp.'',41000,''vi-13.jpg''),
(14,3,N''Trà sữa kem dừa'',N''Kem dừa thơm nằm trên trà sữa mát lạnh. Để kem tan chậm cho vị dừa đậm dần.'',39000,''vi-14.jpg''),
(15,3,N''Trà sữa kem mặn'',N''Vị muối nhẹ trong kem làm nổi vị ngọt của trà sữa. Thử ngụm đầu khi hai lớp vẫn còn tách biệt.'',40000,''vi-15.jpg''),
(16,3,N''Trà tắc'',N''Tắc chua dịu và thơm vỏ, pha cùng trà lạnh. Ly trà không sữa với hậu vị thanh.'',29000,''vi-16.jpg''),
(17,3,N''Trà dứa'',N''Dứa vàng ngọt chua kết hợp trà ủ lạnh. Không thêm sữa để giữ hương quả chín.'',34000,''vi-17.jpg''),
(18,3,N''Trà cam'',N''Trà màu hổ phách cùng cam tươi, thêm đá cho vị chua ngọt cân bằng. Món không sữa.'',32000,''vi-18.jpg'');
COMMIT;
SELECT DB_NAME() AS DatabaseName, COUNT(*) AS Drinks, COUNT(DISTINCT TasteId) AS GroupsCount FROM dbo.Drinks;
';
