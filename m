Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33338.1796207624741777769
 for <u-boot-amlogic@groups.io>;
 Wed, 02 Dec 2026 02:33:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amarulasolutions.com header.s=google header.b=bKcxOj1T;
 spf=pass (domain: amarulasolutions.com, ip: 209.85.218.51, mailfrom: dario.binacchi@amarulasolutions.com)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso2226085266b.0
        for <u-boot-amlogic@groups.io>; Wed, 02 Dec 2026 02:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207623; x=1796812423; darn=groups.io;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u0n+YNFcmMyOeqNS629GEoFYUxyDiF7wnnMtBbUZqLM=;
        b=bKcxOj1Tdl9lDQP4tGHNZ6p5O7my13E26ulGK3t7srjAaIt5muVdMROtppohAWgoqD
         7tAMW0BhMbjXtZZlgBQiIejFG6Yu5nVoZCXSYGlk/KtGczVUs8wnYIR67xjsU6rXrx3K
         EHrmfO6DyquBR+tDL4orQ3nkSUI38maTXD6IM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207623; x=1796812423;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u0n+YNFcmMyOeqNS629GEoFYUxyDiF7wnnMtBbUZqLM=;
        b=NCuyj0A/4oSewqLM6QhJ8/FsWRj3bxQZCr6MtoTrTEGvumWjUvq59NAcfoQEpsCuxZ
         Dbkjx9L3X+2hpOLxQqs3vsGDxRoqrd8dIDcqVUcJpt1CITRLq5S5pwsJkrDgUKg7FPPD
         WIe0CbLF/J7DnxTBv8IlXmwP7g2KpgPn2CiPpLLXHbBV7AyLoUI+WEcuS7xWjGaSPpmE
         hBTRD3pC6gAVAgr0HQ9+OF6CDOQAhmRvqxsueVTxOGp1E308Wu6qxbyXIAgzgT5RIV4T
         6mTwSvMVcdPlSnTaE2qxrtPbPALhG6yuEwBpNa4AtlAUAAuXw9qEv1fZiKcBKmXJK4x+
         9RRg==
X-Forwarded-Encrypted: i=1; AL+hErEasPCJw+vaXBUn587HbE+8keiTTIWdsb0k9u5anYV+81QU/oOWjCvTO0dhRVmfFNfh7eQ38hv3FokIB1qhiQ==@groups.io
X-Gm-Message-State: APuU4Z8ihSepWnaVRLk7HtOTJS+OrLNHoF5tfzHgYeWWhoE6FOiR832z
	PcfdMALwU7gPoAQy/BqjSIPXyHKou5zbIxDP9aT0MeJb1QCwsl8J6FK358O0YzMDKRjWFawLW2O
	dAAYJ
X-Gm-Gg: AZFdTZc9LyRgZVsI0juaAwXHQUuP5jHjyqewcmdDbglRyBKnd7PLKqt6roFQPLYR+u4
	pCRWhD4Xwwve4v0KQwd40IjA2aVibDDDJHTTdVt5M2CvrEO/y1Am0sV3QvnLE3R5OSAIw/9lSrS
	BmWHaR2yNLcWsS7hqjcJtF8D5FZcfkzehaA+3INdkMxOz+iHCjm+rKivbayD79HTs8dKyPRBYjK
	LxHc4BBaZ5o+RCESJpQH4WgaXxhAoRSIjnQe/uWePyHLhCnx/3kbOXWQmz/hVhF4haakSdFBqo5
	pbgLaQWNWYQP/gmYtoyI47uZ9lyJNjzJ0qJwWCRyGM4j1jivhSyQ1kKzb5cXvN5v8zvStyuCyxA
	3MfR+88vEPnMVfgh1578bmqabQOr6c/CkvA+588TFitrYr78rJn/mTuUN1ZSH0fBq9wSpo98VIy
	Ki1cdb3E4fN7L8TFxKmoCzdtVpiIlKu/nRsA4BtndWxvMC2Ufc7Vcm4ICcOpbHHubUJb/Alpp4o
	5SNGggvA1A4uhTQ0r/66paQyJXkEDZL59YeDy5rfN3DuSJb/38rHi2GlZdcFEv30HZv8xlnMXsc
	uhDcZwKN55RrzxC5lVYr15prTN/P6DS8/E8BCjDPWeTEONzRm60BPEx7qvx88SCdauoYauA9MCH
	l0opYM+RRuvowA/CfROJh
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr310779525e9.8.1796207272155;
        Wed, 02 Dec 2026 02:27:52 -0800 (PST)
