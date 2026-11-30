Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33525.1796049009315288152
 for <u-boot-amlogic@groups.io>;
 Mon, 30 Nov 2026 06:30:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@brivo.com header.s=google header.b=Yez13Ac7;
 spf=pass (domain: brivo.com, ip: 209.85.222.177, mailfrom: sanderson@brivo.com)
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949680e6d82so1095406985a.2
        for <u-boot-amlogic@groups.io>; Mon, 30 Nov 2026 06:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brivo.com; s=google; t=1796049008; x=1796653808; darn=groups.io;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q2TFzrItI7s5IIHJ/7vfopUuUZ3H8JHZyr/BiudmxNA=;
        b=Yez13Ac7lkm+R94S3u5ksauvL9As28/N2AMSvm4Pf2WEHl+Z7XTwK0ce0u2mcXkxbO
         oaqAvwGO/sVn9Xu2IiHg7lbD8vhj1TaNQsssJ+GUm5Wezs9ndnUPKVBmID4pqB98SPRb
         cCMyxNy8EWi5/cW7Q1yJEiztv4FT76vd5nZmuJMYyvlgy7t+YYBv9CNeFNb7X302jcM5
         1zO3Ayyg0pJOCAjEM/3tAbd3AHJiCO0kPkk9tVF8pCi+UgIeNRhEDhQUmZ+Y61xbj3yM
         Yk+ENT55nJaeO4B3VDKkL6Vhu5O5Ipockzb6eYm4/JeHsaqlJCPCbLXOwbRzZ4Y9nisF
         FfZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049008; x=1796653808;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2TFzrItI7s5IIHJ/7vfopUuUZ3H8JHZyr/BiudmxNA=;
        b=Aidrj5gOt0rBTgRe3DIWloNeXM4VsHSNmygBu4UowkqpeuO1BoJXFvQXPzp2gZZ17B
         J+5syiq0+nVQrp8TjluA+8k3+459gYQyQfY2siqzZovIv7EhHquhZvUQMftxhjJLqZel
         s5Z2ALmIcRzlW9tZne/zmwJ4T8/0RiPGkit3Rn8dmJdDkNw3Mgkgr/2nQL1bdZzDL6dQ
         6Tqu0lltiKiytu/BD1EXhFM5SN7P9BtxPqbRn/qSfztblsj66X4YXBRwL75y1Hw+s4cj
         yGub7OQ7pip87jGt0Ar4ZfHk/oH3GrXbRjKTlfTkKh98Lar/bEhq6Tsu/a/+2INo536y
         AsvA==
X-Forwarded-Encrypted: i=1; AL+hErGVffVwf9saZp0ag/d+0PsgWzaXLZkazyD6MajpouycjZ/nbp3GCr6JnuYRFpzQvh/F06AN2AMBuTHaxOkLuQ==@groups.io
X-Gm-Message-State: APuU4Z8kTUxG4qBQq00aka/jqgVXezGnV8TbZEYbNd0RwkbibMT1SO7N
	oSLYMjn7c/eytx0dzp24ryQCWHDF21KPbExcpACJV3l7mG9GLSNGrvPQq3QqqI+iNoIVsLqdIk/
	oYUu0HbH1JFhW5xdhnk2bu57eLUKRFky4XYkA7a7toxN6t6u/DCHzFw==
