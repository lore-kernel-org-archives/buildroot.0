Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52245606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 07:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gvKm9i2c;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ffey4/ho
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C2BC404A1;
	Wed, 30 Dec 2026 07:59:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xshdhtPe0xNF; Wed, 30 Dec 2026 07:59:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4BCF540306
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798617548;
	b=P645/YG/XHOcQz5tg87JTj9YP5yhYlNv6TTA2hXDhAf5Z4k7msFmD+GtTm1WjmB1u+vI
	 Ejasj7pA6YkkKsw+opd675B4qSo30oeHhlboyvE4W3GI4w+aTgv346Ooxr90Fd8ysN9YY
	 zIOdNDrzQv0qEo3sjRkaIurU3ccWIGheX7P9f7pZEdI6beB7f3mqwVdmKS8zinFmtbd8z
	 tMkVMxchfhIq9BQoxsvH984i5qSxun6HA5bwo8C+wH/Q8yGaYdfDLAfPbBWKF6ruTHTWJ
	 cvYLMBsj0VLAYzEtzF+dB/6Uoi+CryT2g9liozswb2qVeFNARSy5Bj33P2/NqS4PZ4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798617548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aq4WF/AhWYulxCHyAedm4SwIH+VSHtm/JHBTIl17YFA=;
	b=Vj/JF2rGgx0iwz7MCYWC/78VJph/owSIcEaKSqrdefjqqEPzkuDZ552ghVQinZnNUEgc
	 J7bVHPKuX7q9gJOPUhhMixjap0RUDSXEGMeM+G7AogRfTmRGw2T506v69Esa+BA2J2y8/
	 f5gaL+fET3oFCWJrKXlF2XAiRUsZY6xQ3gTPnGRJGINBFBQhAP0k6kSblv+5yv/XnYOrG
	 WiBqtrxNv8QZ/6fUoddM+1et/O0BBhcfEa6gsxh1vHOIyE4sGyj5i9DnqmhkbwQYylmVM
	 a7d1UEl/WrUMPNQyK0EkApxKC7AbNdF2jhJr/gpti34XAM40pfm+H9ycBieD7gBShqw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798617548;
	bh=aq4WF/AhWYulxCHyAedm4SwIH+VSHtm/JHBTIl17YFA=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gvKm9i2cOG1kkoC4VflZ49ec865TCGjKrI/wXHu97sX2fVjxyXWmO3p1/ZFu5iXIJ
	 PTPG/2wCZ0RLtz8qdMVvHFTBMc7WAk7TCiZ3zYwNjv+BuUB0vuoSo2mF4+jn4LuG+U
	 Y5/qTDDLy45IvsOSdS6L978wBf+r88TjcEPSw8tx5+Rx1kOyFnT8HCzlIIfsJCy729
	 ZBfoEk4mS0451rPxhBb96ccZ0h722dyWOM0wzJpf+STV0q6KpDjD7x/nshnuEZpKGp
	 hyXinJKA34h7poArBviooYYxXieLGomkVRwLa0YCHrHFUY86s43hvmTAoUmRHkUZ7U
	 ROQVDq7R/smzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BCF540306;
	Wed, 30 Dec 2026 07:59:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0018ED32
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 07:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E60AF60687
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 07:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PFPILhB-MVXb for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 07:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DEC5660678
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::230; helo=mail-lj1-x230.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ffey4/ho
Received: from mail-lj1-x230.google.com (mail-lj1-x230.google.com
 [IPv6:2a00:1450:4864:20::230])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DEC5660678
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 07:59:05 +0000 (UTC)
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3c052d47e9aso58065821fa.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798617543; x=1799222343; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LIwwVmSqcZfwGEckXT4mSuTBZ0SzF47gcGwuvHk0eRs=;
 b=Ffey4/hob15py1Rp5HtGf/yy3I5oegaj2qL5H7ajhOjE6+vhKvqHRnpEkwq3qTeW7b
 UVs5iZ/scoYag9rjwimw1YyNBZ4bhdl95cYqPR1bDg3vyqHWnSKIP3heF1J85lQkxQI4
 O7GVcRpemDbW5+zdVYoi2NRG+Agqc/NgHCXuaIhw8aJWbBP/dCfkTU8YDrQe/SEXzYnN
 3FraNsk3DXXypnk5YqdSFVYdTZ9VXalK3VTQRZWpA6HZZUFrPbx+NPgjHLOrDD+Eopug
 ZPkDptd66ZpkAPeYMo/pVubPSoNwB2bRi+ABZvBHbs64j5cIOMM9a4zrLl6qC+gwwHsh
 5WAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798617543; x=1799222343;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LIwwVmSqcZfwGEckXT4mSuTBZ0SzF47gcGwuvHk0eRs=;
 b=qapE3rIfMn8iSruYNIYJjZhd7nY73cTZkDiVlawzYvmg2maNwWhJkUHa7+BK1gRESe
 +vsDfGXBE+PaDVv06O+Qf8jPmm/b68ZHO/zk3dSdrHGa4D/1wwShBI5I9+yifOy0jKTb
 fQ+PJuCtk3c+rUqEcEZxx+xPxM4gyi8uLN4mQBPnaW09JdlG6gqtWFiMu3GXZINaHXfB
 IwMs++pIIe+WPVGmVjMJcH7JLdwe2jddSrASEpc8fWnoIAB89xYgU2Ql/GZw7tGg81XK
 E2OLcPR0sWNuprzTQO+0pJZ4wF7xn1vV4Q7WAZBRg4TReyU8GsZ8DLv338EgkVJ3cjWv
 HBdg==
