Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A330606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W0C/gPe+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B55D40D71;
	Thu, 24 Dec 2026 10:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FQJ6OJ1Qei94; Thu, 24 Dec 2026 10:58:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4AD1440BEC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109934;
	b=gDbM8aIAVRO2BFc9G45bvZCmRxUDANavxLqoc7pCN/ra26jQYefJgvLGBE2nKonHU2VD
	 InBGoYyeQjINT9Zl4d5t0VFiGaHDGUmpt/i2ezTEKC0+b+zdawExPtNXT4j228++1/ju7
	 vUHd69UVac5kj0NqMVzIr1DEs1DHV9IQL8onaSWnMf/ML0zpfEGB/nDA4PapmrP1fXZyV
	 SosQN/vNW/G0l2+eJaWSNQRN55j5XvASk51OMiTFg6OB4Q2CECZlkKZfL9qbFowJ0uc2g
	 dB9gXeBIBE5bciM0GqVVVau/jIQECff2KHzbTc4Q3b9CexnjO+8QBcLe64wnG54NgeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XmmrPPxgD3aqu0QPqCA9zrBuKWNX0I5UQPBo21T1gb0=;
	b=WawKp9DsLPOt7NbExa96JfSbgds5psut1ZniD7GhXRltX2ohMDxbEK+fGYIx84sKURwi
	 tIjuRCwSfNmFVMAjjHhEvWPANk4NUb4PDkfitp7CrcWCn19kvFwdvQIEHGzKat0I+uv+B
	 kb5A5ISODElkUXW8iVQltwHBKRQ2ZogE9Gsh+zGqD2+8fvkVlN4YYHrRaaMs9/z+rxkYJ
	 8NMXYVwkFpf4CKzBrFIS0k2/btyUMs1SPyzAckRaolhpDdkJ89Fog+a7B9HIabqYmkne9
	 Rd/+x+A7MmOWwu4cPYXX6a820ceYPlNTI21hhUYHS0B/m4yUaDxggDsZz9yujWS/ZhQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109934;
	bh=XmmrPPxgD3aqu0QPqCA9zrBuKWNX0I5UQPBo21T1gb0=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=W0C/gPe+i8Y1KLfFGbHjPoKPTswes6vCewMPG0VHjz4Z08QAbZmlGWcIflaxo3Wom
	 ABM2aaQBZY8Qrz/eZEedozSpafnnlPf5ubn2uLAmyilT971b6JKoPsPq+0181gGi7V
	 DptwXX91Nx5NSjd1D5f35HNR75cuWr6t5fn0c6GnQQ9InlLxxPhoi65wQNTQHC0/xx
	 +EsaF87pNPIirXEzdYBbZM+V16UJ+/gA1Y0CFlSTVo0+lW7HnvEF5sTR82RaIN0n8D
	 JsT1aDn0Yt2PFFKZLA+muOmVViPlM60ZCkaW+gAYOGW2RMifDdpU4jWlc3i2HM2ChH
	 ZU52wFttjMKHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AD1440BEC;
	Thu, 24 Dec 2026 10:58:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C052330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 08A4260B92
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FFP0J5yo-isz for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 19C1260C1F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 19C1260C1F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:50 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so20350735e9.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109929; x=1798714729;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g6QmIcN98dAgoILiZpcDuhrtwra2fCjjkmwTZWGZLAU=;
 b=Pnp5czM/hz5JV4Y7oej7g27hPiXmWaEI3QKe9sW5VE2aXclbF9X8pDVoH+byK8a4ZW
 tPAfqWsjcY8ovJMDESG94QoZ7Fxr9YFghw4XYCrFNdhlU67Lvvr5TWrl6xxqswvoNCZq
 pDrHKyb+TlcPy/kmmlpwD3h0/PWu6ubiR97B3xeY3e+J0MceYeGoEqxezOZkTYPQz5iC
 nu+YoaH0MRhl+8llFBfhxGZiMcDsbO/4h6p0IvSdyP778+ne50hd98eYlEXLzA8m6rS0
 eYRGIfhrdIbhdRZ5p/Uq6xZvm1JdH/zxn1R1b/590fuXe8YfAUMBy0Gr2JMuRo0ZBYIi
 c+KA==
