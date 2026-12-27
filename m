Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B28606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 17:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o8k1q+op
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CDC0605D4;
	Sun, 27 Dec 2026 17:21:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9m1axB92bwUq; Sun, 27 Dec 2026 17:21:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ACAA2605D8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798392084;
	b=Ea+sRCm7d+Zqc9nQdmMLHO+71CxOIBKioJElKtNC1rcjSOA+Dw5jcEACIyHWZb6rhqg/
	 zM/vbzJazGNZ94ecjf9T0sqU5PsOW1kgPPm5k1FK/WHA/wAL9PKn3rXZf8A4S6d6JlbZu
	 F9/touviaMYhtOwVddQIQKw97WxOd9S8i/qoMQPtW0Vzg5dJpQIdwVmPESleHbuo4Y+hx
	 MQ9hbW1nz+nYGafO934m8ndWVx0NfC7PVN1UDCS3c3Qc0IGUm2OMFUzCkWOdgBaUxAL+i
	 aDo8mtjCap1ldpX4J7kTxD15MG1kOHii87jHY3jDv0EmF/yjVAntpvq7cZmaLbJR2cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798392084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=O1GkUhzMqjLHe2tQ68Zu3UvHnQpz6xUZZWTq1wMTsxo=;
	b=H9DgQdv45VeYx9quiEvQ+tC3zJeo5AAaaK070WGqB2wiawiJUHwvf1i5ODChm5rquJ3/
	 W+y2QK8HZHx/EwqMLgTi/jCz7jK7utMMqZWU9ZHga6+WQveG0pcpEewQukSMi3E9KMwaf
	 0njIHKeFw1zDM2m+9XDM55dHP17LWgHmBVtRSoF8rGDEfjp0EuNXRKFMbcLjI4GJmKXMD
	 AXORNnRMYuu6QBPZ6myTqlXtTmEPAbQaWoR0pB1GWHw+NtE89WsIssxkxVVYYYCFb8BSp
	 Mp07Qv2DYUSlYRjVPRoEvYzOR1YbjJGsl4lgOzqWwXvT5gpBe58kQ3Esm7LVpftdoDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798392084;
	bh=O1GkUhzMqjLHe2tQ68Zu3UvHnQpz6xUZZWTq1wMTsxo=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=o8k1q+opaV8zDae5tkYZEGEuH4/ArmveJJNLXIp/vcMjsPPxqGnTjaJ3+xEyhH13g
	 tHonGZoK8mMOUUqlFScLWjifNh6sTXqh2XJlV037eGeDiZWtPVGcfK0zQvLLscXqaP
	 QzgEpCLOSsO+qzZlaZf1Zrp8Bi3o+jdfYDmCLMwixoS6J+DVxvcTjk+7wpXAPTvwLx
	 22d7pDVODfi/1HtDZSojBTkwzXk0t73aD5rh9a1ZkremEyIrG3CucBpsFg9qOOwIye
	 z1TefxG8UO+u/BCZtlFF6GeaOqEXSIDULJ4OT3UVottdVw6j6EPEoI3rJndeAi9+eq
	 yoe5XQCqY9Q1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACAA2605D8;
	Sun, 27 Dec 2026 17:21:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C9FAA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:21:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9A1894007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:21:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b-rZaeOdk8Xd for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 17:21:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C6B4140095
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C6B4140095
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:21:18 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798392076; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:rd4jpgB97UKRSW+1/KXCf+NqH5wv
 rmwefhW8aMCV8n/Kj9QLpN0ZZYaBLY0GMJsYs2Uj5pph3Ly779FrRn6Xt+eU+XJ+ZIuEpUAWZ23
 afI20kd74GIeI0SC/WnwOjQipcvztKB28xCzTpUkpVTltJsCRmg5SK0PI/r73wVYhx8wXhJ+vzY
 xm7moq4TZMR2QHdOXZFMqI6xl0u3IOWYjSwHU4yq9+fzd5JZA/cJU4Pu/IA1Wq9XkJtcGon4PPf
 WyNTTvC3+vdrn2+pquLvNAkUoVEus+DLBmV+vRdrgFYGFvdGa1dI2IVldo+iVA4RP/sIrI89I5P
 c60MMrbv1jDBmA==;
Message-Instance: m=1; h=sha256: 9B69HZqxEF8Kd5qb707mlViDQiwL1pmd/GdTfvLKV+s=:
 W7me0G8Oi57ePdiSMJdegev1B1gqLYAXl5+Y1hdF95U=, sha512:
 KDWCQF5edHd530rLxxaUH60CSjyuo7hvoGcYBASpaDJHJ0ZjSxpt97L2bmyhsj8Y/4nXOdiTmdbdEDuRKTtNGA==:
 2HmYY8iYj8VMfqPl6mYI6iBQsvViJU7JhFw6/Z/yJ9tp4TKiXmIE9+cumH5hJrZGaosYlbQda2RfPk6Rvbs1cA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M5QJJ-1xihHB1Emr-009PU5; Sun, 27
 Dec 2026 18:21:04 +0100
Message-ID: <84092b10-51cb-4425-a341-bea3536bf2be@gmx.de>
Date: Sun, 27 Dec 2026 19:21:03 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
 <20261227163357.345245-1-angelo.compagnucci@gmail.com>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261227163357.345245-1-angelo.compagnucci@gmail.com>
X-Provags-ID: V03:K1:5gQa9dm9aKc+wmSdXaHemexFojvM9JI17IwF5w3wplmt1Fx1mj+
 MsEw1i8b/8idnJmzfJpI7fyFRKphibiTjt4HB7UR+DvpgbmYdbgz6M5dAtIXaUZmjIOeCNI
 0LbyJl6lGrBO7aGVCsMzvBGcn86msw6XmM37E3fYkl8330m64DZw+4WREema1XZEh5plR+1
 0xhme4MjvvDkuW7pOpa7w==
UI-OutboundReport: notjunk:1;M01:P0:ruTL6lCk5nc=;KB/4lrHWJQUc5eB3a17vP5MvzgI
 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
 468=
Subject: Re: [Buildroot] [PATCH 0/7] Board pages and a Markdown manual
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
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 27.12.26 um 18:33 schrieb Angelo Compagnucci:
> On 27/12/26, Fiona Klute wrote:
>> We need to keep the option to build a single-page HTML manual (and
>> should keep publishing it). I've seen many readthedocs-style manuals
>> (hosted there, and not), and while they look nice, search is next to
>> useless. If the manual isn't very short (and ours isn't) or you already
>> know the page you're looking for the "best" option is usually to grep
>> through the source, and that is a big step down from single-page HTML.
> 
> You are right, the single page should not go away.
> 
> What about this:
> - "make manual-html" builds manual.html in one page, as today.
> - "make manual-split-html" builds one page per chapter.
> - Read the Docs publishes both, with a link to the single page at the
>    top of the sidebar, and a zip of it in the download menu.
> 
> You can try it here:
> https://buildroot-temp.readthedocs.io/en/latest/manual.html
> 
> The board pages would only be in the split manual: they double the size
> of the single page and add noise when searching. Is that fine for you?

That looks good, thank you! And yeah, I don't think including the board 
pages there is necessary, if I have a specific board I know where to 
look. :-)

Best regards,
Fiona

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
