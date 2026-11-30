Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33281.1796049078748820333
 for <u-boot-amlogic@groups.io>;
 Mon, 30 Nov 2026 06:31:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@brivo.com header.s=google header.b=Y4AeGE5u;
 spf=pass (domain: brivo.com, ip: 209.85.219.50, mailfrom: sanderson@brivo.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92116a3ef3cso122455876d6.0
        for <u-boot-amlogic@groups.io>; Mon, 30 Nov 2026 06:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brivo.com; s=google; t=1796049077; x=1796653877; darn=groups.io;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CbBQEs4cgGMC4i6fHrR/uM0M5k3Xe+payd8vTQI3RMQ=;
        b=Y4AeGE5uMkrCleOzGpVsdSAoHAGxTMitj1ilz3XZumJdJcveV9lmTumXSQDuvUCfQX
         bFxG8TMbdQvhhvU6pCv+u7Sq63FDHxTtMGww6bXm4kWuakxA3pTUtLtYGD57aJAesbmH
         dEg3N/quIulTlBFalAfDMoygRf29tamjFMkhacRZpRHgOLpP+6SUDgd03+CjtVV2rRdx
         YgicCGAOTAqJhuPspch986Gf63ayRc0TGES5DRnOmz9TfyfZpe4ael9s6HuWYjNsZQtm
         PCQ5LrCVvJOyb4XOD9OahRbDs4TwCp+W/VwCmp510rnCt2FchAq+8LtDcm3LVzjP27oL
         p06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049077; x=1796653877;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbBQEs4cgGMC4i6fHrR/uM0M5k3Xe+payd8vTQI3RMQ=;
        b=ido9IYWEsEn0RGC80LzZx13qrGHAXpc/UAeGBdPDHj2XO3ZRFXRdu9Uds8EOoL4QsE
         wO1QmqTxujFZ16N7nR5KKzi7WN3XWblWGob+rVxcopcTmYYB+qvkEoawt3TrpUwHvbJ4
         qC1yoe3I16oFVAZTzqPLWh1oVjIEPDaminaGyHokxt63rdUlFWw6pZpWAF/mLHadvkHB
         88SD/7+aULUYygC8e9rF/RujM4Uzae0FN96s1bQ0Bjyee0eSsc8bI+NY65d9MJhhEWlZ
         a1QL7NVOLFdhZLcjjhLtUfpjiLaXinnYuA+lyPDh+mRVcBstKQ2tNlOojgPyErDuPERy
         yE3g==
X-Forwarded-Encrypted: i=1; AL+hErElKKatROJ8z1WYif22F5g1ey+iaJ/91f9p4RK4HdShSQA45/oKyRyTzyGldOO8AThL1h+Kmn+giV90O4bS6g==@groups.io
X-Gm-Message-State: APuU4Z9yjTNnPXX0MjtTTObWYee+7SeMM6DMgND9+IXyBtFIHUq8B9ou
	33Oiy0qyiN7dxF6sFI0xhwBVjvKiBw/RH3RZXl0nZfU5EJS3LRjSlI+95ZAuDzJrrvQhI4Y44Lo
	L98cVDvqzLwmPq9oer+5WMsmLTMhXE4YLvdQlKn4RALZsNEubbxVJpg==
X-Gm-Gg: AZFdTZeJ9f4E33LlUp57cChsqQhixR4XlSUzT1AxiBiPY8xL60iRPAHXwuzmJ5uW0/L
	XF94i1rVOm3YZArbe3roJKAT3FQ6CbHev+tB9j2Zz29BdS9KubKPhsAuGcYj6kCcbEru7DyZ0Q6
	KMB/llAxNIbswNokjnqx/cR0dFpEUUtrAiWkK4h0LpZDicA6DXym2muI0l4DV3Lr5PxdcenzB6a
	zhEt0kbTCmex1Q2K9KXAb4Wx7csLw+dE+MphLvMByDZ7cgV6EsRor1CFodwrx67vdFMD5bFt9SB
	n+eV90WY8vrDhv5lYEw2P3bTsPeghMKjJzzFHVXT/No6dEnYRVODbYHX+GicL7RlWw47BKCOBIR
	LaeDhu3SpV6LC2NmPIclar3I+0ToKfjfUkq7/6cAdPySVt+ilyHE9by+Nqn+ee3damY8N9yHpsU
	VDYlrpTb3gy8qyi6LiBCu8cJMkIipodpiFDWdvnXLh44ZfzlChIwiH7xYb5OZJZ2DCD78Efflfe
	I3Wg1WbHFq/4JD7L7BUEqfrT86l65zA+LzLMKec3jXD62dBf8lom7pYqtT3IMGEi/JxsEWBMlqe
	M0g7SyN2HjHBBj+A8zApH3JfL8gX1zV++L4=
X-Received: by 2002:a05:6214:226b:b0:91f:191c:91f0 with SMTP id 6a1803df08f44-92134b88eb0mr588317926d6.23.1796049077447;
        Mon, 30 Nov 2026 06:31:17 -0800 (PST)
Return-Path: <sanderson@brivo.com>
Received: from [10.200.233.210] ([71.163.254.246])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm141547376d6.21.2026.11.30.06.31.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:31:17 -0800 (PST)
Message-ID: <63a09277-65da-4987-a2f3-9fab2e899215@brivo.com>
Date: Mon, 30 Nov 2026 09:31:16 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: meson: Parse devicetree properties
To: Igor Velkov <iav@iav.lv>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Tom Rini <trini@konsulko.com>, u-boot-amlogic@groups.io,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Nick Xie <nick@khadas.com>, u-boot@lists.u-boot-project.org
References: <20260824132518.522252-1-sanderson@brivo.com>
 <20261124-re-sean-meson-fmax-1@iav.lv>
Content-Language: en-US
From: Sean Anderson <sanderson@brivo.com>
In-Reply-To: <20261124-re-sean-meson-fmax-1@iav.lv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 30 Nov 2026 14:31:19 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3161



On 11/23/26 7:50 PM, Igor Velkov wrote:
> Hi Sean,
> 
> With this patch max-frequency from the DT overrides the 40 MHz cap from
> 8fa0db145f6 ("mmc: meson_gx_mmc: reduce maximum frequency"). 47 arm64
> Amlogic DTs set max-frequency above 40 MHz, so their eMMC now runs HS52
> at 52 MHz and SD at 50 MHz.

As it happens, the reason I wanted this functionality was to reduce the
speed further to 25 MHz. Maybe we need to add the tuning from Linux...

> Neil, could the v2027.01 release notes mention this, so a board that
> needs the old cap knows to set max-frequency in its -u-boot.dtsi?
