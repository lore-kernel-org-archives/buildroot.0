Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C74606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 10:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rcGDBY6d
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5106780EF4;
	Wed,  9 Dec 2026 10:06:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gVzXiFXlqSmB; Wed,  9 Dec 2026 10:06:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C2CF80F19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810761;
	b=J/WD2hlBqFWi/cVOUrFu+IsntC0pNAbZo4ZXbSuugXt2XOpLJHrJYp5GV4vMI9dPYutf
	 U17ZufnLxrX8RyDUO4hgwVRSZU0pZYK426Rm+jI6jGpKicXoSRo8EBB+MY5ydmcgMkWbT
	 JPW6ofUq/sFV+KJgLZ5qfXgZe67OjHLPo7Jvz/s/z/Zt57pxJkgChI2x/N/1e1GAark+o
	 GwU7d1qEBpOI50qAg1jekpkW8ObEYZQdjgxG4R+CPveul+1n2j5tHJPDsGGZFPy/a3s3e
	 ooM0UuQmE5fi+HqmUyI1sO/ENjz+JBQyuTkiUsgav68jy/khGLPuefWAl7k1Ouqqlgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=M0HghHUsVeGwvR+/YlVfEMjDi2I1ZJZ+fktLeL6VJ1E=;
	b=Q6DsS9+wIPca28F1LenzFdWgpMjW6VyUzRSQlwplLaeBRiSQD7rJ22A9ntb3bxuD9G52
	 RKpkQSXz3pJCQLEKjyrm7Pp/L+408pLiqsXEiUEN9ALpnnhyHzdEn6nXwe+wZn9r0kqk3
	 BkKhgmJDa9oL7mKqr0+BLMHFuxCqXXU120Gqql6kbyLSRb1/YazyZ7peuJ9r2NpRNP/Xa
	 UbEuTOPReFEXK+b33/Fl246Eqoic4tmrNPn7C/2iH0QA0MaY7jsh4i/eqOvgqFLxjhkCz
	 z52vVOVv3HqcJvfa7iyMxUwqH86DFPhE8h+iUO5AzTZ+IF/UG0dwcqCsZclKcsSikQA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796810761;
	bh=M0HghHUsVeGwvR+/YlVfEMjDi2I1ZJZ+fktLeL6VJ1E=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=rcGDBY6dpYKND3Q7GMgvH2CF+v0w947y4KN6GQNqTxsS7SHvGmsS3rRbVkXaPWTqf
	 q2UuFfF21hsVPr6tNNPibkmcximu/jbHaXdkYcTDdPYaJEWDP3uqewd2kdHi3l6xvK
	 1DPtD5nYwIUG4Eih+9gvrM25LhkBl6TskZ5ILq/4d1GqYDvJab8JjnO4hy9M7IrsNM
	 NKVzfZjqMAJ72yjuBHdtL9RsLXYryatVShOMxkyNrTseUmddPSwid9woA6FfOJmjGC
	 W20PuUFbX3sVFaWV/1lAURucM+sTpgb1UaRyq/tbQ2fLplG7kM/KtHRQ3uZGZTl1En
	 jWPyd2IQ4xI6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C2CF80F19;
	Wed,  9 Dec 2026 10:06:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 213722FF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:06:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 06E10403F0
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:06:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7VBOKNZNNfUH for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 10:05:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C70D4403CE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C70D4403CE
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:05:58 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796810756; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:JmAbtltHKnW67B3qdvRZEQW/DN4l
 xUCYPhgypnCNuxeFhp7+u7jtHefs+rxodtpPtJRciKNgYZTvhU9QuwA9NEJJvE/h24AnUFsLvKT
 m4fZ+DREwajOrXFhp1yIR7t4bDr8tUkDo1sq0WlQIoC9nfQLqNHUxxf/p+3sAmXrH4iQO4yz6Mn
 8M2IE9GBU/FkSbC30qFP7WXyaaXNvoxiSOyd8nztvs9D40urUEwqOVbHfqiHI3pkwUELKT5F7/B
 ZpKpsAdclZZuaA6BlEhWsgY0xOdNAHbxRgd+muqpAOX00gTM8uOi5KFOpRhdeTNqilr7wI62Ec+
 bmElm2iF6rKI1Q==;
Message-Instance: m=1; h=sha256: P3CC7Y+1qEtny6cScrtDc6kmra63zkdutbz8JKyCPok=:
 frxXdpYO8fx4fQYp0Ybz8e9WrJW99TICIZ+Kr7Xe2cQ=, sha512:
 9e7vcp7lJD4Lj2mmXitmbCA7mMRzslpcfp2I4OqYJ7Vc02uTWi5Tt3h6LLAd027DggYJ1hwBNl71lgZK1hjwEw==:
 wo7o4HhjdTY7Az0e2vILtK7fM0iAksuhtGzhghNoi5UDISsbATQ8K9kGJaQ5aFs/sh+io38SzSvLDWbsr8mMNg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MUXpQ-1y1fPQ0m6i-00UtRh; Wed, 09
 Dec 2026 11:05:56 +0100
Message-ID: <a5a6300e-210d-4451-b25f-2bfc7e019731@gmx.de>
Date: Wed, 9 Dec 2026 11:05:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261209064349.205962-1-bernd@kuhls.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261209064349.205962-1-bernd@kuhls.net>
X-Provags-ID: V03:K1:wnVTcnCf1O41XtqhBiGJsAUAWaYodc4GQtoVOiZ7sCaVPL+vXGQ
 1fu/FFkUJD6Yn3+qxkaPJtZFNpYCz9QSyqJb8ErnecuVYp3Vg4xrcKYQgxqGsL75N8ylhZx
 kFHk6MV4zUUOcxxFoz+Wm0/ZX/FRHI91qFQZFx+c8PhzCcgT+yometi8KWEvnKBrm3xTYlg
 YHe1YUv09dL9RMGwPexTw==
UI-OutboundReport: notjunk:1;M01:P0:qNDYyaE9DAk=;OkOq/b46pBc1xWGCKPWRgIy54Xc
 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
 +y7xnzA1CeLGx0GQY/b0uWglYNODg03b3koOg==
Subject: Re: [Buildroot] [PATCH 1/1] DEVELOPERS: add Bernd Kuhls for libsrtp
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 09.12.26 um 07:43 schrieb Bernd Kuhls:
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks!

> ---
>   DEVELOPERS | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 5361a68b9e..b1495ac737 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -462,6 +462,7 @@ F:	package/libsidplay2/
>   F:	package/libsilk/
>   F:	package/libsndfile/
>   F:	package/libsoundtouch/
> +F:	package/libsrtp/
>   F:	package/libudev-zero/
>   F:	package/libudfread/
>   F:	package/libunibreak/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
