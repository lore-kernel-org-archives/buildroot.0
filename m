Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4EF606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 19:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m3CKa+Tr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Krpwnd6O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 09939405FB;
	Sat, 26 Dec 2026 19:30:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iGitqz6nGuGE; Sat, 26 Dec 2026 19:30:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 24C55405DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798313423;
	b=nYKeZ+At1Yvk6/uZESvAErFxDhi/ZGVAuFk5GU5Ft0DrclI3BqCgDGZAiXAqvuV9q+bC
	 pmq33/q8moJ501AEC+Rfo1KHCUJsO1bNfJqwDqWnW6Mtr6r3xHg8rG19UYz0h7CUgnL4z
	 fS3IiGS36GuJT1Qa4nyRvWjiGgtIrzcZbJZyNB22SPm4aBzLWlAAQtgMsUptKPpnb6YI8
	 XMOpXOXX+rV0iDMTD+GDhbU33R0H+muabNTN0YEC1SePfcYc2KdaNzmR2EyTBmd0AuORI
	 27M/WfoCQzFKPHzkQUUBpPnPzmArPk2DqB2Qa8rbp6ZchyGYu6oSdBbjXk+qIQ+BH3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798313423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xvtTpBqqUQCyqsEU/fwrA2F1JUaKcCaXn+a+HZA2TTk=;
	b=BB+7RnKXEBramaqyvJYO8UK5apzWNZOPZmptpjQM7u1VTJJj2CxXUzWav5nugWck88k6
	 N7L+naArZjkCdF91c5EIsS/vLPJqFuKpqcsgPGFcb+pzhbZaUqdPtJfxNtw5o6srIj+nW
	 s8fiNNAfd6JE80tehkv5By8WjPdMdo0t0ckoldV+OG6YpXKLtWZPgOuEJp1lRAncrqsWz
	 BLjObRmHh2FsY+b01HM4nBGvs3A/lU0Q4jzxL6F2SaQpSrC8ShTjBtGwCvtHbRL3VyTzR
	 8eJgQn+YlxJrbvSiu1qtq31yj1anRLj541ATGHajj/JR9HZe9RsNUuOxTVdmvFYFFNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798313423;
	bh=xvtTpBqqUQCyqsEU/fwrA2F1JUaKcCaXn+a+HZA2TTk=;
	h=Date:From:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=m3CKa+Tr7F0mVg8JdbegkmvDBSA80djUdPtm8pJXG8H+Dtp28xz55zBatWrTwkP2Z
	 qgGoZZh/U5IufPaC1SBHwTEtQczHYQ+RfNcC+eXwrwKSS0zrZwAZv/GKpDDXe1Z5R+
	 iaTDRpC5LDqDFMPGz5Sk6plIDnQ0BPX35+y1lMuiEbTAFlQi2nH2G22BLu2gobGbKG
	 Pa57TT9n/XWENh0qeBxGnXxadjiHhZgC+vndWXrlzdN9u+N57PWjFJ2K1GLw+lNGOc
	 9XLzn1Rj1pwoEsk36aulwV2jqAIKWAgqUMhDg/tH2Kfbq5ARhXogeZqv1+WPoSFg8E
	 Vz7XNpMuH9ZTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24C55405DF;
	Sat, 26 Dec 2026 19:30:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D03BFD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:30:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6E4760604
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:30:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HvZzS4a4bma7 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 19:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AD3E160600
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Krpwnd6O
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AD3E160600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 19:30:20 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c5c2755cafso2615123e87.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798313418; x=1798918218; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9nfKDAUL5ONFS82ojH/jWNGz8uZZhBKAaIEYd+eO/R8=;
 b=Krpwnd6OybpNX2C695QjpwMqRMutNuaaAlqmYHIdveiC7s1OX8jyHkM+CAmIwohNMe
 XRs3q53tHq+QpXKxMwGwkdbj3nywXZB83cyboILLuRVK/njW6Zn84UfBZ8fLa7oYi6Xd
 S0F5ym49sY+U8pRKCaxvfLEJ5Sut8HPAaZtqgnKrvmXBSWNh2Xm8GRSyNsfTWoaAinLV
 UNdZUz5+9Hxh640+S40fHxrYxwk0jaPdyJZpiDQUZ4FSEPNAXh+drbzsrz4rpwBw6osZ
 76GvZYNjknQwhQtVyewg4wg2Xx3P9DjghkWnRWs0un3KsiaMw5MJ4wmvCl7OrcjKu6rm
 6dWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798313418; x=1798918218;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9nfKDAUL5ONFS82ojH/jWNGz8uZZhBKAaIEYd+eO/R8=;
 b=g+ee4SDe4PqpYzk51yghsiNgLGH4a8QKmBKqo/EKGi7OiKytJhgla3fNmn+WQjmGPW
 jHC8+e4hwEE+ZhjgAKR1RaVaF1PszEyMyqPHVWNIo+Qk/JHAqc9C5WLU40tZZj4QbAZf
 HrR2kOyNzltzwlTcZkeuJ67sY0VQq6Xu8crocu48wfJRKPIBS+eDfxlE5kYMx4qW5ISW
 aITZt/sJjoRzhdY3JiOiyt6gyyHQ7d1E+GGhZs0v18CJQ8WyPyJOJXNpk83J87ete1UO
 ceJNcFYgvac3470d0Q+jK2d4KW8COM1CTNzHPmh0VWAsZ0YpSGIKROr9u4DyVxAvOevT
 yfrg==
