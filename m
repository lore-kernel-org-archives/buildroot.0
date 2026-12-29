Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25F1606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 02:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hG13FF9X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZICvbOv4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AEF34040B;
	Tue, 29 Dec 2026 02:24:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IvVzdFEHlhXP; Tue, 29 Dec 2026 02:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 00663403F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798511052;
	b=Jy5p2PoJc9qi9bGXagaC492r2DrBT9y5SxhkqkU6uR6Ropoze5ZoNEzEbcIkH0EU4GHa
	 XgtjmoUhTgKym4b1o85hnLBqa0YkkRy4CxGlJoReEWjiYeimcvz7tKVgEnoVl07sFggmY
	 ej7wNnlPKzgj7qC0ZOZtOf7kH/wzmWQvyYnKILpkvLd0eqq78wV7/yc/jFiebGiE9NTXL
	 9c6dwRY0AYAt1WmVIWBA/Q2wTgubGtmWxx5VOHA2/PiXMwg8J2A97eNNEkIJwOfF6E8lK
	 0czojw+7vcdnUFx4pocStMEoMpAgMsUbTeh8jIt8MS0K+NKhuUBLkwNQBKRetawkK3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798511052;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZtnrsD6YtyTxsaPXiSRJhrfBLEd+8sCb2TASajwhU8k=;
	b=qa84AujPTUHnlVGJJPuYieZ+T6sSuyM+hxaakTnSuTRapJe/n2rWnMXKCVEYCF3sqj2M
	 LXxsN2EB7AJStG0Fo0gcjfzsnZ3guPLrnsizGVNylQh07PXcbQmoSqA+phjilnIm9rT0r
	 +ueoYfyBifLwrtPa9erM5Of1+dKQRFNhQRhUi3c/2UOBkTmO1wlaUrYAFbOx6S0p9HM9J
	 N6Z4Mo/hDlrF7As0A+kJfo5cY7BvZ/YARY/4dtjjHUi0jHMQgqgNm+ltVWCtJ4FqiHasT
	 lxHb4bATPlnhtLzHHIRy6x8CLAznchghF3QY9DzYh7/eIhJ2+zdn5SkJq+o73DYVgqw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798511052;
	bh=ZtnrsD6YtyTxsaPXiSRJhrfBLEd+8sCb2TASajwhU8k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hG13FF9X3UQ9Zj72HrUxJNZ1mlJK1n++hfw4QjpT4/F80vgswLJsKhgZHsDHnDCzx
	 KhwDaMn8UU+HfwxSCM+ORhLIwPZnkE38QaYnAiq8GA5bj7NS9qLe1ucPjEopFc90wt
	 zdX4kP3q8ykfMByuNCmBl382i2t7pQtiX1uhndZOAt0HvbcSGzawuJLo4hE31Spi90
	 om8+Tgx/hnQzSwmKv+NlvrZIe2oef29CkJ5SlrWnAy9UUdDBSsLAuxsa4NqBLsnoFq
	 +I2B/nx+/4mLQJKoPHoyvLaDPN0qnNv9qAXwbxsjRZfVTqBA15Hr4tE68UnEgOaH2O
	 ASpkzMYz9ueFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00663403F4;
	Tue, 29 Dec 2026 02:24:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 590D33D9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 02:24:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A677400A2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 02:24:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z98e_DhCA74g for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 02:24:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BC85340087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1032"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZICvbOv4
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com
 [IPv6:2607:f8b0:4864:20::1032])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BC85340087
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 02:24:09 +0000 (UTC)
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3bc45398fbdso1719236a91.3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 18:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798511049; x=1799115849; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2QOHzbHPNwpt+03alw6yA+oSy4LWho5NzYj0hGFybJY=;
 b=ZICvbOv4vsaWtqqWZceyriTw3jXBB0SiE8W5ASzhKykm0cWpOJzDjRURjwnrqlW92g
 OUTGUTrv0TPckKcXHCiDj7XTjknKKem1qVSHgwtUdWB+1lqHfLAep6VNVIBLtF+BeOEH
 7UsPr/SMgpeAwM7Arou3OZvfyL4Tto6YbIg4o68MvNtCLV1sRsIA+3Z+QvwHbApkKe+T
 SjMzOGzcOUoC74rbNv+jMtELY3Kyww+nk/me2aB2i/KpdqzwBtdDtpa27lrG4aJ2STho
 UJ2olfYLBbiLO9bKZZlt5ulNPHUK2zUKOC0uw7QHOqB8AK2SRDYHok5PVRRgAqaCaNrL
 DtDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798511049; x=1799115849;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2QOHzbHPNwpt+03alw6yA+oSy4LWho5NzYj0hGFybJY=;
 b=LwuOxON2E4kLyljN9ePBhSkHH+y9UxMqLFl88FyEQkpD/nuO9MW9nk3qUtxUTnE+1k
 wyORcVl7aFCYf9ChVIlJ3mfoQE19v66SDdItPpC9GQk8vKVEvi8yA+D1QqikqPq7ZFHW
 piTv9xQEd0aguoXcnN9Dd5IFSNkn2QmB4oJLDwj92UM6wjrmQ6LTLZdQq9kRSQotfKnW
 vZbSMLrsglLJeL6cBVhXMQieNR7OqIzOr1KfZrcuhNEurnE+oqlkp1hDdqV7MKKQUQcO
 H+uHurs5PNafrJdk3XeDnd1qebj+4NdDD/SFUAP97w0KZ18+O9UlkpeNVfjvJTcgp1LH
 ibMg==
