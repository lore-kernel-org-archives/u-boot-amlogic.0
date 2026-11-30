Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44220.1796076494703762290
 for <u-boot-amlogic@groups.io>;
 Mon, 30 Nov 2026 14:08:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=kc+LwfsW;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+iav.iav.lv@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69D3A44DEB;
	Mon, 30 Nov 2026 22:02:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796076134;
	b=PUpcZFtdAFkaZRsnQatO0VP/n8UeAjjJ8dwEZGCZoQRBZ3HflCU6Z+pg9d4M3w52a2y4
	 IYNkiuJkJ77w1ui6ux5i0UmAgW1Qyp+2Xd4TBAzknzVfv5vb2sc/ZX3+yAJ8AbRztWuzm
	 QJn2+PvJQ3GzNXoL9dXyrRkzcKUxN5u+MC5NmiwJMDjJ0FQSj3F006IAeghLVNNAcJ6u0
	 H2Gc+BKaX2bjoOXIgFqZ7bwvVr9BIN1ooYIGQvCsi/7JxpN+O7OFkBR3ARq+F/pSx8Ora
	 lgk3oRkvlOZ4tGUj6jHhs6qTmRlun4BEKu2846QTIQqUw5HcFIfRMQwGtWZ16BlG4Aw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076134;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F8VCUBqLdY0ugVGLFjsqJk3Sq0rpBZ0sTiOT0CyDgRs=;
	b=eY4SwHCv0YJXwVuf8jldLTcGAQXBwnX5HAuaU6Ynu7XNr5WccdIV7DVaQiEoLJtMyK5G
	 Lal52hsHDDPsGGm4SgfmK1T873MCqdjPHpeuK0tZHz5WYz6apXx6HUvRjHOTfwhhf0vZ6
	 +17chyuNq6VUYMWx8BhQh1waNk8pYJzev9rjiiRKBCZ9iHlc7J16515k1NyKVEMB/fjz7
	 RzMZg2x9pZz+LMY1vuTfc4Il+xFlILXyZvilcbEM+1DZhdsQ9PHPWB5ki/oIcmZ/00V/7
	 pKJ0a8k1ehrK3a4LmLPUWM4tx2l3yn7fFwyWRAcuFIoRYzU8atC0+BvTGZHAJho2JLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC2CF1F000C1;
	Mon, 30 Nov 2026 22:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076134;
	bh=F8VCUBqLdY0ugVGLFjsqJk3Sq0rpBZ0sTiOT0CyDgRs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kc+LwfsW9GNGfGhSNnf4FQhviPxTs4oFKHN0yCEzuVDkEm/Ab5Y+vcs2bDSlMtLPj
	 17mn15T4/rhiMdM0rAdt648a8WZAkVXXt6u0UsOAlwtBn2TEr1T340NXZmJ6BdWVF1
	 srad8wv8zvX5SF3coMDDJ3TPjwGn6rcIh+RNupzrQ0q/uTxw9tYfeZbd5L9IKOwK4g
	 Ww73M+h5mkmbuE0J6mrBUqMLHqL0rlf5dUNjvAVWkRiTd5ngK/jdQaBpiyLmwlDVin
	 MsYhnfb7ZRrHaLrgmucCyQpwugYnk+7KzTYRDFwFNAtrXTLx4yS17sHSrg6bCub/mG
	 mj7oCB02GwAjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DF754EA54;
	Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:01:49 +0000
Subject: [PATCH 5/5] arm: dts: meson-g12b-odroid-n2-u-boot: use DDR52 on the eMMC
MIME-Version: 1.0
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-5-95dbefeda608@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1780; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=0tLEoRxvK3I2/Teiryj6y9n+hSzTLaIMu+wb4XX+ROY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n0LcCycvfnzi0opTrTvNTF3P7N7l9a5tWusujUd2z
 61sOHh8O0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBELhsy/DOdpqg8p/u2+sUj
 l26yZDYkdL+7LXCB5eQlzcc7OfccqkxmZPh6gvuurXySxJIeyfcS85UfcBunmp733dit/vlOA/e
 pOewA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:48:34 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3164

From: Igor Velkov <iav@iav.lv>

Set "u-boot,mmc-ddr52" on the eMMC controller of ODROID-N2 and N2+.

In DDR52 the module clock is 100 MHz, clock divider 10. With ADJ_EN set
the failing ADJ_DELAY values are 0 on N2 with Kingston Y29128, 9 on N2
with SanDisk SDW32G and 8..9 on N2+ with SDW32G, so the delay of 4 fits
this mode too. Debug builds setting CFG_DDR and doubling the module
clock, with ADJ_DELAY 4, selected 8-bit DDR52 on all 20 cold boots of
four board and module pairs, N2+ with SDW32G and N2 with Kingston Y29256,
Y29128 and SDW32G, with no read or write errors.

Tested as in "arm: dts: meson-g12b-odroid-n2-u-boot: resample the eMMC
input", with CLOCK = 0x24a:

- N2, SanDisk SDW32G, 3 cold boots: "MMC DDR52 (52MHz)", 8-bit DDR;
  9 of 9 reads, 3 of 3 writes.
- N2+, Kingston Y29256, 2 warm resets: "MMC DDR52 (52MHz)", 8-bit DDR;
  6 of 6 reads, 2 of 2 writes.

The microSD of the N2+ (SanDisk SN256) with the same image runs in "SD
High Speed (50MHz)", 4-bit: 6 of 6 reads, 2 of 2 writes; ADJUST of its
controller reads 0.

On N2 with SDW32G a read of 256 MiB plus crc32 takes 13.8 s at 24 MHz in
the Armbian build of U-Boot v2026.07, 7.5 s in 8-bit high speed mode at
50 MHz and 4.9 s in 8-bit DDR52.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
index d1da59563ed..915dfd9f05b 100644
--- a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
+++ b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
@@ -15,4 +15,5 @@
 /* The driver does not tune the input resampling, use a fixed delay */
 &sd_emmc_c {
 	amlogic,adj-delay = <4>;
+	u-boot,mmc-ddr52;
 };

-- 
2.43.0