X-Gm-Message-State: AB4q+uGJCEz9cq5qEbNmpzeWp7OlIXq9n7fDgny5/vPpeRp20X2Jf+RG
 3Hiw+BlbqIdSoaGnxIFe2HL1oqks+3gDU3uoORuKohY6aR1SuaA5RtVXKNKMMXgDcfvfhpcpmOa
 oIA80zRc=
X-Gm-Gg: AZFdTZd6CS0dYa8Da1/e5xQMQBZXrPkfN5+MoPMFB6G4cRNIQ2TUfHTjg9WJkBa1zkn
 TD2+ERFoOcLrN1v2+ujnA9CSOjdU93n/4vhWtDbZzOw5gRvE0HYhnwmwlLbdE8+tvnlDy1Smg88
 Fc7SJuCrtUkDMMoAnBSSBXW0Fr10pLb1TGLDzAizrA14KSnq77apUJxdDAYCweGVXPmrMS68tuV
 SsqZtroxCdYaCe9nzrhwCBKnAnvGi8jNcZX5TIUTm8GRGW3LKSxC43PGeoLf366V85Klo7GS6gU
 IWssnli5rheHEiPPBY2lHwhGM7y6aEu4faR49tPJPvhpzKo//dlRGZvjAcMiFevhVmQIuHaTGei
 2oYdyYT7ChJf/5KZ2GsAtQCs1p8Gcbyvf6dZxX16RonLj//Tavw1fKXmK4CrsHFpJZM2U6EGMX0
 Wi5kwGlL+KkssLCiLO8zDPqEC7B2bs8VLt1xZ9CbLUxN9oALcCNPvhOUAk87U36z1PBG2A29O1m
 87QLFw/jXQGij6JK/urxw8DJq9LLIkhGdKbX98QAU+Klj+ESzmdY9/DT0CLL7PcGS4bDNKM4vz8
 lQaZ6WvmeW7XtdwD9gCqNb+Nq+8nHy5WguNJdQ3fiCn/sMSp7mMoiTUB3d0m784gvXfCe+ogrw=
 =
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id
 5b1f17b1804b1-4bdcf8c0893mr124872315e9.14.1798109929042; 
 Thu, 24 Dec 2026 02:58:49 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm18684088f8f.33.2026.12.24.02.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:48 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:46 +0100
Message-ID: <20261224105848.688805-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216141218.2355206-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] configs/amarula_vyasa_rk3288: linux needs
 host-openssl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> The multi_v7 defconfig of Linux 6.18 enables
> CONFIG_SYSTEM_TRUSTED_KEYRING, so the kernel build compiles
> certs/extract-cert, which needs the OpenSSL headers on the host:
> 
> certs/extract-cert.c:21:10: fatal error: openssl/bio.h: No such file or directory
> 
> The build currently only succeeds when host-openssl is built for
> U-Boot (BR2_TARGET_UBOOT_NEEDS_OPENSSL) before the kernel, so enable
> BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.11.x. Thanks

> ---
>  configs/amarula_vyasa_rk3288_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/amarula_vyasa_rk3288_defconfig b/configs/amarula_vyasa_rk3288_defconfig
> index cf99702d0c..f26d55674b 100644
> --- a/configs/amarula_vyasa_rk3288_defconfig
> +++ b/configs/amarula_vyasa_rk3288_defconfig
> @@ -19,6 +19,7 @@ BR2_LINUX_KERNEL_UIMAGE_LOADADDR="0x02000000"
>  BR2_LINUX_KERNEL_DTS_SUPPORT=y
>  BR2_LINUX_KERNEL_INTREE_DTS_NAME="rockchip/rk3288-vyasa"
>  BR2_LINUX_KERNEL_INSTALL_TARGET=y
> +BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
>  BR2_TARGET_ROOTFS_EXT2=y
>  BR2_TARGET_ROOTFS_EXT2_4=y
>  BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
