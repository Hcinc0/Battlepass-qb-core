# 🎮 OnyxPass - Professional Battle Pass System for QB-Core

A complete and professional Battle Pass system for FiveM servers using the QB-Core framework that allows players to earn points through server activity and receive rewards.

**سیستم بتل پس کامل و حرفه‌ای برای سرورهای FiveM با فریمورک QB-Core که به پلیرها اجازه می‌دهد با فعالیت در سرور امتیاز کسب کنند و جایزه دریافت کنند.**

## 📋 Features

- ✅ Automatic activity tracking (driving, walking, shooting)
- ✅ Beautiful and modern UI with HTML/CSS/JavaScript
- ✅ Complete SQL database for data storage
- ✅ Reward limit system (configurable)
- ✅ Notification system
- ✅ Admin commands for management
- ✅ Full Persian support
- ✅ Optimized for high performance

**ویژگی‌ها:**
- ✅ سیستم ردیابی فعالیت خودکار (رانندگی، پیاده‌روی، تیراندازی)
- ✅ رابط کاربری زیبا و مدرن با HTML/CSS/JavaScript
- ✅ دیتابیس SQL کامل برای ذخیره اطلاعات
- ✅ محدودیت تعداد جایزه‌ها (قابل تنظیم)
- ✅ سیستم نوتیفیکیشن
- ✅ کامندهای ادمین برای مدیریت
- ✅ پشتیبانی کامل از فارسی
- ✅ بهینه‌سازی شده برای عملکرد بالا

## 🚀 Installation

### 1. Script Installation

1. Place the `onyxpass` folder in your server's `resources` folder
2. Add this line to your `server.cfg` file:
```cfg
ensure onyxpass
```

**نصب اسکریپت:**
1. فایل `onyxpass` را در پوشه `resources` سرور خود قرار دهید
2. در فایل `server.cfg` خود این خط را اضافه کنید:
```cfg
ensure onyxpass
```

### 2. Database Installation

1. Open the `database.sql` file in phpMyAdmin or any MySQL database management tool
2. Select your server's database
3. Execute all the content of the file

**نصب دیتابیس:**
1. فایل `database.sql` را در phpMyAdmin یا هر ابزار مدیریت دیتابیس MySQL باز کنید
2. دیتابیس سرور خود را انتخاب کنید
3. تمام محتوای فایل را اجرا کنید

### 3. Dependencies

