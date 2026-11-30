Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43765.1796076308718641740
 for <u-boot-amlogic@groups.io>;
 Mon, 30 Nov 2026 14:05:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@iav.lv header.s=zoho header.b=JlZjHU1t;
 spf=pass (domain: iav.lv, ip: 136.143.169.15, mailfrom: iav@iav.lv)
ARC-Seal: i=1; a=rsa-sha256; t=1796076302; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=lIvR08YX6yc03OrcJoPyi1C9yqF8JgYtR6cmcdLrUBlr4Iqij8meOmEIoHeQXPOqXGFdCNxOt2mCVyPze0n29pgdwlUomfoFm6/5q9G2Jv6A6pxO5wK/ajVpfNI5Cap+Pej/l0F5SBUHPWwx0ejtKQcsL1j6w3H5mkaUeiy0F6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796076302; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=uMKGHzJMT1JVd+W+MiJAIk4j6RfQC1GyaNdsitV9Ruc=; 
	b=HNTEXWlmguBr+sdpBMVkgTeKYqbdScwlU11rCsRBX49+nhPV0yE/hIBrWbSWcUCXF/W1ETSvXczFFrtRFZCajccJCtcc/qw+54iuX3awpesb+lhXoEBlq0/FPJTHW1JwYwQaT4N6YEuHHbNSr4pPMp4S8SDeym+T0VLGMI+n8ZE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=JlZjHU1tiQmTRJUZctpyqybCeK5Ct769HcSy1EyhwCh3/HOGNeBsnxJFIBOgpKNGdGREHUyWjTf3h2Se29Kq1a2M+hGn0+V9ttDl7oYlsbl8dXbRywf29pC+rIQ0iu/jWJT39OJB6PG12KP7uPTd98wxNY0P3gZIUSvI2zYy2B0=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=uMKGHzJMT1JVd+W+MiJAIk4j6RfQC1GyaNdsitV9Ruc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796076300407115.2093895244451;
	Mon, 30 Nov 2026 23:05:00 +0100 (CET)
Date: Mon, 30 Nov 2026 22:04:59 +0000
From: Igor Velkov <iav@iav.lv>
To: Sean Anderson <sanderson@brivo.com>, Neil Armstrong <neil.armstrong@linaro.org>, u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, Nick Xie <nick@khadas.com>
Subject: Re: [PATCH] arm: dts: meson-g12b-odroid-n2-u-boot: limit the eMMC to 40 MHz
Message-ID: <20261201-withdraw-n2-emmc-40mhz-1@iav.lv>
In-Reply-To: <f23ac140-b25e-46c7-a201-5c72103751e0@brivo.com>
References: <20261128-n2-emmc-40mhz-v1-1-fbfa199affdd@iav.lv> <f23ac140-b25e-46c7-a201-5c72103751e0@brivo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:48:34 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3169

On 11/30/26 9:30 AM, Sean Anderson wrote:
> Reviewed-by: Sean Anderson <sanderson@brivo.com>

Thanks, Sean. Please drop this patch all the same: the eMMC fails at
50 MHz on the input sampling point, not on the clock rate. With input
resampling the N2 and N2+ run 8-bit high speed at 52 MHz, so the
40 MHz limit is not needed. The replacement is "mmc: meson_gx_mmc:
resample and DDR52 for the ODROID-N2 eMMC"
<20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>.

--
Igor Velkov <iav@iav.lv>
