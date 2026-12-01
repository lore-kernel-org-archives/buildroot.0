Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F60606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RCm9WKj0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88AAD408B5;
	Tue,  1 Dec 2026 18:35:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GM0cKNh6Yn_P; Tue,  1 Dec 2026 18:35:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C3CC440597
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796150134;
	b=TNRKlNUlGEWKdzFBXSyw5VGJBrus6Eups5pd5cKYaY1fY6GEG2/JnFHyQeoIS/5WEYJb
	 KRydd20PasaXWaflILGqBshEsdDzRPJDbd9Vw+7CZL4XtCK1/3rWeCv5rJ4QGH6lzLV8h
	 5C1tMl0eMBffS2RbtxtTvHV/BSBI1DRCERN/rE+yN2sAThTJm44I/wpoV5KOBiYgGPEAh
	 LcKGzALpxYuRcEyIRt4jjKG4r+g/Ho+6vT1PxWUcZwgR1rnhDjlw1C4G8NiwCjKrb1YIz
	 w0ZY2KTfZearfUFR8g14wwfD5teidbk/TyKNBAmyMfDQiIVSYQsEfa2kkObHax2yt5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796150134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Cc:Message-ID:References:MIME-Version:Content-Disposition:
	 In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IgtHgqKQb3cS9KsmHEc7BkKe7X/LncGryc32pDG7P+8=;
	b=EJaXNMmhQ6XRX1ZuCyuYXQzkpnUUMhvPwyYNBxJjZzJalUkvsJT5CDQZ3p+eT/a9G8jO
	 HxZIuM9nfCx/OEzUZ0Rk3ACcEp0hPmjHsXWVK+n3VUJMdVRsJc1Kcez6jkwCDgZmi5Nmn
	 saZUU3z9Zg0dMUJ9cEWbJbgeF65nuEnnYa+C5xdSTr2xLEPeZJyJNLL7vrn15e5/yTGV6
	 PuRIYPiwTW2KclMdMlesOnD6XAN61r1qyx+VNXAi09ehFuKXIj6Q9HdqbrkOMZgLnxPbT
	 CSIQBWpFS2UNzm5X7IDdyG9t+LiyjKX941nw5+2PEwtX/jpeg4yPoM+zZshN5MJa4Og==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796150134;
	bh=IgtHgqKQb3cS9KsmHEc7BkKe7X/LncGryc32pDG7P+8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RCm9WKj04Qn+3GNKn4bdd/hLHzPeT5kZ2PFsPhNFShN6QZqE0EBxPi2JEyc8vHuW1
	 qIdNCd+lfWxjYSwWHNmwtGZtg9xCvQqbZUeXIGgXwIvwmVqcpcphAva//tvFCc6lav
	 G1Aks1LqsIZh3CgqiVWTG1DnqcvTdqXvMuVG5pFYkqaO6oPj7wNIJwDP9DiUnc79b2
	 i1hYPT7VxmpIDR4f+tZnkOZ7YgganHmqwId9tfQXMeUmW+xDsAYWulroz6D5g35ze4
	 xD8mmdPcqs9eVgF7nM8XEm5YhClNwlf5//h1CZ/8vW/aZ7DCy5wPp5T0AMsUzwEDzs
	 vFdFdVrTyQXZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3CC440597;
	Tue,  1 Dec 2026 18:35:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EB4D54E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:35:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DCDD2810D8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:35:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Koi1w6i65za for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A97C5810C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A97C5810C7
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:35:31 +0000 (UTC)
Received: from L30177.local (unknown [78.241.214.214])
 (Authenticated sender: vjardin@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 76C8960145;
 Tue,  1 Dec 2026 19:35:22 +0100 (CET)
Date: Tue, 1 Dec 2026 19:35:20 +0100
To: Maxime Leroy <maxime@leroys.fr>
Cc: buildroot@buildroot.org, Vadim Kochan <vadim4j@gmail.com>
Message-ID: <aw8TaBC2oFYwqU1P@L30177.local>
References: <20261201173418.2861664-1-maxime@leroys.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201173418.2861664-1-maxime@leroys.fr>
Subject: Re: [Buildroot] [PATCH] package/frr: bump version to 10.7.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Vincent Jardin via buildroot <buildroot@buildroot.org>
Reply-To: Vincent Jardin <vjardin@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

> https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3138175918
 ...
> 
>  package/frr/frr.hash | 2 +-
>  package/frr/frr.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)

LGTM

Reviewed-by: Vincent Jardin <vjardin@free.fr>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
