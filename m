Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43815.1796076494704929216
 for <u-boot-amlogic@groups.io>;
 Mon, 30 Nov 2026 14:08:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Rnb8HIJk;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+iav.iav.lv@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B15F7437AC;
	Mon, 30 Nov 2026 22:02:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796076131;
	b=QnieETWKJjPbgGS9if3/kBozbFShlIF/luBTw3JQ9rehLbFVU4dtLLmA5PjwmNifHlqC
	 zzKlZgPPBPdbhhhvNRD4VQzKcT5Su604kSKFs0eG5IiNxJzu0vTD406IJBN+jHTU6NVDP
	 zjExiR/E2qdsdJD7X7HYdNDp1TkH9D239o8UosfDyRvvE7XwZ60avH3bPwE9+9zRW9QPA
	 eGyCLKRGsCprOFuWBZdasqUjuubO3EB6+w12zc+IpKkJWp26CcpF5xJX7OoPiHvT1ZLyi
	 AFXGMkpR9cpW7u+uAqrpfpb6kfij0ITzgE0oTgg9BPn6eNgonJxkRMlO28ZDqkrwMxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076131;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZO7NhGx01a6cjCU/gvKZqKjQ5Ylp8OlECo2hkgcoUKk=;
	b=Man1zIFqsPAa4XKJ3u8pZVzn0c4thGnPoUt7xZhAQceWwHcWDfelRQfMqrBuiUI0D+xg
	 YJV5h8i0dTGkAYLxRMzin5jdMo4EKZfiEkZ4Pijz1nLmadVWoxjh8eUGz4okrX4neXrKo
	 eiMdjyR7EkVbeg4vkYihSxrdN6L29eUEVLEqXvO960ELk3TkdAG2p0SYd5LeU53sheJm+
	 VrAMv/fB6Dx1l+7VgR5Lmnwckxz0rxoQocVnxYffrwz5TjyYi/wQJZv5MCoKpvJxtFwZB
	 ccHR1NMVrWlXrsDunsI0JILjgOEEzD5TF4pGRTsaesFd9JgvBw/pdNdxyi+NoDuUV8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76E4D1F00898;
	Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076131;
	bh=ZO7NhGx01a6cjCU/gvKZqKjQ5Ylp8OlECo2hkgcoUKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rnb8HIJkSLERawB68EOIcXk3EWLWbX8ANnZ8oY6Vr0lk2E3Y4ykSloi13BE/9+GEF
	 ejBR6cSb2FPSgBYtHssZxkzcA+pV+L0cKoSZV2/MdDHPcL1eolFIt3vyPjAu3zAcIt
	 uoe/nNqustiOZgkAf4RR+c/3kOMNP0LGss8fg8QkAn5JHSyYyeyU4WJaWBG4W+wovT
	 Y+wn9fiWLtPVJjlpp4zbIEhG6FYv0LwrnPd4Jj71coypZYVWWAEb0qub57TdQpjMC5
	 CHn9b6iMUVZe2TNT8mzr4hNrhFphBcm3sWdJFNiHbrTuT8vkcd0Up/vW0TZ4h/sKk4
	 ShihRX5p76hcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04D184EA48;
	Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:01:46 +0000
Subject: [PATCH 2/5] arm: dts: meson-g12b-odroid-n2-u-boot: resample the eMMC input
MIME-Version: 1.0
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-2-95dbefeda608@iav.lv>
References: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
In-Reply-To: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Sean Anderson <sanderson@brivo.com>, u-boot-amlogic@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Nick Xie <nick@khadas.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2660; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=Jg2VHqyDliYUTnvbuZ9Q6t0WCOh2DQU+HxjardxYxmc=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n4LnHpy16tpMdxkH9jPc+TWzsh6vfME1zSNDcf8Jm
 Wl7jF597ihlYRDjYpAVU2SZcEjjVsaSq3/9PcwfwMxhZQIZwsDFKQAT+SnIyHBhtZBF01bjovio
 T1uWHYl+0xJxQaDq5JmLrz69T+K/33KEkeEn26vWeLPf/d9Zv8+9P8PTi7nhAt+M1wt3bRK6avd
 021pOAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:48:34 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3170

From: Igor Velkov <iav@iav.lv>

Since commit f7e3eaebd300 ("mmc: meson: Parse devicetree properties") the
max-frequency from the devicetree, 200 MHz for the ODROID-N2 eMMC,
replaces the 40 MHz limit of the driver, and high speed mode runs at
50 MHz. With core phase 180, TX phase 0 and ADJUST not written, at that
clock:

- N2+, Kingston Y29128: CRC errors in the 8-bit and 4-bit bus tests,
  fallback to 1 bit, multi-block reads fail there.
- N2, Kingston Y29128: about 120 of 121 boots passed on one day, 0 of 15
  reads of 256 MiB over 5 cold boots on another.
- N2, SanDisk SDW32G: reads and writes fail.

A clock phase does not fix all modes: on N2+ with SDW32G 8-bit high speed
mode needs TX phase = core phase + 90 degrees, and legacy mode reads fail
with that setting.

With ADJ_EN set, core phase 180 and TX phase 0, the failing ADJ_DELAY
values out of 0..19 in high speed mode (the clock divider at 50 MHz is
20) are 10 on N2 with Y29128 and with SDW32G, 9..10 on N2+ with SDW32G.
Set the delay to 4; it applies at all clock rates, including card
identification. Debug builds writing ADJUST = 0x00042000 (ADJ_EN,
ADJ_DELAY 4) passed 240 of 240 reads of 256 MiB and 80 of 80 writes of
16 MiB over 20 cold boots of four board and module pairs: N2+ with
SDW32G, N2 with Kingston Y29256, Y29128 and SDW32G.

Tested with this and the previous patch, started with "go" from an
Armbian build of U-Boot v2026.07. Reads are 256 MiB compared with a read
from that U-Boot, writes are 16 MiB read back, with CLOCK = 0x254 and
ADJUST = 0x00042000 on the eMMC each time:

- N2, SanDisk SDW32G, 3 cold boots: "MMC High Speed (52MHz)", 8-bit;
  9 of 9 reads, 3 of 3 writes.
- N2+, Kingston Y29256, 2 warm resets: "MMC High Speed (52MHz)", 8-bit;
  6 of 6 reads, 2 of 2 writes.

Linux runs these boards in HS200, and its resampling tuning sets ADJ_EN
with a delay of its own: 2 on N2 with Y29256, 0 on N2+ with SDW32G.

ODROID-N2 and N2+ run the same U-Boot build with this devicetree.

Fixes: f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
index a92f9e9ff13..d1da59563ed 100644
--- a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
+++ b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
@@ -11,3 +11,8 @@
 	status = "okay";
 	vref-supply = <&vddao_1v8>;
 };
+
+/* The driver does not tune the input resampling, use a fixed delay */
+&sd_emmc_c {
+	amlogic,adj-delay = <4>;
+};

-- 
2.43.0


