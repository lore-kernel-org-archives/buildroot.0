Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842B5606A32A
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 16:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eqmbJNKy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+HFxPw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39EDE4056C;
	Sun, 29 Nov 2026 16:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FUUQzHbJMJba; Sun, 29 Nov 2026 16:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC0414056F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795969480;
	b=SMqpbeow+mp8GPl1E+zd+7Giktq9n9MoatXhgqVcW1XKMbRCNlLuonHwzaiZFliR+NyY
	 ZrtpKZufcWFg888PRrOtLEj2DBfUaiv2ifzpKAghqh6yOfHKUCqkbLzIiX/2n80qRJSL7
	 gGpMEVHg0XnRu3lJEVJgsnIuABFIn9KK7XZnmTrlWBsGVYq+twfdg9QCdo239hQSSlPaN
	 wK+n3bG0vq81SELu+ts1AMKsVaS5zcAI+y1wdKJNBA7024383HB80ol11aPrvghdQpOcC
	 3mV+hXmymv4TZ7WsYK8cNhGM0ieY++7Kwrp9z4QWIXBDho8HJupw4eGhXpHOnDMZKEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795969480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=BInfPd5Yux346jvCCSaGDOeztd+C9ZRaaX0KFW0UhYU=;
	b=VOgB9rM4cvbbLwfWa1wLJiYcKZ1xP7yX8KLDqWe7QmtQRuOjXfrPzrXTh1NDlCJrjkEU
	 sRf4OQ76LsbKLYA4ExEhqGn+N/KTYrKuNuTSxW3qRZofkaPCI1rc7vgscYWEW4AKxAVH5
	 AOxkBWt4YvzMZKs/XGXwRh+WmUNtCdjeQhbv3xo6MgCWkSwvRSRHeo4+kCOL/976ceX33
	 oCoQknkCm/xGBmHOpjvpq4T4MiynoY2HhXWElFFLOuOk8Liwf0iR/OvwI7LdeaXnpP/ak
	 rHIGDurQddXE1BR5w9/V1D5UmZv7Q2IYxqy0f49UxGf4Pr7vJK2BaNxxoi6twiQZk8w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795969480;
	bh=BInfPd5Yux346jvCCSaGDOeztd+C9ZRaaX0KFW0UhYU=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eqmbJNKyn40zwM+3JJGh3wnXrX7rGSmsY8qBFiRJrDEs7IuQ40h0rTAC9wVJsURBA
	 zjnTLr7zZ4aYWD9Q/EXoFZjc1kIM8M9jNurGbkiOR6hPEV2X7dR4SEXtM0KJLpwrHm
	 q7oJZ3pfibnk3upsv80y423g/Vk7JfcGw18Zvg2Mjbpht6bmNDLkPU+CIC2yVdY42R
	 VitVvvlnXsa7QNhOeUWoUW+QTZQv+sdGTzg5yc12sgakaycJR8BtWLhDzB6GpYcIlT
	 hob1nyMPO/rNNA9nJJqmb59PujN8FWnHVlqXQCy4xw/FofwOrI2Lz9ySew/xXypyxF
	 mAcudOR6IknuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC0414056F;
	Sun, 29 Nov 2026 16:24:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 20659A0B
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:24:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1DED3809C4
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:24:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aANeIvmxbcPe for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 16:24:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7BA8809B5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112d; helo=mail-yw1-x112d.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bZ+HFxPw
Received: from mail-yw1-x112d.google.com (mail-yw1-x112d.google.com
 [IPv6:2607:f8b0:4864:20::112d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A7BA8809B5
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:24:36 +0000 (UTC)
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b4e04eda5aso69268107b3.1
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 08:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795969475; x=1796574275; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rybFQFR9ew7nixw2W1EotTXT5Ogucq08fYGI162dJOc=;
 b=bZ+HFxPwVz2yR0/xzzfhpm/yOOiOUAYRXsdxIdsC7l1bcWODc5rgsjWiwTnx+TmfmR
 3JhBoqivs2LXUc804D7xl5Kbw4MW8V4RuzUjMTrLffIgvkOjKkYmU+If05b9jSmMzvtU
 ewRBnXHLu8jjedehn2Id3HIzqM9DLPTthqbTGc3a2LTyw7C6+dWWO6tM30oEaHaGmcsK
 0Alt9IMy3PJYbi60HRDk0tA4GW83w+DuxijX+qHTy2Oay4nspp70MqJ/zU832zcaz2TZ
 r/Oqawo25yMYd3erziM7rvnMVpRb1VDLBU1Vy7UdsL/uMOuHuM1m2edhYJtcKPcvmU/P
 VkmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795969475; x=1796574275;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rybFQFR9ew7nixw2W1EotTXT5Ogucq08fYGI162dJOc=;
 b=Lw6ZWaC6XTANLlfo2/7zkHdyhcjNK7MRRQKrUj2ydOuc74t2RQBZldAXQAkEVMn9B3
 EOZjoculfnWiq48T+CHTkZqMpafAqrFQMczWXaGkvGO0Sr6C1QYm8n9z+tIoNOOtwXGG
 AAYcaA1UUGO7QDsoF7108GGIit4UNd1/HA3dkkyw8Oqk6VmFT8hBO/KV5KkeVQgDd9Yl
 ROlOBWWqDag84/FvSsmGpVEqyfAlHkxdOUbMCOwNX+HFYOnk6yC7xWuRaqhoKxxfSysp
 XDYRxMw2f8lfcamH4M12cg2xPE039nYgX71UKgj/e7PRdfnwARaS1NtB8tz/V6GgHdPO
 hKjA==
X-Gm-Message-State: APuU4Z8NxP+ilv6BsbkXejm4xkIm2yM02I4CY3pbwi0KZvz1CE1Jrfoo
 /HMEJneVn333KiuAYPXcI5RSAluBpOXsylqG5HFHKyhGPO0rrQm9iJa03rbHzX/mlhQ9tDEHFLr
 CF0nhwowZZnu1qLwPcp79D0fH45gMUTHOLQj9QEg=
X-Gm-Gg: AZFdTZd29oeY9C2/H2EA4qwBWJ5CgrPi1YjWzP3XJZS/bJ6rkAEPLvEX/y7OaFJbLKE
 VRsLfU7C7Ro1xfhckhwsEbbjnOiUvi8yj8gzn/D5vE630yX446m0wQhBN/RBeFrtDmI1e6Rw7Sc
 TWxQc+iIK+wVTD2Vj6bg86woJZBAEo0TKj2iZSqwfvP+guUP2sWPSE+Dn3PKd8K8uv7kgePa4B3
 u4MqiLQq5VZ+peL34Rica2oCMZ8n5fWFv2X8rPoXzQwylHJyNPQwzwCktY6BWQAplgKPr5a8MmJ
 b8pnMb9HuPFOp7EtVhGPCGlAfyO+WuHb0qwSC3cCXXMwVl93+g3z6KgX+L145iwgN8NeMaX5Ksy
 zEfBgd+sEbuk66iV/iMqCcBEQw1uXJzGcu+0RCdDoRGZHw1Ujx0nfXzcIeW3IkVva3uDt23xyZv
 X/Jc6TDfE/oeQSdoAIkA==
X-Received: by 2002:a05:690c:28c:b0:8b0:d36c:14f6 with SMTP id
 00721157ae682-8b520546e68mr133000987b3.51.1795969475200; Sun, 29 Nov 2026
 08:24:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260918-rock-pi-4b-v2-0-89120500a1de@gmail.com>
 <20260918-rock-pi-4b-v2-2-89120500a1de@gmail.com>
In-Reply-To: <20260918-rock-pi-4b-v2-2-89120500a1de@gmail.com>
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Sun, 29 Nov 2026 17:24:24 +0100
X-Gm-Features: Aa3M54rIPI0ikomATCX-6F14ORJzbHV0PzWBXlVSEKh_eNSX7CoYuyjGTh7EVdM
Message-ID: <CAN7e4jpkim0XO-hxLUz7rLgQ5HM5NxzHoRBrAL7V7DuS_wr1iw@mail.gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH v2 2/3] package/brcmfmac_sdio-firmware: new
 package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============5847160854656177724=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5847160854656177724==
Content-Type: multipart/alternative; boundary="00000000000098cbb806616cba70"

--00000000000098cbb806616cba70
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thomas,
what is the plan for this?
If you don't want to include it and/or the "Add support for ROCK-PI 4B
board" series, please let me know.

Regards,
Jean-Paul


On Fri, Sep 18, 2026 at 7:18=E2=80=AFPM Jean-Paul Etienne <fractalclone@gma=
il.com>
wrote:

> Package containing Broadcom Bluetooth and Wifi
> firmware for various boards, like pine64, orange-pi,
> radxa boards, etc.
>
> Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
> ---
>  DEVELOPERS                                             |  1 +
>  package/Config.in                                      |  1 +
>  package/brcmfmac_sdio-firmware/Config.in               |  6 ++++++
>  .../brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash |  2 ++
>  .../brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.mk   | 18
> ++++++++++++++++++
>  5 files changed, 28 insertions(+)
>
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 6d69fd4663..2fd4c6e26f 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -1617,6 +1617,7 @@ N:        Jean Burgat <jeanburgat33@gmail.com>
>  F:     package/openfpgaloader/
>
>  N:     Jean-Paul Etienne <fractalclone@gmail.com>
> +F:     package/brcmfmac_sdio-firmware
>  F:     package/rockchip-rkdeveloptool
>
>  N:     Jens Kleintje <scooby22@web.de>
> diff --git a/package/Config.in b/package/Config.in
> index 243b390d1c..49bf37e1fe 100644
> --- a/package/Config.in
> +++ b/package/Config.in
> @@ -438,6 +438,7 @@ menu "Firmware"
>         source "package/am33x-cm3/Config.in"
>         source "package/armbian-firmware/Config.in"
>         source "package/b43-firmware/Config.in"
> +       source "package/brcmfmac_sdio-firmware/Config.in"
>         source "package/brcmfmac_sdio-firmware-rpi/Config.in"
>         source "package/linux-firmware/Config.in"
>         source "package/murata-cyw-fw/Config.in"
> diff --git a/package/brcmfmac_sdio-firmware/Config.in
> b/package/brcmfmac_sdio-firmware/Config.in
> new file mode 100644
> index 0000000000..6fab682d7b
> --- /dev/null
> +++ b/package/brcmfmac_sdio-firmware/Config.in
> @@ -0,0 +1,6 @@
> +config BR2_PACKAGE_BRCMFMAC_SDIO_FIRMWARE
> +       bool "brcmfmac-sdio-firmware"
> +       help
> +         Broadcom Bluetooth and Wifi firmware for various boards
> +
> +         https://github.com/LibreELEC/brcmfmac_sdio-firmware
> diff --git a/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash
> b/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash
> new file mode 100644
> index 0000000000..0cff4fe397
> --- /dev/null
> +++ b/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash
> @@ -0,0 +1,2 @@
> +# Locally calculated
> +sha256  52eb7cf8fce423ce760ded49ef3f5c3b77db70deab6fb0e50f476e50298b8a6f
> brcmfmac_sdio-firmware-235def24db2f660780f697099834aa488e910882.tar.gz
> diff --git a/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.mk
> b/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.mk
> new file mode 100644
> index 0000000000..a7f3ddb059
> --- /dev/null
> +++ b/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.mk
> @@ -0,0 +1,18 @@
>
> +########################################################################=
########
> +#
> +# brcmfmac_sdio-firmware
> +#
>
> +########################################################################=
########
> +
> +BRCMFMAC_SDIO_FIRMWARE_VERSION =3D 235def24db2f660780f697099834aa488e910=
882
> +BRCMFMAC_SDIO_FIRMWARE_SITE =3D $(call
> github,LibreELEC,brcmfmac_sdio-firmware,$(BRCMFMAC_SDIO_FIRMWARE_VERSION)=
)
> +BRCMFMAC_SDIO_FIRMWARE_LICENSE =3D PROPRIETARY
> +
> +define BRCMFMAC_SDIO_FIRMWARE_INSTALL_TARGET_CMDS
> +       $(INSTALL) -d $(TARGET_DIR)/lib/firmware/brcm
> +       cp -dpfr $(@D)/*.hcd $(TARGET_DIR)/lib/firmware/brcm
> +       cp -dpfr $(@D)/brcmfmac* $(TARGET_DIR)/lib/firmware/brcm
> +       chmod 644 $(TARGET_DIR)/lib/firmware/brcm/*
> +endef
> +
> +$(eval $(generic-package))
>
> --
> 2.55.0
>
>

--00000000000098cbb806616cba70
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Thomas,<div>what is the plan for this?</div><div>If you=
 don&#39;t want to include it and/or the &quot;Add support for ROCK-PI 4B b=
oard&quot; series, please let me know.</div><div><br></div><div><span style=
=3D"background-color:transparent">Regards,</span></div><div>Jean-Paul</div>=
<div><br></div></div><br><div class=3D"gmail_quote gmail_quote_container"><=
div dir=3D"ltr" class=3D"gmail_attr">On Fri, Sep 18, 2026 at 7:18=E2=80=AFP=
M Jean-Paul Etienne &lt;<a href=3D"mailto:fractalclone@gmail.com">fractalcl=
one@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddi=
ng-left:1ex">Package containing Broadcom Bluetooth and Wifi<br>
firmware for various boards, like pine64, orange-pi,<br>
radxa boards, etc.<br>
<br>
Signed-off-by: Jean-Paul Etienne &lt;<a href=3D"mailto:fractalclone@gmail.c=
om" target=3D"_blank">fractalclone@gmail.com</a>&gt;<br>
---<br>
=C2=A0DEVELOPERS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0package/Config.in=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 1 +<br>
=C2=A0package/brcmfmac_sdio-firmware/Config.in=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 6 ++++++<br>
=C2=A0.../brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash |=C2=A0 2 ++<b=
r>
=C2=A0.../brcmfmac_sdio-firmware/<a href=3D"http://brcmfmac_sdio-firmware.m=
k" rel=3D"noreferrer" target=3D"_blank">brcmfmac_sdio-firmware.mk</a>=C2=A0=
 =C2=A0| 18 ++++++++++++++++++<br>
=C2=A05 files changed, 28 insertions(+)<br>
<br>
diff --git a/DEVELOPERS b/DEVELOPERS<br>
index 6d69fd4663..2fd4c6e26f 100644<br>
--- a/DEVELOPERS<br>
+++ b/DEVELOPERS<br>
@@ -1617,6 +1617,7 @@ N:=C2=A0 =C2=A0 =C2=A0 =C2=A0 Jean Burgat &lt;<a href=
=3D"mailto:jeanburgat33@gmail.com" target=3D"_blank">jeanburgat33@gmail.com=
</a>&gt;<br>
=C2=A0F:=C2=A0 =C2=A0 =C2=A0package/openfpgaloader/<br>
<br>
=C2=A0N:=C2=A0 =C2=A0 =C2=A0Jean-Paul Etienne &lt;<a href=3D"mailto:fractal=
clone@gmail.com" target=3D"_blank">fractalclone@gmail.com</a>&gt;<br>
+F:=C2=A0 =C2=A0 =C2=A0package/brcmfmac_sdio-firmware<br>
=C2=A0F:=C2=A0 =C2=A0 =C2=A0package/rockchip-rkdeveloptool<br>
<br>
=C2=A0N:=C2=A0 =C2=A0 =C2=A0Jens Kleintje &lt;<a href=3D"mailto:scooby22@we=
b.de" target=3D"_blank">scooby22@web.de</a>&gt;<br>
diff --git a/package/Config.in b/package/Config.in<br>
index 243b390d1c..49bf37e1fe 100644<br>
--- a/package/Config.in<br>
+++ b/package/Config.in<br>
@@ -438,6 +438,7 @@ menu &quot;Firmware&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 source &quot;package/am33x-cm3/Config.in&quot;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 source &quot;package/armbian-firmware/Config.in=
&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 source &quot;package/b43-firmware/Config.in&quo=
t;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0source &quot;package/brcmfmac_sdio-firmware/Con=
fig.in&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 source &quot;package/brcmfmac_sdio-firmware-rpi=
/Config.in&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 source &quot;package/linux-firmware/Config.in&q=
uot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 source &quot;package/murata-cyw-fw/Config.in&qu=
ot;<br>
diff --git a/package/brcmfmac_sdio-firmware/Config.in b/package/brcmfmac_sd=
io-firmware/Config.in<br>
new file mode 100644<br>
index 0000000000..6fab682d7b<br>
--- /dev/null<br>
+++ b/package/brcmfmac_sdio-firmware/Config.in<br>
@@ -0,0 +1,6 @@<br>
+config BR2_PACKAGE_BRCMFMAC_SDIO_FIRMWARE<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0bool &quot;brcmfmac-sdio-firmware&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0help<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Broadcom Bluetooth and Wifi firmware for=
 various boards<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0<a href=3D"https://github.com/LibreELEC/=
brcmfmac_sdio-firmware" rel=3D"noreferrer" target=3D"_blank">https://github=
.com/LibreELEC/brcmfmac_sdio-firmware</a><br>
diff --git a/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash b/p=
ackage/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash<br>
new file mode 100644<br>
index 0000000000..0cff4fe397<br>
--- /dev/null<br>
+++ b/package/brcmfmac_sdio-firmware/brcmfmac_sdio-firmware.hash<br>
@@ -0,0 +1,2 @@<br>
+# Locally calculated<br>
+sha256=C2=A0 52eb7cf8fce423ce760ded49ef3f5c3b77db70deab6fb0e50f476e50298b8=
a6f=C2=A0 brcmfmac_sdio-firmware-235def24db2f660780f697099834aa488e910882.t=
ar.gz<br>
diff --git a/package/brcmfmac_sdio-firmware/<a href=3D"http://brcmfmac_sdio=
-firmware.mk" rel=3D"noreferrer" target=3D"_blank">brcmfmac_sdio-firmware.m=
k</a> b/package/brcmfmac_sdio-firmware/<a href=3D"http://brcmfmac_sdio-firm=
ware.mk" rel=3D"noreferrer" target=3D"_blank">brcmfmac_sdio-firmware.mk</a>=
<br>
new file mode 100644<br>
index 0000000000..a7f3ddb059<br>
--- /dev/null<br>
+++ b/package/brcmfmac_sdio-firmware/<a href=3D"http://brcmfmac_sdio-firmwa=
re.mk" rel=3D"noreferrer" target=3D"_blank">brcmfmac_sdio-firmware.mk</a><b=
r>
@@ -0,0 +1,18 @@<br>
+##########################################################################=
######<br>
+#<br>
+# brcmfmac_sdio-firmware<br>
+#<br>
+##########################################################################=
######<br>
+<br>
+BRCMFMAC_SDIO_FIRMWARE_VERSION =3D 235def24db2f660780f697099834aa488e91088=
2<br>
+BRCMFMAC_SDIO_FIRMWARE_SITE =3D $(call github,LibreELEC,brcmfmac_sdio-firm=
ware,$(BRCMFMAC_SDIO_FIRMWARE_VERSION))<br>
+BRCMFMAC_SDIO_FIRMWARE_LICENSE =3D PROPRIETARY<br>
+<br>
+define BRCMFMAC_SDIO_FIRMWARE_INSTALL_TARGET_CMDS<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$(INSTALL) -d $(TARGET_DIR)/lib/firmware/brcm<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cp -dpfr $(@D)/*.hcd $(TARGET_DIR)/lib/firmware=
/brcm<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cp -dpfr $(@D)/brcmfmac* $(TARGET_DIR)/lib/firm=
ware/brcm<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0chmod 644 $(TARGET_DIR)/lib/firmware/brcm/*<br>
+endef<br>
+<br>
+$(eval $(generic-package))<br>
<br>
-- <br>
2.55.0<br>
<br>
</blockquote></div>

--00000000000098cbb806616cba70--

--===============5847160854656177724==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============5847160854656177724==--