This script requires the following:
- [qb-core](https://github.com/qbcore-framework/qb-core)
- [oxmysql](https://github.com/overextended/oxmysql)

**وابستگی‌ها:**
این اسکریپت به موارد زیر نیاز دارد:
- [qb-core](https://github.com/qbcore-framework/qb-core)
- [oxmysql](https://github.com/overextended/oxmysql)

## ⚙️ Configuration

All settings are located in the `config.lua` file:

**تمام تنظیمات در فایل `config.lua` قرار دارد:**

### Main Settings

```lua
Config.BattlePass = {
    -- Reward vehicle name
    RewardVehicle = 'neon', -- Vehicle name you want to give as reward
    
    -- Number of people who can receive the reward
    MaxRewardRecipients = 10, -- Maximum number of players who can receive the reward
    
    -- Points required to complete the battle pass
    RequiredPoints = 1000, -- Total points required
}
```

**تنظیمات اصلی:**
```lua
Config.BattlePass = {
    -- نام ماشین جایزه
    RewardVehicle = 'neon', -- اسم ماشین که می‌خواهید جایزه بدهید
    
    -- تعداد افرادی که می‌توانند جایزه را دریافت کنند
    MaxRewardRecipients = 10, -- حداکثر تعداد پلیرهایی که می‌توانند جایزه بگیرند
    
    -- امتیاز مورد نیاز برای تکمیل بتل پس
    RequiredPoints = 1000, -- امتیاز کل مورد نیاز
}
```

### Activity Settings

You can enable/disable different activities and change their point values:

**می‌توانید فعالیت‌های مختلف را فعال/غیرفعال کنید و امتیاز آنها را تغییر دهید:**

```lua
Config.Activities = {
    ['driving'] = {
        enabled = true,
        points = 1,
        description = 'Driving'
    },
    ['walking'] = {
        enabled = true,
        points = 0.5,
        description = 'Walking'
    },
    ['shooting'] = {
        enabled = true,
        points = 2,
        description = 'Shooting'
    }
}
```

```lua
Config.Activities = {
    ['driving'] = {
        enabled = true,
        points = 1,
        description = 'رانندگی'
    },
    ['walking'] = {
        enabled = true,
        points = 0.5,
        description = 'پیاده‌روی'
    },
    ['shooting'] = {
        enabled = true,
        points = 2,
        description = 'تیراندازی'
    }
}
```

### Reward Settings

**تنظیمات جایزه:**

```lua
Config.BattlePass.Reward = {
    vehicle = 'neon', -- Vehicle model
    vehicleProps = {
        modEngine = 3,
        modBrakes = 2,
        modTransmission = 2,
        modSuspension = 3,
        modTurbo = true,
        plate = 'BATTLEPASS',
        fuelLevel = 100.0,
        dirtLevel = 0.0
    },
    items = {
        -- You can add additional items
        -- {item = 'lockpick', amount = 5},
        -- {item = 'money', amount = 50000}
    }
}
```

```lua
Config.BattlePass.Reward = {
    vehicle = 'neon', -- مدل ماشین
    vehicleProps = {
        modEngine = 3,
        modBrakes = 2,
        modTransmission = 2,
        modSuspension = 3,
        modTurbo = true,
        plate = 'BATTLEPASS',
        fuelLevel = 100.0,
        dirtLevel = 0.0
    },
    items = {
        -- می‌توانید آیتم‌های اضافی اضافه کنید
        -- {item = 'lockpick', amount = 5},
        -- {item = 'money', amount = 50000}
    }
}
```

## 🎮 Usage

### Player Commands

- `/battlepass` - Open the Battle Pass UI
- `/claimreward` - Claim reward (after completing the battle pass)
- `/togglebattlepass` - Show/hide UI in HUD

**کامندهای پلیر:**
- `/battlepass` - باز کردن رابط کاربری بتل پس
- `/claimreward` - دریافت جایزه (پس از تکمیل بتل پس)
- `/togglebattlepass` - نمایش/مخفی کردن UI در HUD

### Admin Commands

- `/battlepass` - Check Battle Pass progress
- `/setbattlepass [id] [points]` - Set player points (requires admin permission)

**کامندهای ادمین:**
- `/battlepass` - بررسی پیشرفت بتل پس
- `/setbattlepass [id] [points]` - تنظیم امتیاز پلیر (نیاز به دسترسی ادمین)

## 📊 How It Works

1. **Activity Tracking**: The system automatically tracks player activities:
   - Driving: Every time the player gets in a vehicle
   - Walking: Every 30 seconds when the player moves on foot
   - Shooting: Every time the player shoots

2. **Earning Points**: Players earn points by performing activities

3. **Completing Battle Pass**: When a player's points reach the required amount, the battle pass is completed

4. **Claiming Reward**: The player can claim their reward (as long as the reward limit hasn't been reached)

**نحوه کار:**
1. **ردیابی فعالیت**: سیستم به صورت خودکار فعالیت‌های پلیر را ردیابی می‌کند:
   - رانندگی: هر بار که پلیر سوار ماشین می‌شود
   - پیاده‌روی: هر 30 ثانیه که پلیر پیاده حرکت می‌کند
   - تیراندازی: هر بار که پلیر تیراندازی می‌کند

2. **کسب امتیاز**: پلیرها با انجام فعالیت‌ها امتیاز کسب می‌کنند

3. **تکمیل بتل پس**: وقتی امتیاز پلیر به حد مورد نیاز برسد، بتل پس تکمیل می‌شود

4. **دریافت جایزه**: پلیر می‌تواند جایزه خود را دریافت کند (تا زمانی که تعداد جایزه‌ها به حد نصاب نرسیده باشد)

## 🗄️ Database Structure

### `battlepass_progress` Table
- `id`: Unique identifier
- `citizenid`: Player's citizen ID
- `points`: Current points
- `completed`: Completion status (0 or 1)
- `reward_received`: Reward received status (0 or 1)
- `last_activity`: Last activity timestamp
- `created_at`: Creation date

**جدول `battlepass_progress`:**
- `id`: شناسه یکتا
- `citizenid`: شناسه شهروندی پلیر
- `points`: امتیاز فعلی
- `completed`: وضعیت تکمیل (0 یا 1)
- `reward_received`: وضعیت دریافت جایزه (0 یا 1)
- `last_activity`: آخرین فعالیت
- `created_at`: تاریخ ایجاد

### `battlepass_rewards` Table
- `id`: Unique identifier
- `citizenid`: Player's citizen ID
- `vehicle_model`: Received vehicle model
- `received_at`: Receipt date

**جدول `battlepass_rewards`:**
- `id`: شناسه یکتا
- `citizenid`: شناسه شهروندی پلیر
- `vehicle_model`: مدل ماشین دریافت شده
- `received_at`: تاریخ دریافت

## 🔧 Customization

### Changing Reward Vehicle

In the `config.lua` file:
```lua
Config.BattlePass.RewardVehicle = 'neon' -- Change the vehicle model name
Config.BattlePass.Reward.vehicle = 'neon' -- Change this as well
```

**تغییر ماشین جایزه:**

در فایل `config.lua`:
```lua
Config.BattlePass.RewardVehicle = 'neon' -- نام مدل ماشین را تغییر دهید
Config.BattlePass.Reward.vehicle = 'neon' -- این را هم تغییر دهید
```

### Changing Reward Count

```lua
Config.BattlePass.MaxRewardRecipients = 10 -- Change the number
```

**تغییر تعداد جایزه‌ها:**

```lua
Config.BattlePass.MaxRewardRecipients = 10 -- تعداد را تغییر دهید
```

### Changing Required Points

```lua
Config.BattlePass.RequiredPoints = 1000 -- Change the points
```

**تغییر امتیاز مورد نیاز:**

```lua
Config.BattlePass.RequiredPoints = 1000 -- امتیاز را تغییر دهید
```

### Adding New Activity

In the `config.lua` file:
```lua
Config.Activities['new_activity'] = {
    enabled = true,
    points = 5,
    description = 'New Activity'
}
```

Then add the tracking logic in the `client/main.lua` file.

**اضافه کردن فعالیت جدید:**

در فایل `config.lua`:
```lua
Config.Activities['new_activity'] = {
    enabled = true,
    points = 5,
    description = 'فعالیت جدید'
}
```

سپس در فایل `client/main.lua` منطق ردیابی را اضافه کنید.

## 🐛 Troubleshooting

### Issue: Database not working
- Make sure `oxmysql` is installed and active
- Make sure you've executed the `database.sql` file

**مشکل: دیتابیس کار نمی‌کند**
- مطمئن شوید که `oxmysql` نصب و فعال است
- فایل `database.sql` را اجرا کرده باشید

### Issue: Reward not being given
- Check that the `player_vehicles` table exists in the database
- Check server logs

**مشکل: جایزه داده نمی‌شود**
- بررسی کنید که جدول `player_vehicles` در دیتابیس وجود دارد
- لاگ‌های سرور را بررسی کنید

### Issue: UI not opening
- Make sure HTML files are present in the `html` folder
- Check browser console (F12) for errors

**مشکل: UI باز نمی‌شود**
- مطمئن شوید که فایل‌های HTML در پوشه `html` موجود هستند
- کنسول مرورگر (F12) را برای خطاها بررسی کنید

## 📝 Version Changes

### Version 1.0.0
- Initial release
- Activity tracking system
- Complete UI
- Reward system
- Reward limit system

**نسخه 1.0.0:**
- انتشار اولیه
- سیستم ردیابی فعالیت
- رابط کاربری کامل
- سیستم جایزه‌دهی
- محدودیت تعداد جایزه‌ها

## 👥 Support

**Creator:** Hcinco (Hesam)

For issues and questions, you can contact the developer.

**پشتیبانی:**

**سازنده:** Hcinco (Hesam)

برای مشکلات و سوالات، می‌توانید با سازنده تماس بگیرید.

## 📄 License

This script is free for personal and commercial use.

**لایسنس:**

این اسکریپت برای استفاده شخصی و تجاری آزاد است.

---


