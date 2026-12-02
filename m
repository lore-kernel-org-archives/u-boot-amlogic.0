Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32957.1796207714823934195
 for <u-boot-amlogic@groups.io>;
 Wed, 02 Dec 2026 02:35:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amarulasolutions.com header.s=google header.b=GTdC6Lj8;
 spf=pass (domain: amarulasolutions.com, ip: 209.85.221.49, mailfrom: dario.binacchi@amarulasolutions.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10892552f8f.0
        for <u-boot-amlogic@groups.io>; Wed, 02 Dec 2026 02:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207713; x=1796812513; darn=groups.io;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mRcB7SNyDDYpLZ6lUkNP/pBIU+DY/uPun5RPNRQvdI=;
        b=GTdC6Lj8khsjlmYZ2uuTgoYYP99SFBDKLG/lx129ijH0zwhL3n0caZ1rwN7iObbksR
         vy3dbgTvsedqUG2OW12u2I5xZDBMDY/pA5HWB9wTv6FXFI3a6bYt7QvxrYAkp/9pIVwG
         WQ+FUAwrax1Tj3laC5wQOoLMEuuzpg95l3K+Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207713; x=1796812513;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mRcB7SNyDDYpLZ6lUkNP/pBIU+DY/uPun5RPNRQvdI=;
        b=CqhDNphl/5GCrq4ityefRySsIbN5eQHmU0dJ6FPayCXiHQsWQoHwyXYiYexaaB2x4g
         C9lNFl14IvokpF7vGtY0IuaXuI0Q15lAsP8uJkKNkFezSqA6QZbSSwaOyrwBo3SeJrdZ
         ipWEtuJ3Qtaj+/w9zhqjGDh7UEJq1eoBTLn6f4EdlgLE429rrbEOQrVH7QXLUPd7CMaE
         HKBkMvv8bNSWcogl3rFUw8c50IV0+wJ8gJcfPOK5oOX0ieVKg75aD7WePLjuMZ4Cu3MA
         Z+ezbR1GChcLSjzeLI5HAg3OipRt22TL3V2SNspK3+cqIziHLg4mMm+/X/6sBpyN9N0z
         6pKg==
X-Forwarded-Encrypted: i=1; AL+hErGgZvMHajJ8y5GzKbtL+NnM+0zoYNEXP8FV75EOTOlTuTNY7vS5leqnA/RIke/+G137w/AZ0bZiZKjXT1WbKw==@groups.io
X-Gm-Message-State: APuU4Z+GCmcVc+5lUtpAXc/k+Y9BhHAjFX+Oxmp3Myyz3l85bopmAK3s
	fyiLKIhjhDpx/uUcIpzVFdPgpoSECF1OUoktJK0VBpMIJlPrbeMGPPKkuuWqNrofr99qVcPM6Hf
	zWs9f
X-Gm-Gg: AZFdTZfPWxepgJr5qFxsAa5d+rpltqdMeVbVZVzRPFX6OYCeeeI6bKlT2ReF+yVWYhg
	h00e6MizZgcq10wzybG7fM3yiKIvFOXR4QNcbYt+vlYQO4+OPb1UmjlIDaAHw3+8JPUJoydlvtI
	/g5BVJD+3n5srzYEfy9K/NaZv+eqSurVi5eSRzUYNWbtD4A+Mu4tkcxDM08vvL+SG1fClE2cR5n
	vN71IS/zUJTL1tm5fAOASNOXuzSgHkG0VJUo5Ku25x87aPOJ4V4XZ4DH2LrY2UZKQKeDrZQ/BMX
	8chQRj9q92B22As7whedgUYgy3PgzbLpfH1VRicxF7YAyfOHKETmkA8mD3RXvVMMnv5hlBHZbWK
	MGxKBVAYhBaO/t85UUIgh9/g6klqZkXuLVII4aijeOOQGo8yxuFRSkbOru8bd/BXrsADR8rHW3Y
	4MmvnxYaLUDkMSg4ZXeGK/x/ET/gzY2tqaYdpghp0IWzp3p9WMuaBbzMcDCzY2xYPly423aU/q/
	7/dA4iBtrYLYmW6oIwcYsSRrEW7IWKTK3DrmFxCje80zThIxBk8uNoJJJWz8diVVPakZIYEWWVY
	+zD114cmlk63CQz656b9QnVBe2UduSKs6kEAYBB+o3dO3tjSi1CN0tQIQo6rHZ2FIfSgNIzM9Za
	rNc/jwDMXgvMi9hPs+F5B
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr910989205e9.27.1796207244681;
        Wed, 02 Dec 2026 02:27:24 -0800 (PST)
Return-Path: <dario.binacchi@amarulasolutions.com>
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:27:24 -0800 (PST)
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
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Anatolij Gustschin <ag.dev.uboot@gmail.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Brian Ruley <brian.ruley@gehealthcare.com>,
	David Lechner <dlechner@baylibre.com>,
	Fabio Estevam <festevam@gmail.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Joe Hershberger <joe.hershberger@ni.com>,
	Johan Jonker <jbx6244@gmail.com>,
	Julien Stephan <jstephan@baylibre.com>,
	Lukasz Majewski <lukma@nabladev.com>,
	Maksim Kiselev <bigunclemax@gmail.com>,
	"Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
	Minkyu Kang <mk7.kang@samsung.com>,
	"NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Stefano Babic <sbabic@nabladev.com>,
	Tom Rini <trini@konsulko.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ye Li <ye.li@nxp.com>,
	u-boot-amlogic@groups.io
Subject: [PATCH v3 00/26] Support display on the BSH SMM S2/PRO boards
Date: Wed,  2 Dec 2026 11:26:11 +0100
Message-ID: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:48:44 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3172

This series was created out of the need to support simple-framebuffer
for BSH boards SMM_S2 and SMM_S2PRO. To achieve this goal, it was
necessary to develop additional code and/or drivers for all the required
components (i. e. clock, power domain, video, etc.).

Compared to v2, the panel runs at 60 Hz, as in the changes submitted
for the Linux driver [1], and the DSIM bridge is set up as the Linux
driver does, so that Linux can take over the running display without
a modeset [2].

Tested on the BSH SMM S2 PRO.

[1] https://lore.kernel.org/r/20261202100443.565075-1-dario.binacchi@amarulasolutions.com
[2] https://lore.kernel.org/r/20261122153032.2782768-1-dario.binacchi@amarulasolutions.com

Changes in v3:
- Say in the commit message that the parents are not changed
- New patch
- Set the command allow value and clamp the porches and the sync
  length as the Linux driver does
- Get the PLL input frequency from samsung,pll-clock-frequency
- Set the pixel clock to 63.861 MHz to get a refresh rate of 60 Hz,
  as in the changes submitted for the Linux driver
- Set the video PLL rate to the pixel clock of the panel
- Add "clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x"
- Run the panel at 60 Hz
- Set up the DSIM bridge as the Linux driver does

Changes in v2:
- Add patch, replacing "clk: imx8mn: Mark IMX8MN_SYS_PLL2 and
  IMX8MN_SYS_PLL3 as enabled" with a generic solution
- Reword subject and commit message to describe the change
- Fix the coding style of the new clocks
- Add patch
- Rebase on top of the parent enabling now done by clk_set_parent()
- Read the flags from the private clock
- Add CLK_SET_RATE_UNGATE support
- Treat an error pointer returned by clk_get_parent() as no parent
- Reword subject and commit message
- Fix build error
- Drop i.MX8MP support, already provided by the imx8mp-mediamix driver
- Let the power domain uclass count the domain references
- Check the domains allocation
- Reword subject and commit message
- Look up a device as a bridge before looking it up as a DSI host
- Reword commit message
- Add patch, split from "video: Update mxsfb video drivers for
  iMX8MM/iMX8MN display"
- Add patch, split from "video: Update mxsfb video drivers for
  iMX8MM/iMX8MN display"
- Move the coding style fix and the DE polarity change to separate
  patches
- Bind the DSI host to the DSIM node and drop the
  "samsung,sec-mipi-dsi" compatible
- Fix typo in a comment
- Drop the dsi-host node
- Add commit message
- Drop the custom boot-on properties added to the Linux device tree
- Drop the #if guard around smm_s2_setup_simplefb()
- Fix the style of a comment

Dario Binacchi (10):
  clk: ccf: enable the critical clocks when they are registered
  clk: clk-uclass: fix parent reference counting in clk_set_parent()
  clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x
  video: mxsfb: add missing space after if
  boot: fdt_simplefb: add a debug message
  video: mxsfb: support simple frame-buffer
  video: bridge: samsung: support simple frame-buffer
  imx8mn_bsh_smm_s2/pro: support simple frame-buffer
  imx8mn_bsh_smm_s2/pro: enable simple frame-buffer
  imx8mn_bsh_smm_s2/pro: add splash screen with BSH logo

Michael Trimarchi (16):
  clk: imx8mn: register the main_axi, noc and gic clocks as critical
  clk: implement CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE
  clk: imx8mn: add video clocks support
  power: domain: add i.MX8MM/i.MX8MN display block control driver
  video: Add video link framework
  video: bridge: Add check_timing interface
  video: dsi_host: add disable host interface
  video: mxsfb: set the DE polarity from the display timings
  video: Update mxsfb video drivers for iMX8MM/iMX8MN display
  video: Enable DM_UC_FLAG_SEQ_ALIAS for display and bridge
  phy: dphy: add support to calculate the timing based on hs_clk_rate
  phy: dphy: Correct lpx parameter and its derivatives(ta_{get,go,sure})
  phy: dphy: Correct clk_pre parameter
  video: bridge: Add Samsung DSIM bridge
  video: Add Synaptics R63353 panel driver
  imx8mn_bsh_smm_s2/pro: Enable display on reference design

 .../dts/imx8mn-bsh-smm-s2-u-boot-common.dtsi  |   18 +
 board/bsh/imx8mn_smm_s2/imx8mn_smm_s2.c       |   72 +
 boot/fdt_simplefb.c                           |    2 +
 common/stdio.c                                |    4 +
 configs/imx8mn_bsh_smm_s2_defconfig           |   21 +
 configs/imx8mn_bsh_smm_s2pro_defconfig        |   21 +
 drivers/clk/clk-uclass.c                      |   70 +-
 drivers/clk/clk.c                             |   15 +
 drivers/clk/imx/clk-imx8mn.c                  |  105 ++
 drivers/clk/imx/clk-pll14xx.c                 |    1 +
 drivers/phy/meson-axg-mipi-dphy.c             |    2 +-
 drivers/phy/phy-core-mipi-dphy.c              |   36 +-
 drivers/power/domain/Kconfig                  |    7 +
 drivers/power/domain/Makefile                 |    1 +
 drivers/power/domain/imx8m-blk-ctrl.c         |  355 ++++
 drivers/power/domain/imx8m-power-domain.c     |  166 +-
 drivers/video/Kconfig                         |   14 +
 drivers/video/Makefile                        |    2 +
 drivers/video/bridge/Kconfig                  |   13 +
 drivers/video/bridge/Makefile                 |    1 +
 drivers/video/bridge/samsung-dsi-host.c       | 1570 +++++++++++++++++
 drivers/video/bridge/samsung-dsim.c           |  165 ++
 drivers/video/bridge/samsung-dsim.h           |   20 +
 drivers/video/bridge/video-bridge-uclass.c    |   11 +
 drivers/video/display-uclass.c                |    1 +
 drivers/video/dsi-host-uclass.c               |   10 +
 drivers/video/mxsfb.c                         |  142 +-
 drivers/video/synaptics-r63353.c              |  228 +++
 drivers/video/video_link.c                    |  448 +++++
 include/configs/imx8mn_bsh_smm_s2.h           |    1 +
 include/configs/imx8mn_bsh_smm_s2_common.h    |    4 +
 include/configs/imx8mn_bsh_smm_s2pro.h        |    1 +
 include/dsi_host.h                            |    8 +
 include/linux/clk-provider.h                  |   12 +-
 include/phy-mipi-dphy.h                       |    3 +
 include/video_bridge.h                        |   20 +
 include/video_link.h                          |   19 +
 tools/logos/bsh.bmp                           |  Bin 0 -> 10644 bytes
 38 files changed, 3524 insertions(+), 65 deletions(-)
 create mode 100644 drivers/power/domain/imx8m-blk-ctrl.c
 create mode 100644 drivers/video/bridge/samsung-dsi-host.c
 create mode 100644 drivers/video/bridge/samsung-dsim.c
 create mode 100644 drivers/video/bridge/samsung-dsim.h
 create mode 100644 drivers/video/synaptics-r63353.c
 create mode 100644 drivers/video/video_link.c
 create mode 100644 include/video_link.h
 create mode 100644 tools/logos/bsh.bmp

---
base-commit: c1958b5f6cce03956d309ce422b5d9f819955d4a
branch: display-v3

-- 
2.43.0

