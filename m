Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43827.1796076536895310400
 for <u-boot-amlogic@groups.io>;
 Mon, 30 Nov 2026 14:08:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=VqaT4Riu;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+iav.iav.lv@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 655E160D01;
	Mon, 30 Nov 2026 22:02:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796076120;
	b=V3cbh47nCssVfct+iESyGsjUNjAoYgatjQW2gzHEbVhA3ALxbLCsR0/BDusCP+/2+yK1
	 2YiGq2VCZngS59BBI1OIeBYcyBWjio+adECrOJPAZ8/iCjzppqeQmdkZfghS6NmTYuSpC
	 Vywvua9LxsqaAQjQrhkVGHGxd2/GQALXsDgp/t6vC5vjvZtv2JH2XFtDNOdv8PFKGp+fP
	 dGGKSmz2I/nhiqkDZytip8+DHJ384ojKzSi7m3QIzX/MZjBsjnqaqZ5eQ9iABfyug75GI
	 nNaSVnqwTlC1fnPQwQ5BYiODtrM6B4alPnB3mX0GYiySfxgfmbdS5NzjA5ZCIc5XeVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076120;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cR1V1RG0a4bqUxWSwGE/u4ngWSaFP+QB6rfkME92NX8=;
	b=sQo0QAp5nIgTj0F2buJPSqHGHUvRmEj+1HtxyX93Pnd18YCPrfJsCKtuJvfq2Y8UmjOs
	 GLQhdEeOpfOP9NSgquu1NzKKjfl27LL1wH9wIRVTzpK8qBAy0WtRBBYoNEopJC650SJ6W
	 2P+j+D6SWMG65F9TjyCwdNpISt5zD0VQkr/38D4tkgqz41aPl11etoj0wJOYjeRCT2E2B
	 aPmgyWupuZH2ewt3doVCiYPCTWmtnWR5cZeHXnKIIN83QIyRJaIgrRdoOxl3CxV3tO8Uh
	 5JjoDDtTH71ZIrM1c5YZ+6B9HATFZUrUxGCNLwmQN4AJ789IdZ5egkFPrF2I/Er9efw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B21B1F000C1;
	Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076120;
	bh=cR1V1RG0a4bqUxWSwGE/u4ngWSaFP+QB6rfkME92NX8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VqaT4RiultEbd+xbDKYPdRRp6OL2ZocSHCIrnA/khsmu68xX7mLeooGROQrGbq/lI
	 Ob0kaMSr/IsAAkvgSoX3wAU4bPV4MCmFzxAaN5+y1coXQuJEMjxstV2sMRb/G3kVUz
	 1D0RfcgvHO/SADcarGK2IfwbCMVxgJfdJFWUp4+To/aj/63gXE8aWe5XI3KUQhA7US
	 Lxf78fmEYK15aCbF4XWfoaRGiByLVvxUQB36CPsJyv3D7CkZfiv6pJapH7JS+y6cxC
	 PxlkZmMuRCnfJdawYSHtyAH2ZDtKkbF7aA1X+JtSHJU3mRoyQbIHpZh4WN/x7Hp3K1
	 dB+S/aMt2IMvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC9AA4EA0E;
	Mon, 30 Nov 2026 22:01:57 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/5] mmc: meson_gx_mmc: resample and DDR52 for the ODROID-N2 eMMC
Date: Mon, 30 Nov 2026 22:01:44 +0000
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAEjyDWsC/x3MQQqAIBBA0avErBtQM4OuEi3MmWqCLBQiiO6et
 HyL/x/InIQz9NUDiS/JcsQCXVcQVh8XRqFiMMo4rRuF0SDve0BPGxKl1qClEGzTsZush9KdiWe
 5/+cwvu8H+PlsaGMAAAA=
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Sean Anderson <sanderson@brivo.com>, u-boot-amlogic@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Nick Xie <nick@khadas.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2303; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=W5nfhy1KR075jK54Dbvijp+kzm3FNdN1Svi4trPe9/A=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n4IOuc1cunjhLz+5dd8mKLwxmB4yvy6OXzKA8eN9h
 s5HpnbGHaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAi2aKMDHuyp6S+n9ggx3dE
 0JRhrcVWY1ndPQfzL/JWTlxtutLiLhsjw28xI9XGmuZkttZfD/2KVKbs7g2sty68GJG88Nzb+wu
 f8gEA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:48:34 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3166

Since commit f7e3eaebd300 ("mmc: meson: Parse devicetree properties") the
eMMC clock of ODROID-N2 and N2+ in high speed mode is 50 MHz instead of
40 MHz. With core phase 180, TX phase 0 and ADJUST reading 0 (no input
resampling), the N2+ falls back to a 1-bit bus and reads on the N2 are
intermittent.

Patches 1 and 2 add a U-Boot-only "amlogic,adj-delay" property for the
input resampling delay and set it on the N2 eMMC. They fix a regression
of v2027.01: f7e3eaebd300 went in for v2027.01-rc1. The delay is set per
board and not as a SoC default because it is tested only on N2 and N2+.
HS200 with tuning, as Linux uses on these boards, is not available: the
driver has no tuning.

Patch 3 stops the clock while the rate changes, as Linux does. Patches 4
and 5 let a board opt in to DDR52, which the MMC core already tries first
when the node has "mmc-ddr-1_8v", and enable it on the N2 eMMC. Patches 3
to 5 are not fixes and can wait for next.

On N2 with a SanDisk SDW32G a read of 256 MiB plus crc32 takes 13.8 s at
24 MHz in the Armbian build of U-Boot v2026.07, 7.5 s in high speed mode
at 50 MHz and 4.9 s in DDR52.

This replaces "arm: dts: meson-g12b-odroid-n2-u-boot: limit the eMMC to
40 MHz" <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv>, which capped
the clock instead of moving the sampling point.

The bus speed matters to us because we copy, back up and deploy whole
partition images of 1-3 GB with U-Boot.

---
Igor Velkov (5):
      mmc: meson_gx_mmc: add the amlogic,adj-delay property
      arm: dts: meson-g12b-odroid-n2-u-boot: resample the eMMC input
      mmc: meson_gx_mmc: stop the clock while changing the rate
      mmc: meson_gx_mmc: support DDR52 on boards that ask for it
      arm: dts: meson-g12b-odroid-n2-u-boot: use DDR52 on the eMMC

 arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi      |  6 +++
 .../mmc/amlogic,meson-gx-mmc.txt                   | 26 +++++++++++
 drivers/mmc/meson_gx_mmc.c                         | 53 ++++++++++++++++++++--
 drivers/mmc/meson_gx_mmc.h                         | 10 ++++
 4 files changed, 90 insertions(+), 5 deletions(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261130-n2-emmc-adj-ddr52-4dcc437e6b4a

Best regards,
-- 
Igor Velkov <iav@iav.lv>


