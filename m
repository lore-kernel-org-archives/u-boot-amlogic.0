Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6773.1795822169107993827
 for <u-boot-amlogic@groups.io>;
 Fri, 27 Nov 2026 15:29:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=mUl1ZVJY;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+iav.iav.lv@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 042006013B;
	Fri, 27 Nov 2026 23:29:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795822167;
	b=Hn1hPNZIc8Ya32/B64kdlQzReupxsltnd3CGnFC9GauDuBed06BPRAA7oXy1Fzq0X830
	 AtI1aEqvpsQcdkE2OhPuww6teFZMGZGAiU3xKqPkwrXVHk9fFktohqCVfseMurCrX7ndF
	 OTEMUQJZa35HSmnZgmWn98/q8o5BkrQf4v0Yed3i0hHpo4b23UgkmduslEVVl8sWOBqYT
	 /fUb702ONgl8EUYUrOVv9tEm695deiXnd12poNwEXQ54qOkAvuNcwbpwKx92uPWY7p7XP
	 697q7T5U/SLxsPfk5Z/CP/ISA5hBQsy23yNzaLyo2NfHlP9weVh4VO3Tj3nyrEo/0Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795822167;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=U0MxB/X9dac5fzJfprVWkDwEoVZuVhO5L0PDhTER49w=;
	b=oRvIaomj4Hg76/rk559cBZScDctM00+P/IvmiuPBlMZFJNexCOQMtLnktTNjsbpwUkGm
	 j2PPIeYPh6Yiv/A0so0fqWokLytRkf7AtOFuP0nKlUILMgJUXJecSR7DvKrmO2Lxj0QFz
	 ESoMgpnKMDpOZpsa8sSHxi3GwVHfETL6BV6ZkEeUpaypKNEFxppe8LhGlNPXmaOCENzK+
	 fY8KSpkQg/2pbujGuY0z/sJxQeyqDMMajaDr1/f6pA8DDbnYokmOsbid2W2ifu31TTWod
	 CCatg3BbZuiDGpDcybL+q2+4+klIq8qEjeZ4mlWgeWiuAihguQtXm+UXV3iQ/s5HrPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9AE941F00899;
	Fri, 27 Nov 2026 23:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795822167;
	bh=U0MxB/X9dac5fzJfprVWkDwEoVZuVhO5L0PDhTER49w=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mUl1ZVJY+qnLBpwmnYkvNNoU/snN9BvHqjtYbIrs5MKjzK+SyCii7v24xPl5SyjmG
	 4g7+ge/DytYRkqENXiwEVx7Nf+544LV9HKO0SMn69QMns2uNauI4GXZCwx6WiEH7ls
	 4l1Iuf6CEY/FAZiW6/Yh8lQBNkQRiO7ssCxrLaQwkCyo/s/x+scucc0+nDL9h5ZfhQ
	 VDs/w1BxNGipRT5CLOFFsST+3I0SPgrIzvhKetXjxBbfbKham9Pg+WlcE95l0mOgCQ
	 sGqtnsXHG5Rm0L0FnRT82lPxYuTIZAyEpBjKtdvp5ApQuiVH9lbGQs5OF68qP1Q9ix
	 CK9Uv8hATg+fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A6224DE75;
	Fri, 27 Nov 2026 23:29:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sat, 28 Nov 2026 01:29:18 +0200
Subject: [PATCH] arm: dts: meson-g12b-odroid-n2-u-boot: limit the eMMC to 40 MHz
MIME-Version: 1.0
Message-Id: <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>
X-B4-Tracking: v=1; b=H4sIAE0SCmsC/x3MQQqAIBBA0avErBtoVDK6SrQIm3IWWihEJN09a
 fkW/xfInIQzjE2BxJdkOWIFtQ04v8SdUdZqUJ3qidSAUSGH4NB0wT+oedicJXLWaKjNmXiT+/9
 N8/t+sV22IV8AAAA=
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Sean Anderson <sanderson@brivo.com>, u-boot-amlogic@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Nick Xie <nick@khadas.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1977; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=zSkjLbhWCVDhiJZZwds1KL7JCuIcaS4Ezoeg897SLYs=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlcQv6f9x67foVvz/UXbOtk1z/wmC+lJrr/nj4vR6NlK
 u/1I/PtO0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEQj4wMmzI67B8tNHen81w
 wZX9E6Ye+HHq/8UGeaXAjB0i7h0bp2YxMvxNVBJismuTr7vbE35a1sn4/6L1qhEela58pQXdS5R
 mMgEA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 30 Nov 2026 16:34:02 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3163

From: Igor Velkov <iav@iav.lv>

Since commit f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
the max-frequency of 200 MHz from the Linux DT replaces the 40 MHz
limit of the driver, and U-Boot runs the ODROID-N2 eMMC in High Speed
mode at 52 MHz, 50 MHz after the clock divider. The meson_gx_mmc
driver has no tuning and uses a fixed clock phase, and the defconfig
has no HS200.

On an ODROID-N2+ with a Kingston 128 GB eMMC (Y29128) the EXT_CSD
read-back after the bus width switch then fails with CRC errors on
DAT0-2 and DAT5 in 8-bit mode and on DAT0-2 in 4-bit mode. U-Boot falls
back to 1-bit, where multi-block reads fail too. At 40 MHz the same
board runs 8-bit and a 256 MiB read matches the crc32 from Linux. The
same module in an ODROID-N2 ran 15 of 15 starts at 40 MHz and had one
failed session in about 120 starts at 50 MHz.

Limit the eMMC to 40 MHz again, the limit from commit 8fa0db145f6b
("mmc: meson_gx_mmc: reduce maximum frequency"), which is also what
the Hardkernel U-Boot for the board uses without HS200; the ODROID-N2
and N2+ share this DT. The limit goes into the board DT rather than
the driver, since the DT describes the hardware.

Fixes: f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
Tested by starting the builds with load + go from U-Boot v2026.07.
---
 arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
index a92f9e9ff13..d6cb2f3c245 100644
--- a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
+++ b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
@@ -11,3 +11,7 @@
 	status = "okay";
 	vref-supply = <&vddao_1v8>;
 };
+
+&sd_emmc_c {
+	max-frequency = <40000000>;
+};

---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261128-n2-emmc-40mhz-3e8fc711c743

Best regards,
-- 
Igor Velkov <iav@iav.lv>