X-Gm-Gg: AZFdTZcXtw12qltTdmPgpcOXph5qxoYwHOMwWrZjcPBeQtjcjPo4RHm7LtnMwAmkZzG
	EdmsH4uw4noR6pdmf8KnyzY1bCvBeHbUWX45TLeXA6o0c4ijFYX17r04/slosBA20wJ1Ld1AIKP
	vbqRA0rNXiKB5xpa4gT70mMHWv+v7BiMLSbHs5njfBNGJsxRdzVtMLMEEOpgHEIPk4+Lgn63Kw3
	L6X0M+OWBQXUCuRL1NXlueth4UJr1a+VEzEBkP8SbpqWJnpcSThYs3hhp8sPBFYIlLOq3Y2vVnP
	ryGNkxY8gFSrVz5sl2sNPL1QaKTW8yAQyaSm1rZITpdUkoFW7+AC8gVX7COi0h2RxoaXWIhUEq8
	aesL0Nc/tb75/r5uOcpbkHcq/krvyNZDm0D/f1SgwGOuUVub98imEZ7Hsv4bm1mIu6GJGInkZ+E
	1XqSoqDIK9joeBFoY7PqhbKOdvZ5suWxkXK1EyBHps6jCV/uGAuC5Y5+/+Ny2MIquxYJ5iZtRKQ
	NEneK0rxWx9AyQcnjgO/Nk4F7FH2VdULOBP+kyctaY9rGSP6vpkBkCWfVWFOil5Q/oO6cWgHc0J
	/CMrffwilkO+6wUfOFoz7+MRLx6QEyhOpj/YA07L+923e807U2krmqoW
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr5959340985a.32.1796049008008;
        Mon, 30 Nov 2026 06:30:08 -0800 (PST)
Return-Path: <sanderson@brivo.com>
Received: from [10.200.233.210] ([71.163.254.246])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm2574407585a.35.2026.11.30.06.30.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:30:07 -0800 (PST)
Message-ID: <f23ac140-b25e-46c7-a201-5c72103751e0@brivo.com>
Date: Mon, 30 Nov 2026 09:30:02 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm: dts: meson-g12b-odroid-n2-u-boot: limit the eMMC to
 40 MHz
To: iav@iav.lv, Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Nick Xie <nick@khadas.com>
References: <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>
Content-Language: en-US
From: Sean Anderson <sanderson@brivo.com>
In-Reply-To: <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 30 Nov 2026 14:30:19 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3160



On 11/27/26 6:29 PM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> Since commit f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
> the max-frequency of 200 MHz from the Linux DT replaces the 40 MHz
> limit of the driver, and U-Boot runs the ODROID-N2 eMMC in High Speed
> mode at 52 MHz, 50 MHz after the clock divider. The meson_gx_mmc
> driver has no tuning and uses a fixed clock phase, and the defconfig
> has no HS200.
> 
> On an ODROID-N2+ with a Kingston 128 GB eMMC (Y29128) the EXT_CSD
> read-back after the bus width switch then fails with CRC errors on
> DAT0-2 and DAT5 in 8-bit mode and on DAT0-2 in 4-bit mode. U-Boot falls
> back to 1-bit, where multi-block reads fail too. At 40 MHz the same
> board runs 8-bit and a 256 MiB read matches the crc32 from Linux. The
> same module in an ODROID-N2 ran 15 of 15 starts at 40 MHz and had one
> failed session in about 120 starts at 50 MHz.
> 
> Limit the eMMC to 40 MHz again, the limit from commit 8fa0db145f6b
> ("mmc: meson_gx_mmc: reduce maximum frequency"), which is also what
> the Hardkernel U-Boot for the board uses without HS200; the ODROID-N2
> and N2+ share this DT. The limit goes into the board DT rather than
> the driver, since the DT describes the hardware.
> 
> Fixes: f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested by starting the builds with load + go from U-Boot v2026.07.
> ---
>   arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
> index a92f9e9ff13..d6cb2f3c245 100644
> --- a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
> +++ b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
> @@ -11,3 +11,7 @@
>   	status = "okay";
>   	vref-supply = <&vddao_1v8>;
>   };
> +
> +&sd_emmc_c {
> +	max-frequency = <40000000>;
> +};
> 
> ---
> base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
> change-id: 20261128-n2-emmc-40mhz-3e8fc711c743
> 
> Best regards,

Reviewed-by: Sean Anderson <sanderson@brivo.com>
