Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43816.1796076494784209747
 for <u-boot-amlogic@groups.io>;
 Mon, 30 Nov 2026 14:08:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=LYjHrELW;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+iav.iav.lv@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 034B34086F;
	Mon, 30 Nov 2026 22:02:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796076126;
	b=ha57JEKtUZSwq9ZLFQbjZ+6LMrUUv4tdnZ/3m89nlfstyLyPcn/kiz4PdLgOQMZKzUvk
	 u7IQHDTTCNOSElbjcdDifn6l7xsOb/9juC9n0M9zlAAn2vB9W9V1VmqSn/Umf7mhmzg0R
	 QYdegv4Ayzcat1XVCuSsZhq0lRGFSaLYrRQ1IWU1tPqTzegZRg+Axp11OqgEU9crFAZFa
	 cneF/k7MLSDNqwfsNjvAzCxJn4WIgPJCLC34aEhVt3fkEw8FoXmW5ubWKO2OAnjjm1Kd2
	 BmMTc10WUnpZBdKzgpCfT+6oQBvq3XgozwuhP+IUBptR4suOOFkb4U8vmAi/+pYJS3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076126;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nUBgnz/EMp7Tu0oLymWWlXAAuWAzjnp5SVjrDH7i6ac=;
	b=NKDF6QhLdACx8/dqB6Qt15OsmSh/AEYKdBjJUOyVs+V2irkLBQQDTpBMknvZSzVEoS5u
	 vshjWsnFXqii+oP7yHwLUWh/EuGBBAkGUTtqN4x14bX9BNjqIYyyy46IN+NXZmsrBhfJ+
	 Qo/ct7bZZogQVl8JCRUckg+dDl3ztqQYdX+o1lsKTAm/b8Ad5KeatReNFg6d8QZXtHUI/
	 zt3vCP+2ERwsLNI+8UIIDwMS1w6aCOcYLNlHOjRPw3KXkng4TlRmRAkq642NAwtCPO1An
	 f0iTXenaxyI3pJhqA6CH+oezaufWGcByFNb6XFZfWv178T6lGzDBnNDkrtf7TYkfDqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DBC01F00899;
	Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076126;
	bh=nUBgnz/EMp7Tu0oLymWWlXAAuWAzjnp5SVjrDH7i6ac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LYjHrELWyfNrO4J9Ihx794eVUQYLNv7TusptYjkT9y6O01rTG5e0t/dc70YdT88tX
	 qxGt4Zx8gCBdHwPPwmOdwSIS9W4hQOwpqA/fLd95AzcqwlW5K0LCGQKdbGVVeTo7qJ
	 QjbFcSXjT1a0Yk2wbLAMD7roUq3r+iiSG5OFSiD0klcyoIntBDuHfWCx9wqyLCADFD
	 a6tvpgrzBN5Dsp/wzxSjMDpHctEiex1NsIYvqJ85YGS04j6WhOaOfyTQSOBi9p6Qnn
	 yt10Trb1EfCVosT16ebgbbqPj1CNalPsQk27wa/W4XfusRoZBiZCfLCQdNND9IqSyr
	 GQ3YJAXAAAOHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 27E404EA4C;
	Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:01:47 +0000
Subject: [PATCH 3/5] mmc: meson_gx_mmc: stop the clock while changing the rate
MIME-Version: 1.0
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-3-95dbefeda608@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2007; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=3gneFZ0WOPcLBd3/iI0kaalnGMnWvHtPZ5CkxaVKrzs=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n4KP6fUb72sx3OxyuUu2J3hm8iX9M190k0W7mKojY
 kr+75jaUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACbC78nIcHLP+oVHK/f12Nrw
 S3YqOb07bZ5ZybGj9GWibXcxD2OIJSPDleU3TU8/LZzx/Kukxdrfao35pX/cnpZO93A/qlYU6Mf
 PDQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:48:34 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3165

From: Igor Velkov <iav@iav.lv>

meson_mmc_config_clock() writes the CLOCK register, and ADJUST on boards
with "amlogic,adj-delay", without stopping the clock.

Set CFG_STOP_CLOCK before these writes and clear it after them.
meson_mmc_clk_set() in Linux stops the clock in the same way during the
rate change. Linux does not write ADJUST there; this driver writes it
with the clock stopped as well.

This applies to all boards and cards.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/mmc/meson_gx_mmc.c | 7 +++++++
 drivers/mmc/meson_gx_mmc.h | 1 +
 2 files changed, 8 insertions(+)

diff --git a/drivers/mmc/meson_gx_mmc.c b/drivers/mmc/meson_gx_mmc.c
index 49d16244829..9139f88c2dc 100644
--- a/drivers/mmc/meson_gx_mmc.c
+++ b/drivers/mmc/meson_gx_mmc.c
@@ -50,6 +50,7 @@ static void meson_mmc_config_clock(struct mmc *mmc)
 	struct meson_mmc_plat *pdata = mmc->priv;
 	uint32_t meson_mmc_clk = 0;
 	unsigned int clk, clk_src, clk_div;
+	u32 cfg;
 
 	if (!mmc->clock)
 		return;
@@ -88,10 +89,16 @@ static void meson_mmc_config_clock(struct mmc *mmc)
 	meson_mmc_clk |= clk_src;
 	meson_mmc_clk |= clk_div;
 
+	/* As in Linux: stop the clock while the rate changes */
+	cfg = meson_read(mmc, MESON_SD_EMMC_CFG) | CFG_STOP_CLOCK;
+	meson_write(mmc, cfg, MESON_SD_EMMC_CFG);
+
 	if (pdata->adjust)
 		meson_write(mmc, pdata->adjust, pdata->adjust_reg);
 
 	meson_write(mmc, meson_mmc_clk, MESON_SD_EMMC_CLOCK);
+
+	meson_write(mmc, cfg & ~CFG_STOP_CLOCK, MESON_SD_EMMC_CFG);
 }
 
 #if CONFIG_IS_ENABLED(DM_MMC)
diff --git a/drivers/mmc/meson_gx_mmc.h b/drivers/mmc/meson_gx_mmc.h
index 67babac123d..54d7381a0ad 100644
--- a/drivers/mmc/meson_gx_mmc.h
+++ b/drivers/mmc/meson_gx_mmc.h
@@ -54,6 +54,7 @@ enum meson_gx_mmc_compatible {
 #define   CFG_RC_CC_MASK		GENMASK(15, 12)
 #define   CFG_RC_CC_16			(4 << 12)
 #define   CFG_SDCLK_ALWAYS_ON		BIT(18)
+#define   CFG_STOP_CLOCK		BIT(22)
 #define   CFG_AUTO_CLK			BIT(23)
 
 #define MESON_SD_EMMC_STATUS		0x48

-- 
2.43.0