X-Gm-Message-State: AB4q+uFFbxCXeZ6I9WQuPilYv3tFR1oPUAaWNjFew7CW3lj/pAdQBE36
 oZFXjcirU8ZuZSzqQttsagC+L2Tn99s8YeJn1GaScs9IAcul29xEzQ6KeEfACQaog/4TZWmvkil
 4RV4IVBQsLuDI0tC2dAvCiYMP4nE3fh4=
X-Gm-Gg: AZFdTZdmYQ8t3H1yMoZUkelAB6rDndczoo6xsngVYA0BfsrRhbih9vlNM35oPibuE9G
 UGrrgrdk8rJK4m/FLqic8NX4DCF87liLQYriT0ofIDeTLj8JoG/nhOA1Rn04qUQwgdGnEV5nj7l
 6SlOCPrb74rg0+oW7yCAW/l2t5/HyVfjTl+lTo5c5PYhXlxPyej/XpNO9WjdYaU54/gKQ6W4gA4
 B6qE4V2OEqwS9AsAr8PtYEMN06sxnwi0XdQsd14gJejxe0QN7awaktQT/Mc9gnWYMHAt3eL0elp
 BFCXGAFSh3OFTrPFaHWm0uz4HSXI1NDIIKHVZp5vBdQ/0j23tNYd/6w/2SFUNTwoiMVETP4a9py
 d857DqS3hwYjIZjjqjb7J2d8Hq+XbFa7ziII6kLgJXfY6YJJQ9MkOFqtlM6p46ho55FCYFnQnF1
 nYfBdxgVQDTkw=
X-Received: by 2002:a2e:be83:0:b0:3ce:5ca1:c576 with SMTP id
 38308e7fff4ca-3ce5ca1cb8fmr1890821fa.13.1798617543011; Tue, 29 Dec 2026
 23:59:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <auIW8EW-9Qo0NFXv@skbuf>
 <auyinlA6m22X6x6P@leo-ThinkPad-P16s-Gen-4-AMD>
 <ay60shw_bS-JVwlk@windsurf>
In-Reply-To: <ay60shw_bS-JVwlk@windsurf>
From: =?UTF-8?B?TMOpbyBERU5JRVVM?= <leo.denieul.yoshino@gmail.com>
Date: Wed, 30 Dec 2026 08:58:52 +0100
X-Gm-Features: Aa3M54pYsj-PwDSYUKDWVUihWmIRAsBEmFMGJIQUZ5QvZ-IBjSjWaUJth83hRho
Message-ID: <CANMZqkfQCzoGWkgS7xbVnvoyAOOD2Sr+DyFYp56Oc2V8ybAJhA@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Vladimir Oltean <olteanv@gmail.com>, 
 Maxime Leroy <maxime@leroys.fr>, Vincent Jardin <vjardin@free.fr>
Subject: Re: [Buildroot] [PATCH v8 2/2] configs/lx2160a-rdb: new defconfig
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
X-Spam-Status: No, score=-0.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

Thanks for the review.

You are right, the two are the same board: freescale_lx2160ardb_defconfig
uses the NXP vendor BSP, and mine uses upstream Linux, TF-A and U-Boot.

Most of the files can be shared. Only genimage.cfg differs, because the
upstream variant does not install the retimer firmware.

For v9 I will:
 - rename the directory to board/freescale/lx2160ardb-upstream/, and the
   defconfig to match;
 - migrate both defconfigs to the Bootlin external toolchain.

Best regards,
Leo
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
