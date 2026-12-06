Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.540.1796519177669765529
 for <u-boot-amlogic@groups.io>;
 Sat, 05 Dec 2026 17:06:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AW0z9v9F;
 spf=pass (domain: gmail.com, ip: 209.85.221.52, mailfrom: festevam@gmail.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so2302662f8f.3
        for <u-boot-amlogic@groups.io>; Sat, 05 Dec 2026 17:06:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796519176; cv=none;
        d=google.com; s=arc-20260327;
        b=qd2st3SJT6wY1ovgESN+v/3w/T3VNUTG3Fo6B+Z7CnpWrSPtetVq+G7K0iGaBtmGeP
         xOlye/elSQpdG5SmWmYNgZXP+yLzWbFajYqSy053Zwr1pacBD2u8KBrGpugf/peyeRwa
         rP9kOtEL9KD1bYK22KSnGv1anNlNJTpiz60MjDOEWWirY/IBWHuZTqtcgj26U5OCFYd7
         c4W2zIQQTE2zN8LgBiTt4r/1KLQ1KuWe4PgilEjSbK8WGdC5zY2KejinYqxsF93f800L
         +J0cKythZ68r4LRWfmbAsubtXqFPM5ZXp6ClB3dwTGPT3Ef/YqWwqrd163XkygE/j/AG
         ggjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7tzOVo+/er1uwa6sUK95hhTRNdmzAZD/aX9oJ7Gcpfs=;
        fh=NzSNG3/XKXNGuW8EKsnHugeiyQHtAjcI8a2fEekrjHc=;
        b=d1+w3s10Kd5IMI+Cpm+0zPe1nCCd68jBcSAvzeI2VyR1chQgnSB8JuNUNmZHQY1qy/
         zMqGBCOLyCxNXa/Ie+TTBcv/KcUr/MUIk6iTKuD9CRBiBoGkyALhCUeD9XOCTI6OAtNx
         1CDLgNXoX6owDGWgOy9NmWdmOhon8WtLLYkz8cok3K/e6MIcn48YTNkZFyd3GrgRc73V
         ZVjgG15G3bLhlowywsv13+B3iREktZiYdCPxY6q3qdM+lIq2eVlZXG2JGPo1TgoDsJR0
         Ppyj9IX8hV2aGZxakVdNQ5NZThnL8/K5KNB1vgZ+GjpKmNRr5xqqkodDXhgpb6GBvShL
         MtZg==;
        darn=groups.io
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519176; x=1797123976; darn=groups.io;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7tzOVo+/er1uwa6sUK95hhTRNdmzAZD/aX9oJ7Gcpfs=;
        b=AW0z9v9F08iZ5ffm4TpfS5AJGTsJRbUcIOtnMZ62AeFQBBrtyzStdcKi96s5uk5Aa/
         khGhadzeg+tfIImcGUR0jgJxxh3RSaYFQfxf3XY4+DsBulmnB9bdIKDDRVpUppDNV1lP
         1Y+BIlrKCvWBJJTJ8ErS486hesHWxUvglcM+2+Wt1l6hOQqtHS3qqvojo03ZqIPMVX8+
         VCQUOwsD5r6EILgCKBbJ3/yzkcj+p7KZMnZNZUv18XDc5cVDAPg61ktu+GK+fFpGNcEe
         sRK81J+BtVxV8EnVO+F79RTWcT3dAuRjXeAQ060RKN05PSvbGAWO4GiBvHfAir5RJ4F1
         QJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519176; x=1797123976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7tzOVo+/er1uwa6sUK95hhTRNdmzAZD/aX9oJ7Gcpfs=;
        b=hlkQzErgw+M0HktmDtZe5FocOceLC7FZuwkbfeixs552ZGuWvBZwFiMVWHZ4SW+A02
         BrNAv82476gFcN4hC5z+8GtDAMDGzw4uivOh1wF5EKRspa0ThTSFrnZgMFhMzSWxVFmZ
         eSU2ADgQ/2S5UzBdCf1UNz89JwoRqCiBZddYrkZLfFBoS3lEPH4K0L3XGEqFzCevexWk
         OjYjPN4ucjwjBd/Fk2uI2muq974NtRdejqNmPOEqpWzQUDYpL5bk93AElSqIAzOTze+s
         gbRQtmuCY4hSG17KERXng9dYpFnc2pSO8AIP7ydE1/aQAxZyewibKNYzChkaq6QGy2vA
         BOzQ==
X-Forwarded-Encrypted: i=1; AL+hErG8s+jheM4eTzHxs/UnTxt9RHlFb8sk6R1TnNjNFEeETFoS7pXXYYmdr/c9HTR1Ol/GLEhNjmjAoDw2lG7wlw==@groups.io
X-Gm-Message-State: AB4q+uHPz4MKUoe9Mh6+utOc9Mio8JW3Dvmtl300xtpz0XolGpT5lHPf
	Ak+aQ6neayeEEVM07+A0cHm3fb3mraSYvOgpeMTy1IgV3QbV79JCGKdEOV6Itw1FSm3fH/hnQma
	yWnQPyIS4Qt2SjkPqf2TeHxi+RtNCf0ozG0pN
X-Gm-Gg: AZFdTZdaORPUhIgNSTADJtNauvH+N0GbmsoXdt837Lg04RwLv0RVUMrwfFeWdrD9+Iq
	W94IT3rlA/QqJxdDnr9NdzYId8USz2ZBKsCL1SB7dYndL/pyq8f3JJjiBW4xO3/j/deqox6UPKT
	NzNHNlL3Ssj4uaW01smLxxAVrDl5NK7Cy2SDtQUZqAnVdlAtvv0Yt5NMsl9rnMQU9sAdMpHZ4G8
	u1sbMKifBQWgFhULJMZBnFutzlMPhGvPx8ji9tSN6LwO3Z+DujA1QdWFyUIG3wO7+natkmNP5i1
	OILUqPDnqxJq8I3XuqMSrH0ZUQLVD9eBxhwARnilF6y0xNwlCxTU8SzrxDDM2Hb1+U2OpO6GMco
	rSl8Trh/hjchAScHl/NPjiMckEjUKfvWgeCHC89k1I1QEQGktwJsbk9aI9Rncg9hPDGeJC/IM9U
	BV9NurEGSgagG1pjxtkeAu8abv3w==
X-Received: by 2002:a05:6512:3d93:b0:5c1:ac5a:52e6 with SMTP id
 2adb3069b0e04-5c38616f439mr1549707e87.24.1796518679275; Sat, 05 Dec 2026
 16:57:59 -0800 (PST)
MIME-Version: 1.0
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 21:57:47 -0300
X-Gm-Features: Aa3M54qkyFFsxFZdL7ngTNrcf-2tqbDBAhLMKtvHvm1uGMR-0FWiA4JFj-Gkk5A
Message-ID: <CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com>
Subject: Re: [PATCH v3 00/26] Support display on the BSH SMM S2/PRO boards
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Heiko Schocher <hs@nabladev.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	simon.holesch@bshg.com, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
	Valeriy.Yatsenko@bshg.com, Leonhard Hesse <leonhard.hesse@bshg.com>, 
	michael@amarulasolutions.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Anatolij Gustschin <ag.dev.uboot@gmail.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Brian Ruley <brian.ruley@gehealthcare.com>, David Lechner <dlechner@baylibre.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jaehoon Chung <jh80.chung@samsung.com>, 
	Joe Hershberger <joe.hershberger@ni.com>, Johan Jonker <jbx6244@gmail.com>, 
	Julien Stephan <jstephan@baylibre.com>, Lukasz Majewski <lukma@nabladev.com>, 
	Maksim Kiselev <bigunclemax@gmail.com>, "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
	Minkyu Kang <mk7.kang@samsung.com>, "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>, Vinod Koul <vkoul@kernel.org>, 
	Ye Li <ye.li@nxp.com>, u-boot-amlogic@groups.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <u-boot-amlogic.groups.io>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <u-boot-amlogic@groups.io>; Mon, 07 Dec 2026 10:49:04 -0000
X-Groupsio-URL: https://groups.io/g/u-boot-amlogic/message/3173

Hi Dario,

On Wed, Dec 2, 2026 at 7:27=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> This series was created out of the need to support simple-framebuffer
> for BSH boards SMM_S2 and SMM_S2PRO. To achieve this goal, it was
> necessary to develop additional code and/or drivers for all the required
> components (i. e. clock, power domain, video, etc.).
>
> Compared to v2, the panel runs at 60 Hz, as in the changes submitted
> for the Linux driver [1], and the DSIM bridge is set up as the Linux
> driver does, so that Linux can take over the running display without
> a modeset [2].
>
> Tested on the BSH SMM S2 PRO.
>
> [1] https://lore.kernel.org/r/20261202100443.565075-1-dario.binacchi@amar=
ulasolutions.com
> [2] https://lore.kernel.org/r/20261122153032.2782768-1-dario.binacchi@ama=
rulasolutions.com

Thanks for working on this.

This series touches several independent subsystems and introduces
significant changes to the common clock, PHY and video frameworks.

Could you please split it into smaller, subsystem-specific series?

In particular, it would be good to have the common clock framework
changes, D-PHY changes and video framework changes reviewed separately
by the respective subsystem maintainers.

This would make the review process easier and allow independent fixes
and improvements to be merged without having to wait for the entire
display enablement series.

Providing a branch with all the patches applied would also be helpful
for integration
testing.
