Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5BE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oruE19XO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7CD760C06;
	Thu, 24 Dec 2026 10:59:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d5j0r0KbZP08; Thu, 24 Dec 2026 10:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D0EEC60C0F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109974;
	b=bvYH1VYQO6qj3x5nKGpBtKya7HVz6iGwY10i7vQBzjBOmARVoZMDvW20MysW5RSjNRBt
	 Wtlzd69GKSYqrKA9aTJUwlGtOLXa7LGnh8L17q67x9dz2ivaP9FByJ7eRUmrMzLXV3jyZ
	 NNfos9FRLWOw1O2GaaP8md6VNtYgRFpSzuqknDc/7bhkxm/GYLlQp6iACwnUdEBnjTQrP
	 vHpXH+Zpx5pHcYtoZmH1RpWzyPdB/cli4rOvOIKAWzIKCfLi1WgKG/6f0r5az2mv8ocvY
	 kKWy/v+kpuTKnCnTApwkxCE8GbW/giPoRUC1yIqMR/v9CT/BNjIBTp/iCidRF7jfB0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OBMoD5GnZYxUnuWvSXZRmmRKt4b0xRt3xnXK2aV3VDo=;
	b=UOivAUsCGVkDrgb0uL7tCeisugkXITvbgGtL5wbsNMHBFCy2roN484gZn2N0cbs6WRoB
	 H3Ze2g7rlrMXFs3SnchgqhXpuP8aBc4seSSF0rQyAX3b3MXV9dzcem+Erq6LRGaJIhMlu
	 wO3u90ceDLBjka1rEkwex3S2h93qJzr2jNqajmGQD4Vv1ZnLap6xVA9f/yKBvr/GbcOqU
	 g+7VM9+ZZHP1hvvpDgpYpLk1X/lorSyh5qpEo2c4UXHaKPTHm62z8pKL4RQik/eV5i3dY
	 pdRC6oi3s/WLAjU4t2TkRs4dwd2OSicVrTL7e1ltrnGD2Jg4jtGlBLHUyTnEVtvCpRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109974;
	bh=OBMoD5GnZYxUnuWvSXZRmmRKt4b0xRt3xnXK2aV3VDo=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=oruE19XOb6qtT0lppEcMWeCO9oodILmqLoPbMfputKqkhF/oa0pz8xbBxwyGEjbcF
	 r+oga50vNJ+dhsp2i1r2k4ssIXxw0qPrlyjwHuHneOU3rAC1J9w211bHNmbOnmROMy
	 Yv4lWlueRqu1HH+b5QCTsIISr3qX4Mls/f50PfLXQbdZkbbAjWkmUNol9li8nLSzBm
	 kDIDVExL2TLShG/C2/iv16qgTtSO1xXqAZlnVZX4L1oqNaCchffV30SiJbEHziBE8z
	 uRxh8hymdFVxn8+/iGt29nhF/fBhz3u/lIykUSny1VEhWRjMw8rhtalZrhty0Vpxsu
	 ObEf9ACWOVGVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0EEC60C0F;
	Thu, 24 Dec 2026 10:59:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B413C330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 96E474042B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JK62arLKqAcF for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 714674008B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 714674008B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:29 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso20524725e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:59:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109967; x=1798714767;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kTo89/THIWflXBmQ9mbXd+W4Ctt87E3+tLF/7nwV3a4=;
 b=FkCoEv35Ilz0o6oRo0A0S+3nC3Vph8+2WzbpfZ9eLpgdC5vbDULdmjHHN9cbfzzEU0
 Xqd6qF4ztuVMWxWymAt94+tWQvbV2lC7JO+VYJbOahvR2l9vIoaHRGQHnTKi4uxuP1K7
 MlHrFppEvwDyX0K0KHhIxkkIhjQdi181Xkt4Muh0Rb2KNPJgvHsYSABeJH8JQ6/NhjKE
 JWNLJ5fSmQhHRLIqsj3mkkMqnAdfn4Pgy4ZgZCE30CHbJTf1MSBZgHIPtei42p65i+S3
 UIu/Buyt/dbd5bDzG1S+pG4kox5jHilirElDjzk/+HCp3o/YPLduak11s/pjwleuP9iw
 6W5g==