Return-Path: <dario.binacchi@amarulasolutions.com>
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:27:51 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	simon.holesch@bshg.com,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Valeriy.Yatsenko@bshg.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	michael@amarulasolutions.com,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Liu Ying <victor.liu@nxp.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <narmstrong@baylibre.com>,
	=?UTF-8?q?Guido=20G=C3=BCnther?= <agx@sigxcpu.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Vinod Koul <vkoul@kernel.org>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Joe Hershberger <joe.hershberger@ni.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Tom Rini <trini@konsulko.com>,
	u-boot-amlogic@groups.io
Subject: [PATCH v3 17/26] phy: dphy: Correct clk_pre parameter
Date: Wed,  2 Dec 2026 11:26:28 +0100
Message-ID: <20261202102716.572884-18-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:48:44 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3171
Content-Type: text/plain; charset="utf-8"

From: Michael Trimarchi <michael@amarulasolutions.com>

Upstream linux commit 9a8406ba1a9a29.

The D-PHY specification (v1.2) explicitly mentions that the T-CLK-PRE
parameter's unit is Unit Interval(UI) and the minimum value is 8.  Also,
kernel doc of the 'clk_pre' member of struct phy_configure_opts_mipi_dphy
mentions that it should be in UI.  However, the dphy core driver wrongly
sets 'clk_pre' to 8000, which seems to hint that it's in picoseconds.

So, let's fix the dphy core driver to correctly reflect the T-CLK-PRE
parameter's minimum value according to the D-PHY specification.

I'm assuming that all impacted custom drivers shall program values in
TxByteClkHS cycles into hardware for the T-CLK-PRE parameter.  The D-PHY
specification mentions that the frequency of TxByteClkHS is exactly 1/8
the High-Speed(HS) bit rate(each HS bit consumes one UI).  So, relevant
custom driver code is changed to program those values as
DIV_ROUND_UP(cfg->clk_pre, BITS_PER_BYTE), then.

Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq EVK.
Help is needed to test with other i.MX8mq, Meson and Rockchip platforms,
as I don't have the hardwares.

Tested-by: Liu Ying <victor.liu@nxp.com> # RM67191 DSI panel on i.MX8mq EVK
Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
Reviewed-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg-mipi-dphy.c
Tested-by: Neil Armstrong <narmstrong@baylibre.com> # for phy-meson-axg-mipi-dphy.c
Tested-by: Guido Günther <agx@sigxcpu.org> # Librem 5 (imx8mq) with it's rather picky panel
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Liu Ying <victor.liu@nxp.com>
Link: https://lore.kernel.org/r/20220124024007.1465018-1-victor.liu@nxp.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/phy/meson-axg-mipi-dphy.c | 2 +-
 drivers/phy/phy-core-mipi-dphy.c  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/meson-axg-mipi-dphy.c b/drivers/phy/meson-axg-mipi-dphy.c
index 3f89de19970b..fb10ccca6ac1 100644
--- a/drivers/phy/meson-axg-mipi-dphy.c
+++ b/drivers/phy/meson-axg-mipi-dphy.c
@@ -237,7 +237,7 @@ static int phy_meson_axg_mipi_dphy_power_on(struct phy *phy)
 		     (DIV_ROUND_UP(priv->config.clk_zero, temp) << 16) |
 		     (DIV_ROUND_UP(priv->config.clk_prepare, temp) << 24));
 	regmap_write(priv->regmap, MIPI_DSI_CLK_TIM1,
-		     DIV_ROUND_UP(priv->config.clk_pre, temp));
+		     DIV_ROUND_UP(priv->config.clk_pre, BITS_PER_BYTE));
 
 	regmap_write(priv->regmap, MIPI_DSI_HS_TIM,
 		     DIV_ROUND_UP(priv->config.hs_exit, temp) |
diff --git a/drivers/phy/phy-core-mipi-dphy.c b/drivers/phy/phy-core-mipi-dphy.c
index 79cab9125002..27cff85709d9 100644
--- a/drivers/phy/phy-core-mipi-dphy.c
+++ b/drivers/phy/phy-core-mipi-dphy.c
@@ -36,7 +36,7 @@ static int phy_mipi_dphy_calc_config(unsigned long pixel_clock,
 
 	cfg->clk_miss = 0;
 	cfg->clk_post = 60000 + 52 * ui;
-	cfg->clk_pre = 8000;
+	cfg->clk_pre = 8;
 	cfg->clk_prepare = 38000;
 	cfg->clk_settle = 95000;
 	cfg->clk_term_en = 0;
-- 
2.43.0

