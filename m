Received: from sender-op-o16.zoho.eu (sender-op-o16.zoho.eu [136.143.169.16])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27035.1796020122253957005
 for <u-boot-amlogic@groups.io>;
 Sun, 29 Nov 2026 22:28:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@iav.lv header.s=zoho header.b=bN9WVfFv;
 spf=pass (domain: iav.lv, ip: 136.143.169.16, mailfrom: iav@iav.lv)
ARC-Seal: i=1; a=rsa-sha256; t=1796019207; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=DQCAaJbUmfQzCXvRHS4yb9i7Uc2mEXBvPCJmhs+VyhOcPduDAsm5rQa7JRvdjqh8EoUgUIPY0m+rgSv5+w63cY9h4JvFyZv2I5WGSNEvkkZNYsOPw/5QMUtZN9ccCiJv0TS/C8Y2miNqrM3IPw79qRVq0K2f/wWAzLzLKlorjWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796019207; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=robmdKddIgyM2uv378y5ewWHkG4cdke53J47FWZwrqs=; 
	b=fefYpajQHedFbEOthv3nVgkF1brrjNq8Kk/ZZgTJhO9WmVqedU2voktVVOF9Iiz0rD0n8zaw7So8Nb1x4h6wUxPEHDcUg+WZvLRXdmtEvfFSGrn125mKswh+y40zBlifzvFa10jcXdtROeX2+tUu86Hu4vg4t/MqmawfA2TXrAY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=bN9WVfFv+WweIl8bXZN0TsnrkNlYS4i3mam3eCOReCJXck+e7C7ED/8KB6psSGZkXcmjhOedp8xFd5T+w96NtaSr8kDzo7ezeSRXHvYFYNYc6QohpLeDQXrt2ffRL6f93qJgEAA2rWNtJUI4ew6Yv9sg2MAc7lr/Fz4hlYwyNww=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=robmdKddIgyM2uv378y5ewWHkG4cdke53J47FWZwrqs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796019206017771.0083462505418;
	Mon, 30 Nov 2026 07:13:26 +0100 (CET)
Date: Mon, 30 Nov 2026 08:13:24 +0200
From: Igor Velkov <iav@iav.lv>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH] arm: dts: meson-sm1-odroid-hc4: power-cycle the SD card at init
Message-ID: <20261130-ping-hc4-sd-power-cycle-1@iav.lv>
In-Reply-To: <20261013-b4-hc4-sd-power-cycle-v1-1-cde760a256a5@iav.lv>
References: <20261013-b4-hc4-sd-power-cycle-v1-1-cde760a256a5@iav.lv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 30 Nov 2026 16:34:02 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3162

Gentle ping on this one. Is anything needed from my side?

--
Igor Velkov <iav@iav.lv>
