Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F115A606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 22:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zhabw6x1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB5186064E;
	Sat, 19 Dec 2026 22:05:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3WE1kHfkSB8d; Sat, 19 Dec 2026 22:05:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 00FA360628
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797717904;
	b=RELiVnwmHzXXkpoh7KuMPE/Rg+QOJR7GN25HPBgPKRc7wkmeYQkTSvp2QBZeG0LEkGhD
	 9wfZlemWHR9QP4OswLvKMEDwVv+oc8ZElK25XPi68Vo8HwmrGg7b7QA8XkH6E5vjSd9DF
	 7/ECgIGxDsS4tBJi6Y5N/3FIjXpQ5SnEfgCUBk9vF/jjcA2l7d3JF6/UY3b/zXWKpycN6
	 PumkD2iN/qrnTHYxEVT6xhbIg9bzReuncnHG5TikRVkiRAl/ah9jZVorgV09oAs4vVBBE
	 Ky1jLwpoBivn82e7gWgv1+ODgxxxk/PvPj/8ksaGj87xD19sSuoDUW3eBhtuzrad7aQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797717904;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=PaEz4Sy8SgiSrdoOJM/UT7qc3W1f4p3FxNG9xbeJdfY=;
	b=X7qtT9XJ6TvMXz6rQF4SSYEITEERDWoqXayYJcDZUaD4VID83id4/9BoRsbmycLDtYds
	 5p0kXNYaUMdmMNkcBP8aaX7wijM2FP1Rn89l0NFCsuMIaFh3ylMzM7i81q6xonuPMJe0g
	 05dMzgTp376P71nr9KqXKve35CnAQ72r5PTbSTh8lgOPdeiru0EQKXWH9Cq2moYSk0PRP
	 KiXhZyYejJ5wf+VElrq4bpd/ptwyWzG0mhZUCGx1H7uUgjfjqmDLAx6qtopWvSEz6ka7i
	 7ZnNMdAHUpDdMjAglcJM8ngc61sD1j4h3pbL4kyHsIHOBtKtxcw8RENdwKwgwShZwyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797717904;
	bh=PaEz4Sy8SgiSrdoOJM/UT7qc3W1f4p3FxNG9xbeJdfY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Zhabw6x1e8ElEsgeu4uoFWv+J9KoD0anaypSDwD6/5sJHc4eOBeLcjUdFgLO59eYu
	 IrOPML+D0uCrVnRvHzxMoM2a+xqenNATqXIjaHRf1P8Tz4zG6Xo+0tvsLArQLledpK
	 9kkjSGOYobPiBCiZBB8ehRTmLH5p8HUHkiKJEHoOZAa9jKiWQjtBQ/jzh4MEwxRLXE
	 eUuwAtubsp5jsgHPmP8xbbYEeZE/5ah+34SscASORPPNMTIi8N8JRax/WuVJzDWtVm
	 MVxz8LmGz10KFddOkDphd8hvTHpGjjdlfF0YS5JQnuw3WLUYs2FmrmV03niz0ZVSlL
	 GQcXK1iwsOPmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00FA360628;
	Sat, 19 Dec 2026 22:05:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30FD0F3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:05:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2DDBE8107C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:05:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WiH0C7AWew5v for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 22:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6479C80FF9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6479C80FF9
 for <buildroot@busybox.net>; Sat, 19 Dec 2026 22:05:00 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id E8E7B2003C1;
 Sat, 19 Dec 2026 23:04:57 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 23:04:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 23:04:57 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261219091443.168473-1-francois.perrad.86@gmail.com>
References: <20261219091443.168473-1-francois.perrad.86@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <e64cc29b0b4ee91792ad55b8f253487a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/ficl: bump to version 3.071
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19/12/2026 10:14, Francois Perrad wrote:
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
