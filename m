Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E689606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 14:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ilnnuIFD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E22B181E47;
	Sat, 12 Dec 2026 14:10:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3XHKu-H4YnYq; Sat, 12 Dec 2026 14:10:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D50568168C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797084603;
	b=jQk2BNzuTIn8ItfkwhtCqJvUImGtjlrgqwa1VXAUblotcohxEw/F/TBSuKRyXRqtTo2L
	 S1ZK/vpOYIifhxj1aOhxV2xus9JFkEdpZoeoqpK9U53rJTmH69xSZE2uc5tNkGnLaVBYi
	 IG0fh0PCq5AKnVExtIg3M2vzmkIqVFmg1XLYZZKIyKZ+JO3CPR6aukOfucLdIDy535mFF
	 payooN59wmf6hTac9heNZ5Bu6aepa8SEL1Gj/X5MV3zseVS7DxOMDaBOaDyWGc29Px6gi
	 rQYQ4OKKPHZxnaeUSG3N5D7wUbQJTdC+UuK+MmkQ26m1p8lE7ZBqB+KCTiJGinfYDtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797084603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=SjkXurrR9K60z3R6veGWZz+yMkoT+F4K87AFenOTHrE=;
	b=AUjdnVDkkWBh+KOkF5ox9dqje76CH2TWEc6FcNdlPmSooqZdEq3vMy4dc9u0dbSE7mTU
	 2Nufv9BL3zeZoUIHhAJp/0owhpt4UHjfsvp4kU9WrgvHPXzVEt3yytt0uU4+KGzXESKeq
	 xXmR/hIfP63tozFrk64XPnixOExkxzEc1AUtVCsve+wjXe4aFO1T+oRVgzdwkyalyVwcl
	 1XxoLAjdDrjguNsxGNTtT+O7S8kZP44U1bGE+vqjVCvvgGHIlyJAreMKhvc3qnXln2P7M
	 NB8dDz6lNmv/NJOsAZM6YSGXi0x1XG1JvP5v+3yR7/KW7xmN+neBQkkCvof2Y73P+FA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797084602;
	bh=SjkXurrR9K60z3R6veGWZz+yMkoT+F4K87AFenOTHrE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ilnnuIFDp1Teb9AA6+2Qm8LV9BaNeYrcG/6AtmOFY+OFh5YsNYJ/rMr9BptxBC79p
	 wrA1TBiNjUQkjqaj7J8wSTf3tRVebffSozUfuiwUpQ7LD+P7H9T2AdM48j+ZZ+B+CX
	 Bw6DlsXjY4oH2lt6RbfjCxNMA6hCtRhlwLV/2rCWtWceWnwspSG6buecfYyA7Jyuse
	 TV6EmWe7bhvIbUQmHhDePIgTw7tsOHRxielZHc9sVw3oOObHgkXHqw1QX17SZkAG0J
	 i8V32b+X3f7U60iotG0CP38msJpjYGmdBKee3MX8RFb1TNJNImPxYQu4jyz2JoGiNB
	 DxIU8iiCh8nGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D50568168C;
	Sat, 12 Dec 2026 14:10:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 625A636A
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:10:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 48482400CE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:10:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Papj31mKjc3G for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 14:10:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7155240098
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7155240098
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:09:58 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 0C2C560150;
 Sat, 12 Dec 2026 15:09:55 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 12 Dec 2026 15:09:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 15:09:55 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211094148.319487-1-yegorslists@googlemail.com>
References: <20261211094148.319487-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <c1723eef2f85588260b2dd6df0f45222@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/libical: security bump to version
 4.0.9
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 10:41, Yegor Yefremov wrote:
> 4.0.8 fixes several security issues, among others:
> - an out-of-bounds write when decoding a vCalendar BASE64 value with
>   more than two padding characters;
> - a path traversal through a crafted VTIMEZONE TZID when resolving
>   timezones from the on-disk zoneinfo, which Buildroot uses
>   (LIBICAL_ENABLE_BUILTIN_TZDATA=OFF);
> - property injection through CR/LF in values written without
>   escaping;
> - out-of-bounds reads, unbounded recursion and endless loops found by
>   fuzzing.
> 
> 4.0.9 makes icalfileset_commit() create its backup file with the
> permissions of the calendar file instead of following a symlink at
> the backup path, and fixes more parser and recurrence bugs.
> 
> Drop patch 0001, merged upstream as commit aa1dc36d0876 ("openssf -
> check that -fstack-protector-strong links") and included since 4.0.8.
> 
> Release notes:
> https://github.com/libical/libical/releases/tag/v4.0.8
> https://github.com/libical/libical/releases/tag/v4.0.9
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