X-Gm-Message-State: AB4q+uHdqqdoSg046KBSInCtAPdf+4Ikjtjwwf/nVKUSzxvHJ3rssOMI
 7olC5IyQAQJ2vUHsbPTbj+jnH1qXhfJNRusUUXI8JeTHjN4KqrxI/iAM
X-Gm-Gg: AZFdTZdyzZ++pjzK597t6A7Xa+kpgGvMB6DS1bAh7vx9vZ/HkBui6D9w0a8r+62LXS8
 pg6TTPDx0g0eqGm1Q1LbYy3MvojNK3DyUH2mz7umTq2OoRLggeGIOB647Qw+4eGnY6odMnylPjs
 d+5TOdCeXgcLefTLTpbw9CfEa+eT8skgKSf6tA1+whW3yd+6Lcpr3gkc5vur/fIx4GGF9RLW69S
 mBFlSEHfb58Za8KtdugL6NZWAiMvr51aW4LaLh7QC17M2GxD4G+HcVN7lTDuw45dbg31xAl6XBr
 jafDYdcRm2mbXa0TXE1nIcuath0iJnEvSspusIgMC46lbCAQ6BQ8IMFraG2Y/YjMd4C2zs6kdHv
 G5+4TuVjOkY/VMyGPVLE4Tf30eMIKgD3vrIF/ZGL8+AypMXsc3lMOTtqbwTs2rDS3TE9Az+aS4t
 yuAVk5G7iwcvRKCKlWpedZ9Vf+WYq6x+5cohpVZqnpXehS6LlW/beg+GUhhcfj5QG9XHIEgGAH7
 0M93wjqBr4eGt6bscOR2lx6/1kjZDAAcId+wjGpUFuJ1Y+YBR26ifx6dIP6HoxAvt5V5yHHmPCk
 IFLJRjgJ19O+zCd2vOPeyJxIVZTB/aVbEIuLdF+NxL9W
X-Received: by 2002:ac2:4e01:0:b0:5c1:4ef6:ac11 with SMTP id
 2adb3069b0e04-5c59ec65cd2mr3418017e87.42.1798313418190; 
 Sat, 26 Dec 2026 11:30:18 -0800 (PST)
Received: from curiosity ([5.188.167.245]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5ac4c5d6esm2486409e87.76.2026.12.26.11.30.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:30:17 -0800 (PST)
Date: Sat, 26 Dec 2026 22:30:14 +0300
From: Sergey Matyukevich <geomatsi@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azAVxjVHwQkaoftY@curiosity>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
 <20261226182332.679010-11-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226182332.679010-11-angelo.compagnucci@gmail.com>
Subject: Re: [Buildroot] [PATCH v2 11/19] configs/orangepi_pc_plus: use
 common Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>,
 Kanak Shilledar <kanakshilledar@gmail.com>, Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 07:23:24PM +0100, Angelo Compagnucci wrote:
> Use the common Wi-Fi setup described in the manual: the board connects at
> boot, and the network is added with wpa_cli.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v1 -> v2:
> - none
> 
> Depends on:
>   - package/wpa_supplicant: let wpa_cli save the config
>   - system: add an option to set up Wi-Fi at boot
>   - docs/manual: document Wi-Fi support in defconfigs
> 
> Not run on the real board, a test is welcome.
 
Tested-by: Sergey Matyukevich <geomatsi@gmail.com>

Regards,
Sergey
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
