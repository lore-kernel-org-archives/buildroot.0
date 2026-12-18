Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8428B606A691
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 02:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EqaU+HU9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 51CD860AC9;
	Fri, 18 Dec 2026 02:07:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O7zQor9z9-1s; Fri, 18 Dec 2026 02:07:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C3C760B56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797559625;
	b=D1BdHeDla9XREbhckYlY5s9E3DbrZVhZNxmQo3WWd4xD6B0ROQxnSAJH9RLZIwCxGeNj
	 kI0WuEOepGjMAwMnS6wV24TYF+jdhHoaYTOA+Z9WGT7U7zJkg8+VqBNuaL6CFk+AozOYn
	 9GBnEonkr4uO3l2ZpZ/SQ693u0wn28hppia8bOTj/1x48MYAG0+Wr2FBNCVIsvcbzLZh/
	 tyJg7rgYY0SnC3CYNH7Fia4IacT4aeEn591vhr/bGmL0qEEUrvkNCCeMDiTLuSuOdsfju
	 89KQ9tQD6Uxoj7Fd1cPjF0qETaTT3G9sqt6SES+ycZ+w2K0QLinYO8j0j4oBwqxlEJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797559625;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PE00dv7Ukk4UZDsZ5w5/TOdlF1xzuWUmfRftUye0zDY=;
	b=I6vuYGs97FWdSCOTctWqYgW2dWutwlkYKIQx4c47qXRndyF1dIXJki/LP31QoeA988hs
	 UYNztNwu+Y+lnLaL9hk8leRa3C4NEYQ2nn32y+CFu6+Pn1pC9uHXujqJ7PnHYbqEe08Uh
	 GYmCxP2+TAdc5ZHz54F2k5KiBaO/OVCn8T9mKJ7Fa0qS0hn5mpdDfQDH+bviD+vNu/Ulh
	 4xXEpqeawSrADe5sQBLICdNLh8FBL2zzZ/lS3ZIBk3ybQqC8t7KatRhLC+RImWM9bqJDf
	 sPLgR3rS5ii8Oe4FKBLHSO/XmOSVxntd6dRT8FVluhSAzuOjDJwGQ5mj7G+59isr+/A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797559625;
	bh=PE00dv7Ukk4UZDsZ5w5/TOdlF1xzuWUmfRftUye0zDY=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=EqaU+HU9FrejX9SpBTP6wHc1k1TvWkyO3wxN7Amj5IilUzPRP7B8vQpu1i5HgELOn
	 nC+AsOG6QdDJG+AEThA6Kvp1fPztKt/8002jTk3C4EtsgAOywIVMrFyho2zG6sFdQY
	 YLDGHPJpQNa5vNcDrtKRI+07LGP/KPQJcn8LRBjAZPj5u8tR/IFVKNLL1TAJ+AdNrk
	 eHrxgRDRcizdOsQzqOrbscxLZhLD+1EoFrGAcCuzrIwT9iJzBSj9KuTeHg3EojPc49
	 lLl1fzS65/DGpuk75wwPbXVWrNZVxuFvYp7nXRDYbfNtKhiapQ/px5ZxD6fve3jXUP
	 Mok6hi9jQJ6Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C3C760B56;
	Fri, 18 Dec 2026 02:07:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EBC8FC6
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 02:07:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D192060B56
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 02:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XT-Fvc1aywou for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 02:07:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9DDC860AC9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9DDC860AC9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 02:07:02 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id CA5AE2C84E90;
 Fri, 18 Dec 2026 03:06:59 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 18 Dec 2026 03:06:50 +0100
Message-ID: <20261218020651.1594563-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217153253.1868125-1-giulio.benetti@benettiengineering.com>
References: <20261217153253.1868125-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/wireshark: security bump to
 version 5.0.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 12/17/26 16:32, Giulio Benetti wrote:
> Release notes:
> https://www.wireshark.org/docs/relnotes/wireshark-5.0.0.html
> https://www.wireshark.org/docs/relnotes/wireshark-5.0.1.html
>
> [...]
> 
> Wireshark 5.0 dropped Qt5 support: the GUI now requires Qt6 >= 6.2 and
> the USE_qt6 option is gone. So switch BR2_PACKAGE_WIRESHARK_GUI to
> Qt6, depending on BR2_PACKAGE_QT6 and selecting the Qt6 modules
> required by find_package(Qt6) (Core, Concurrent, Gui, Network,
> PrintSupport, Svg, Widgets, Multimedia) plus host linguist tools for
> LinguistTools.

You changed the select Qt5 to a depends on Qt6 here. I think that's
probably better and easier to maintain overall, but it was a bit
confusing to review as it wasn't really explained in the commit message.

>
> Wireshark 5.0 also requires C17 and C++17 (it was C11 before), so it
> now needs gcc >= 8 for the target and for the host, that builds the
> lemon parser generator with the same C standard.
>
> Also handle the options added with 5.0.0:
> - ENABLE_AMRWB: AMR-WB codec support through opencore-amr
> - ENABLE_CPUINFO: CPU detection through cpuinfo
> - ENABLE_SOFTWARE_UPDATE: disable it, it would query PackageKit over
>   D-Bus for updates, which makes no sense on Buildroot systems
>
> This version includes <fenv.h> unconditionally in epan/asn1.c, that is
> not provided by uClibc-ng on ARM, so add a local patch pending upstream
> to check the ldexp() result instead of using <fenv.h>.

I've changed to upstream URL in the patch to the merged commit.

>
> README.md hash changed due to a typo fix ("Pipline" -> "Pipeline").
>
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