X-Gm-Message-State: AB4q+uE9M7DFo8w0mUmGG8fJgtfUBVxH29/pp4M82uyqwwYJ5Eo1Nv/f
 nycQDgc2jqiZlwjlzSKb2P7I91mAAogCr+inBgbWNayN83xwsE4dWlWnQSbLqPnGh6HEqs/Fb+c
 F++V65Es=
X-Gm-Gg: AZFdTZduexuK98QozKC2Q7xW0qe5cZtJbTJUCsvVBJuuipfYoiw8OULIkc9GiEXAWO1
 w/f/68rv09Uz79HK3m9lWFI+7X2SZQERrp5rzC28FK1KOk0/VgN6LiG/nds1IhAgMDcBC/nsWiT
 bggH+J1kja1k7QA4tt4IrdPQXIq1ZqH84T8mASW/YWhl4Q/pb6W5imOtv+g4+3fkvRTDJ/8scky
 ApbwIVkgsU/vubB4mT3qjfKFqIOBuOdYN3xW48ipWmilOiORsFtDta40mYTR9SbpdIRC9QHD5x/
 unPHkNeeLiKQUDFKXxJ0GhcROibMGs0Z9H2iiiFEaL27NksBedi4nujZ/DBLEwUCoXe2Xd/QuPh
 0E2dUVR8bejkvztnOAAUAzRFWgWtctfFX5U2DbqGcB8S+IIRrRw3a2Az/sIDyd5/knDdAOx6Vq5
 3xUBTccaQuKMEJVpszyybcIGN0u6gwqPvDuWOcZ9Npffthk9IkanHw7DGKTVo253WgjsFVAKSeg
 hf9HGe18lOkxWYY1/izJhnS5fZGJQc9ZOWrlXDzPYkX/ngfIjTvDOZ/leKKyizo4xuhs0Pw3CrI
 DwqK0YRVNQfPn+3S+BJJUJ5rNbHskoZiVM0u3VDkz/oG8PxMUCInKycqLMznFMsusHu1b/M+pw=
 =
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id
 5b1f17b1804b1-4bdcf8b771cmr163759245e9.8.1798109967338; 
 Thu, 24 Dec 2026 02:59:27 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm64067035e9.0.2026.12.24.02.59.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:27 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:59:24 +0100
Message-ID: <20261224105926.690005-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <a88d828c080f83e1626cb5656d5426ae9e967a2d.1797694348.git.giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 06/15] package/llama-cpp: fix build
 without tools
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> The unified llama binary is built by default, but it needs libraries
> that are only built with the tools, so without them the build fails:
> 
> app/llama.cpp:1:10: fatal error: build-info.h: No such file or directory
> 
> Build it only when BR2_PACKAGE_LLAMA_CPP_TOOLS is enabled.
> 
> Fixes:
> https://autobuild.buildroot.org/results/176/1760eb85232f59243694663fefdc16b1efa584f3/
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.11.x. Thanks

> ---
> Changes v1 -> v3:
> - no changes
> 
>  package/llama-cpp/llama-cpp.mk | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
> index 8044ca05b9..3dfc82813d 100644
> --- a/package/llama-cpp/llama-cpp.mk
> +++ b/package/llama-cpp/llama-cpp.mk
> @@ -43,10 +43,12 @@ endif
>  
>  ifeq ($(BR2_PACKAGE_LLAMA_CPP_TOOLS),y)
>  LLAMA_CPP_CONF_OPTS += \
> +	-DLLAMA_BUILD_APP=ON \
>  	-DLLAMA_BUILD_SERVER=ON \
>  	-DLLAMA_BUILD_TOOLS=ON
>  else
>  LLAMA_CPP_CONF_OPTS += \
> +	-DLLAMA_BUILD_APP=OFF \
>  	-DLLAMA_BUILD_SERVER=OFF \
>  	-DLLAMA_BUILD_TOOLS=OFF
>  endif
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