X-Gm-Message-State: AB4q+uHJtoKqULSgmua0liiRijF+7iB2G65aRRVICZe+k9u+t/9nwttT
 2p6UL+UzV3RKMau885AA57i1clp/DSF/Yj4+r+9Gpt3dnCuapL3K0+sk1Ju/5w==
X-Gm-Gg: AZFdTZc+n44mjKdlSH6PPvT2fIBa50eGzfy4tx+pZuOmc+HwYc9vkQCOmT3QEObzxvY
 z8+6p69AwPjEPHptIi5QdWZOUjR37E2yQZG9wfrtU3BFI8/WcKiuVYM/aL5+MBR7M7jRA6VhDSp
 gshkhAMgtOPo1NO4Rkzm+Rm3ezwsLtGbjbTkmeWYuOcz5rYvyXOjEzCFNirbTOwYExIe84IEczi
 kMckOabD1ZGo7jJ8aQunCAmqo2f4WM/KEfDzcMiGwuBxSyg+AiYrDuhG+zUw5cJMETinjGM1fV1
 hr7bbsS+aD68OzJuobr2MvzLwvBrd2ZUurXhaoy/PUdxwJ478rM89BdSjyr23e8ZZxu6d/KkxYY
 gkn3qGA6j71Dcd5UrBvV6xde9SCht5dxXzYvGzEMYDEsRukt7OFGF0WAhUryGE8s8tdcX2fFy1X
 mUwTSHCIR2x0XRprOwi7W1OMZZx5HD217XHrOAbbbjQrT+2p7iMxJEQsTyjecW2Ew1sk7zN9ycv
 pDvbCPyCEw53FeoNcvtOmdmt3wz81uXaJRpvCUtotDrGt5+M+0qYZMLEiJjOkPW89BULCzIQVha
 ap0ZTj13906HaVBqIobO6qMpOD994lBbGielL/OLlP4gN3vGOoBGBj7VN/ssfJggPkktyX3zMLM
 1w0ui4x1hKOwPGOsw9Mw2/nJETxPEpeSkHhw3scWPNKr0/ruzvtD+7WMF/6T0zOJDEbykHpVaqH
 4610JgBGIuRjHDfrwr9DVcA507/EM=
X-Received: by 2002:a17:90b:48ce:b0:3bb:c239:70fb with SMTP id
 98e67ed59e1d1-3bbc23972b7mr18564894a91.11.1798511048741; 
 Mon, 28 Dec 2026 18:24:08 -0800 (PST)
Received: from arch.localdomain
 (ec2-54-178-59-93.ap-northeast-1.compute.amazonaws.com. [54.178.59.93])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb830e7970sm43860825a91.15.2026.12.28.18.24.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 18:24:08 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: jerrysteve1101@gmail.com,
	thomas.petazzoni@bootlin.com
Date: Tue, 29 Dec 2026 10:24:05 +0800
Message-ID: <20261229022405.1449238-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azIk6keXZdzzmYHx@windsurf>
References: <azIk6keXZdzzmYHx@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/alsa-ucm-conf: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> Applied to master, thanks!
>
> One thing I noticed is that this package installs quite a lot of
> platform-specific files, which means that on a given platform, only a
> very small subset of those files are needed. Should we plan a
> mechanism to tell the package to only install some of its files? Or do
> we assume that if someone wants to cleanup unused files, they will do
> so in a post-build script?

Thanks for applying it.

Looking at other distributions, none of them split alsa-ucm-conf
per platform: Debian, Arch, Fedora (alsa-ucm), openSUSE, Alpine and
Gentoo all ship a single package with the full ucm/ucm2 tree.

So I think installing all files and letting users remove unused ones
in a post-build script is reasonable. If needed, we could add
per-platform Kconfig options later, but the ucm2 layout changes often
with new hardware, so that would be high maintenance.

Best regards,

Jun Yan
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
